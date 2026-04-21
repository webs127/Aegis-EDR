class UserModel {
    constructor(id, name,email, organization, password, role, MFAStatus) {
        this.id = id,
        this.name = name,
        this.email = email,
        this.organization = organization,
        this.password = password,
        this.role= role,
        this.MFAStatus= MFAStatus,
        this.createdAt = new Date()
    }
}

export default UserModel;