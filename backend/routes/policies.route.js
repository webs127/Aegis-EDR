import express from 'express'

const policiesRouter =  express();


policiesRouter.get('/policies', (req, res)=> {})
policiesRouter.post('/policies', (req, res)=> {})
policiesRouter.put('/policies/:id', (req, res)=> {})
policiesRouter.delete('/policies/:id', (req, res)=> {})


export default policiesRouter;