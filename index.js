const express = require("express");
const app= express();
const db = require("./connection");
const cors = require("cors");


const port =8080;
app.use(express.json());
require("dotenv").config();
app.use(cors()); 

const UserRoute = require("./router/user.js");

app.use("/api/auth",UserRoute);


// app.get("/db-test", (req, res) => {
//   db.query("SELECT 1", (err, result) => {
//     if (err) {
//       return res.status(500).json({ error: err.message });
//     }
//     res.json({ success: true, result });
//   });
// });

app.get("/" ,(req,res) =>{
    res.send("hello");
})

app.listen(port,() =>{
    console.log("server started");
})
