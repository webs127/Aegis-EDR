import express from 'express';
import authController from '../controller/auth.controller.js';

const authRouter = express();

authRouter.post('/register', authController.register);
authRouter.post('/login', authController.login);
authRouter.post('/signout', authController.logout);

export default authRouter;