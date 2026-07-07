const express = require("express");
const db = require("../config/mysql_config.js");

const router = express.Router();
// Routes

router.post("/", (req, res) => {
  const { username, message } = req.body;

  if (!username || !message) {
    return res.status(400).send({ error: "Username and message are required" });
  }

  const query = "INSERT INTO feed (username, message) VALUES (?, ?)";

  db.query(query, [username, message], (err, result) => {
    if (err) {
      console.error("Error inserting feedback: ", err);
      return res.status(500).send({ error: "Database error" });
    }
    res.status(200).json({ message: "Feedback submitted successfully" });
  });
});

// // 2. Fetch feedback
router.get("/", (req, res) => {
  const query = "SELECT * FROM feed";

  db.query(query, (err, results) => {
    if (err) {
      console.error("Error fetching feedback:", err);
      return res.status(500).send({ error: "Database error" });
    }
    res.status(200).json(results);
  });
});

// // 3. Delete feedback
router.delete("/:id", (req, res) => {
  const feedbackId = req.params.id;
  const query = "DELETE FROM feed WHERE id = ?";

  db.query(query, [feedbackId], (err, result) => {
    if (err) {
      console.error("Error deleting feedback:", err);
      return res.status(500).send({ error: "Database error" });
    }
    res.status(200).json({ message: "Feedback deleted successfully" });
  });
});

module.exports = router;
