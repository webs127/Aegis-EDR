class DeviceModel {
    constructor(deviceName,user, deviceType, emailAddress, ipAddress, os, riskScore, status) {
        this.id = Date.now.toString(),
        this.deviceName = deviceName,
        this.user = user,
        this.emailAddress = emailAddress,
        this.deviceType = deviceType,
        this.ipAddress = ipAddress,
        this.os = os,
        this.riskScore = riskScore,
        this.status = status,
        this.lastSeen = Date.now.toString(),
        this.createdAt = new Date()
    }
}

export default DeviceModel;