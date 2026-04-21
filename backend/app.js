import express from "express";
import { PORT } from './config/env.js'
import authRouter from "./routes/auth.route.js";
import dashboardRouter from "./routes/dashboard.route.js";
import liveMonitoringRouter from "./routes/live.monitoring.route.js";
import devicesRouter from "./routes/devices.route.js";
import usersRouter from "./routes/users.route.js";
import policiesRouter from "./routes/policies.route.js";

const app = express();
app.use(express.json());
app.use(express.urlencoded({extended: false}));

app.use('/api/v1/auth', authRouter);
app.use('/api/v1', dashboardRouter);
app.use('/api/v1', liveMonitoringRouter);
app.use('/api/v1', devicesRouter);
app.use('/api/v1', usersRouter);
app.use('/api/v1', policiesRouter);

app.get('/', (req, res) => {
    res.send("Welcome to the Aegis API.")
})

app.listen(PORT, '0.0.0.0', () => console.log(`Aegis API is running on http://localhost:${PORT}`))

