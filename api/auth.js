const {handler}=require('../server');
module.exports=(req,res)=>{req.url='/api/auth';return handler(req,res);};
