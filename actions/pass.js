const express = require("express");
const router = express.Router();
const db = require("../config/mysql_config.js");

router.get("/:passId", async (req, res) => {
  try {

    const passId = req.params.passId.trim();

    const [rows] = await db.query(
      "SELECT * FROM student WHERE id = ?",
      [passId]
    );

    if (rows.length > 0) {
      return res.json(rows[0]);
    }

    return res.status(404).json({ error: "Pass not found" });

  } catch (error) {
    console.error("Error verifying pass:", error);
    return res.status(500).json({ error: error.message });
  }
});

module.exports = router;
