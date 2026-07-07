const express = require("express");
const db = require("../config/mysql_config.js");
const bcrypt = require("bcrypt");
const router = express.Router();

router.post("/", (req, res) => {
  const { email, password } = req.body;

  // Validate input
  if (!email || !password) {
    console.log("Validation failed: Missing email or password");
    return res
      .status(400)
      .json({ success: false, message: "Email and password are required." });
  }

  // SQL query to find the user by email
  const sql = "SELECT * FROM users WHERE email = ?";
  db.query(sql, [email], (err, results) => {
    if (err) {
      console.error("Error fetching user:", err);
      return res.status(500).json({ success: false, message: "Server error" });
    }

    // Check if user exists
    if (results.length === 0) {
      console.log("Login failed: Invalid email or password");
      return res
        .status(401)
        .json({ success: false, message: "Invalid email or password." });
    }

    const user = results[0];

    // Compare the provided password with the stored hashed password
    bcrypt.compare(password, user.password, (err, isMatch) => {
      if (err) {
        console.error("Error comparing passwords:", err);
        return res
          .status(500)
          .json({ success: false, message: "Server error" });
      }

      // If password does not match
      if (!isMatch) {
        console.log("Login failed: Invalid email or password");
        return res
          .status(401)
          .json({ success: false, message: "Invalid email or password." });
      }

      // Successful login
      res.json({
        success: true,
        message: "Login successful!",
        userId: user.id,
      });
    });
  });
});

module.exports = router;
