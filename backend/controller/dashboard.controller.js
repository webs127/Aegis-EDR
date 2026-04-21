const getDashboardStats = async (req, res) => {
    return res.status(201).json({
        riskscore: 80,
        activeendpoints: 1200,
        totalendpoints: 2000,
        criticalThreats: 5,
        compliance: 98,
        highRiskEndpoints: [
            { deviceName: 'LINUS-SERVER-22', user: 'admin.secure@io.com', platform: 'Linus', riskScore: 70, status: 'compromised' },
            { deviceName: 'DESKTOP-QW12', user: 'daniel.lee@example.com', platform: 'Windows', riskScore: 50, status: 'at-risk' },
            { deviceName: 'IPAD-AIR', user: 'peter.parker@io.com', platform: 'iOS', riskScore: 20, status: 'secure' },
            { deviceName: 'DESKTOP-ZX44', user: 'emily.clark@example.com', platform: 'Windows', riskScore: 50, status: 'at-risk' },
            { deviceName: 'UBUNTU', user: 'root@infra.com', platform: 'Ubuntu', riskScore: 55, status: 'at-risk' },
        ]
    })
}

export default getDashboardStats;