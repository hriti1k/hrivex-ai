const {handler}=require('../server');
module.exports=(req,res)=>{req.url='/api/chat';return handler(req,res);};
