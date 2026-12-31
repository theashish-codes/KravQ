
const pool = require("./db");
const express = require('express');
const app = express();


app.use(express.json());

app.get("/health", (req, res) => {
    res.json({ status: "OK" });
});

app.get("/db-check", async (req, res) => {
    try {
        const result = await pool.query("SELECT NOW()");
        res.json(result.rows[0]);
    } catch (err) {
        console.error(err);
        res.status(500).json({ error: "Internal Server Error" });
    }
});

app.listen(5000, () => console.log("Server is running on port 5000"));