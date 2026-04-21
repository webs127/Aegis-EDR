import express from 'express'
import getAllUsers from '../controller/users.controller.js';

const usersRouter =  express();


usersRouter.get('/users', getAllUsers)
usersRouter.post('/users', (req, res)=> {})
usersRouter.put('/users/:id', (req, res)=> {})
usersRouter.delete('/users/:id', (req, res)=> {})


export default usersRouter;