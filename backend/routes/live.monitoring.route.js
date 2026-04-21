import express from 'express'
import getLiveMonitoringStats from '../controller/live.monitoring.controller.js';

const liveMonitoringRouter =  express();


liveMonitoringRouter.get('/live-monitoring', getLiveMonitoringStats)


export default liveMonitoringRouter;