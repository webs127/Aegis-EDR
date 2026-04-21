import express from 'express'
import getDashboardStats from '../controller/dashboard.controller.js';

const dashboardRouter =  express();


dashboardRouter.get('/dashboard', getDashboardStats)


export default dashboardRouter;