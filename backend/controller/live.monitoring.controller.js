const getLiveMonitoringStats = async (req, res) => {
    return res.status(201).json({
        activeThreats: 40,
        onlineAgents: 1284,
        eventsPerMinutes: 5,
        avgRiskScore: 95,
        highRiskEndpoints: [
            { severity: 'Low', timestamp: '2026-01-12T07:16:56Z', deviceName: 'DESKTOP-AX91', eventType: 'Login Success', action: 'Allowed' },
            { severity: 'Medium', timestamp: '2026-01-12T07:19:56Z', deviceName: 'MACKBOOK-PRO-01', eventType: 'Suspicious Login', action: 'Monitored' },
            { severity: 'High', timestamp: '2026-01-12T07:27:56Z', deviceName: 'LINUX-SERVER-22', eventType: 'Malware Detected', action: 'Quarantined' },
            { severity: 'Low', timestamp: '2026-01-12T07:35:56Z', deviceName: 'PIXEL-6', eventType: 'App Installed', action: 'Allowed' },
            { severity: 'High', timestamp: '2026-01-12T07:43:56Z', deviceName: 'DESKTOP-QW12', eventType: 'Unauthorized Access', action: 'Blocked' },
        ]
    })
}

export default getLiveMonitoringStats;