import pool from "../config/db.js";

const getAllUsers = async (req, res) => {
    try {
        const [users] = await pool.query(
            'SELECT * FROM users',
        );
        return res.status(201).json({ users: users });

    } catch (error) {
        console.log(error);
        return res.status(500).json({
            message: 'Users retrieval failed',
            error: error,
        });

    }
}

export default getAllUsers;