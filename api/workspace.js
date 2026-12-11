const {handler}=require('../server');
module.exports=(req,res)=>{req.url='/api/workspace';return handler(req,res);};
