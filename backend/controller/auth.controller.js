import pool from "../config/db.js";
import UserModel from "../model/user.model.js";
import crypto from "crypto"
import bcrypt from "bcrypt"
import generateToken from "../utils/jwt.js";
import jwt from 'jsonwebtoken';
import { JWT_SECRET } from '../config/env.js';

const register = async (req, res) => {
    try {
        const { name, email, password, organization } = req.body;

        if (!name || !email || !password || !organization) {
            return res.status(400).json({ message: "All fields are required" });
        }

        const [orgRows] = await pool.query(
            'SELECT * FROM organizations WHERE name = ?', [organization]
        )

        let orgId;
        if (orgRows.length == 0) {
            orgId = crypto.randomUUID()
            const registrationCode = crypto.randomBytes(6).toString('hex').toUpperCase(); // e.g., "A1B2C3"
            await pool.query(
                'INSERT INTO organizations (id, name, registration_code) VALUES (?, ?, ?)', 
                [orgId, organization, registrationCode]
            );
        } else {
            orgId = orgRows[0].id;
        }

        const [usersInOrg] = await pool.query(
            'SELECT COUNT(*) as count FROM users WHERE organization_id = ?', [orgId]
        );
        const role = usersInOrg[0].count === 0 ? 'admin' : 'viewer';
        const passwordHash = await bcrypt.hash(password, 10);
        const userId = crypto.randomUUID()

        await pool.query(
            'INSERT INTO users (id, fullname, email, password_hash, role, organization_id) VALUES (?, ?, ?, ?, ?, ?)', [userId, name, email, passwordHash, role, orgId]
        );

        const token = generateToken({id: userId, role,organizationId: orgId})

        // Fetch the registration code for the organization
        const [orgData] = await pool.query(
            'SELECT registration_code FROM organizations WHERE id = ?', [orgId]
        );

        const newUser = new UserModel(
            userId,
            name,
            email,
            organization,
            password,
            role, "disabled"
        );

        return res.status(201).json({
            user: newUser, 
            token,
            organizationCode: orgData[0].registration_code // Share this with employees
        });

    } catch (error) {
        if (error.code == 'ER_DUP_ENTRY') {
            return res.status(400).json({ message: "Email already exists" });
        }
        console.log(error);
        return res.status(500).json({ message: "Registration Failed" });
    }
}
const login = async (req, res) => {
    try {
        const { email, password } = req.body;
        if (!email || !password) {
            return res.status(400).json({ message: "Email and password are required" });
        }
        const [rows] = await pool.query('SELECT * FROM users WHERE email = ?', [email])
        if (rows.length === 0) {
            return res.status(401).json({ message: 'Invalid Credentials' })
        }
        const user = rows[0]

        const valid = await bcrypt.compare(password, user.password_hash)

        if (!valid) {
            return res.status(401).json({ message: 'Invalid Credentials' })
        } else {
            const token = generateToken({id: user.id, role: user.role, organizationId: user.organization_id})

            // Ensure `status` column exists, then mark this user as active on login
            try {
                const [colRows] = await pool.query(
                    "SELECT COUNT(*) as cnt FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'users' AND COLUMN_NAME = 'status'"
                );
                if (colRows[0].cnt === 0) {
                    await pool.query("ALTER TABLE users ADD COLUMN status VARCHAR(32) DEFAULT 'offline'");
                }
            } catch (err) {
                console.log('Status column check/creation failed:', err.message);
            }

            try {
                await pool.query('UPDATE users SET status = ? WHERE id = ?', ['active', user.id]);
            } catch (err) {
                console.log('Failed to update user status on login:', err.message);
            }

            // Return latest user record
            try {
                const [updatedRows] = await pool.query('SELECT * FROM users WHERE id = ?', [user.id]);
                const returnedUser = updatedRows[0] || user;
                return res.status(201).json({ user: returnedUser, token: token });
            } catch (err) {
                // fallback to original user if select fails
                console.log('Failed to fetch updated user record:', err.message);
                return res.status(201).json({ user: user, token: token });
            }
        }
    } catch (error) {
        console.log(error)
        return res.status(500).json({ message: 'Login failed' });
    }
}
const logout = async (req, res) => {
    try {
        const header = req.headers['authorization'];
        if (!header || !header.startsWith('Bearer ')) {
            return res.status(400).json({ message: 'No token provided' });
        }
        const token = header.split(' ')[1];

        let decoded;
        try {
            decoded = jwt.verify(token, JWT_SECRET);
        } catch (err) {
            return res.status(400).json({ message: 'Invalid token' });
        }

        // Mark user offline (best-effort)
        try {
            if (decoded && decoded.id) {
                await pool.query('UPDATE users SET status = ? WHERE id = ?', ['offline', decoded.id]);
            }
        } catch (err) {
            console.log('Failed to update user status on logout:', err.message);
        }

        // ensure revoked_tokens table exists
        await pool.query(`CREATE TABLE IF NOT EXISTS revoked_tokens (
            token VARCHAR(512) PRIMARY KEY,
            expires_at BIGINT
        )`);

        const expiresAt = decoded.exp ? decoded.exp * 1000 : Date.now() + 24 * 3600 * 1000;

        await pool.query(
            'INSERT INTO revoked_tokens (token, expires_at) VALUES (?, ?) ON DUPLICATE KEY UPDATE expires_at = VALUES(expires_at)',
            [token, expiresAt]
        );

        return res.status(200).json({ message: 'Logged out successfully' });
    } catch (error) {
        console.log(error);
        return res.status(500).json({ message: 'Logout failed' });
    }
}


export default { register, login, logout };