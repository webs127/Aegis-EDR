import jwt from 'jsonwebtoken';
import { JWT_SECRET } from '../config/env.js';
import pool from '../config/db.js';

const protect = async (req, res, next) => {
    const header = req.headers['authorization'];

    if (!header || !header.startsWith('Bearer ')) {
        return res.status(401).json({ message: 'Not Authorized' })
    }
    const token = header.split(' ')[1];

    try {
        const decoded = jwt.verify(token, JWT_SECRET)
        // check revoked tokens table
        try {
            const [rows] = await pool.query('SELECT COUNT(*) as count FROM revoked_tokens WHERE token = ?', [token]);
            if (rows && rows[0] && rows[0].count > 0) {
                return res.status(401).json({ message: 'Token revoked' })
            }
        } catch (err) {
            console.log('revoked_tokens check failed', err)
        }
        req.user = decoded;
        next()
    } catch (error) {
        console.log(error)
        return res.status(401).json({ message: 'Invalid Token' })
    }
}

export default protect;