const express = require("express");
const db = require("../config/mysql_config.js");
const bcrypt = require("bcrypt");
const router = express.Router();
const { sendEMail } = require("../config/mail.js");

// Handle signup POST request
router.post("/", async (req, res) => {
  const { email, password, confirmPassword } = req.body;

  // Validation checks
  if (!email || !password || !confirmPassword) {
    return res
      .status(400)
      .send("Email, password, and confirm password are required.");
  }
  if (password !== confirmPassword) {
    return res.status(400).send("Passwords do not match.");
  }
  if (password.length < 6) {
    return res.status(400).send("Password must be at least 6 characters long.");
  }

  try {
    // Hash the password before storing it
    const hashedPassword = await bcrypt.hash(password, 10);

    // SQL query to insert the user data
    const sql = "INSERT INTO users (email, password) VALUES (?, ?)";
    db.query(sql, [email, hashedPassword], (err, result) => {
      if (err) {
        console.error("Error storing user data:", err);
        return res
          .status(500)
          .send("Error storing user data. Please ensure the email is unique.");
      }
      const profile = "INSERT INTO profile (user_id, name) VALUES (?, ?)";
      db.query(profile, [result.insertId, email], (error, profile_result) => {
        if (err) {
          console.error("Error storing user data:", error);
          return res.status(500).send("Error storing user data.");
        }

        sendEMail(
          "Sign Up successful",
          "Congratulations.You have signed up for bus pass portal successfully. Book your first pass now!!!",
          email
        );
        res.status(201).json({
          success: true,
          message: "User signed up successfully!",
          userId: result?.insertId,
        });
      });
    });
  } catch (error) {
    console.error("Error hashing password:", error);
    return res.status(500).send("Server error");
  }
});

module.exports = router;
