import express from 'express'
import deviceController from '../controller/devices.controller.js'
import protect from '../middlewares/auth.middleware.js'

const devicesRouter =  express();

// Public endpoint - for devices/agents to enroll using organization code (no auth required)
devicesRouter.post('/device-enroll', deviceController.enrollDeviceWithOrgCode)

// Protected endpoints - for authenticated admins
devicesRouter.get('/devices', protect, deviceController.getAllDevices)
devicesRouter.post('/devices', protect, deviceController.createNewDevice)
devicesRouter.put('/devices/:id', protect, (req, res)=> {})
devicesRouter.delete('/devices/:id', protect, (req, res)=> {})

export default devicesRouter;