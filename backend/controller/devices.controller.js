import pool from "../config/db.js";
import DeviceModel from "../model/device.model.js";
import devices from '../utils/in_memory_database.js'
import crypto from "crypto";

const getAllDevices = async (req, res) => {
    try {
        const organizationId = req.user.organizationId;
        
        const [devices] = await pool.query(
            'SELECT * FROM devices WHERE organization_id = ?',
            [organizationId]
        );
        
        return res.status(200).json({ 
            message: 'Devices retrieved successfully',
            count: devices.length,
            devices: devices 
        });
    } catch (error) {
        console.log(error);
        return res.status(500).json({ message: 'Failed to retrieve devices' });
    }
}

// For authenticated users (admin viewing their org devices)
const createNewDevice = async (req, res) => {
    try {
        const { deviceName, username, deviceType, emailAddress, ipAddress, os, riskScore } = req.body;
        if (!deviceName || !username || !deviceType || !emailAddress || !ipAddress || !os || !riskScore) {
            return res.status(400).json({ message: 'All fields are required.' })
        }
        const organizationId = req.user.organizationId;  // Comes from JWT token in middleware
        const deviceId = crypto.randomUUID();
        await pool.query('INSERT INTO devices (id, organization_id, device_name, device_type, ip_address)  VALUES (?,?,?,?,?)', [deviceId, organizationId, deviceName, deviceType, ipAddress])
        return res.status(201).json({ message: "Device Enrolled Successfully", deviceId });
    } catch (error) {
        console.log(error);
        return res.status(500).json({ message: "Server error" });
    }
}

// For unauthenticated agents/devices using organization code
const enrollDeviceWithOrgCode = async (req, res) => {
    try {
        const { deviceName, deviceType, ipAddress, os, organizationCode, username } = req.body;

        if (!deviceName || !deviceType || !ipAddress || !os || !organizationCode || !username) {
            return res.status(400).json({ message: 'All fields are required.' })
        }

        // Look up organization by code
        const [orgRows] = await pool.query(
            'SELECT id FROM organizations WHERE registration_code = ?',
            [organizationCode]
        );

        if (orgRows.length === 0) {
            return res.status(404).json({ message: 'Invalid organization code' });
        }

        const organizationId = orgRows[0].id;
        const deviceId = crypto.randomUUID();


        await pool.query(
            'INSERT INTO devices (id, organization_id, username, device_name, device_type, ip_address, os_version) VALUES (?, ?, ?, ?, ?, ?, ?)',
            [deviceId, organizationId, username, deviceName, deviceType, ipAddress, os]
        );

        return res.status(201).json({
            message: "Device Enrolled Successfully",
            deviceId,
            organizationId
        });
    } catch (error) {
        if (error.code == 'ER_DUP_ENTRY') {
            return res.status(400).json({ message: "Email already exists" });
        }
        console.log(error);
        return res.status(500).json({ message: "Server error" });
    }
}

export default { getAllDevices, createNewDevice, enrollDeviceWithOrgCode };


