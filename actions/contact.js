const express = require("express");
const db = require("../config/mysql_config.js");
const { sendEMail } = require("../config/mail.js");
const { MAIL_CONFIG } = require("../constant.js");

const router = express.Router();

// Route for handling inquiries
router.post("/", (req, res) => {
  const { name, email, route, concernType, message } = req.body;

  const inquiryData = { name, email, route, concernType, message };

  // Insert data into the inquiries table
  db.query("INSERT INTO inquiries SET ?", inquiryData, (err, result) => {
    if (err) {
      console.error("Error inserting data:", err.sqlMessage); // Log the error message
      return res
        .status(500)
        .json({ message: "Error submitting inquiry", error: err.sqlMessage });
    }

    sendEMail(
      "Received New Enquiy",
      `
  <h1>New Enquiry Received</h1>
  <table>
      <tr>
          <th>Name:</th>
          <td>${name}</td>
      </tr>
      <tr>
          <th>Email Address:</th>
          <td>${email}</td>
      </tr>
      <tr>
          <th>Route:</th>
          <td>${route}</td>
      </tr>
      <tr>
          <th>Concern Type:</th>
          <td>${concernType}</td>
      </tr>
      <tr>
          <th>Message:</th>
          <td>${message}</td>
      </tr>
  </table>
    `,
      MAIL_CONFIG.USERNAME
    );

    sendEMail(
      "Enquiry",
      "Thank you for sending us an inquiry,our team will contact you soon",
      email
    );

    res.status(200).json({ message: "Inquiry submitted successfully!" });
  });
});

router.get("/", (req, res) => {
  const query = "SELECT * FROM inquiries";

  db.query(query, (err, results) => {
    if (err) {
      console.error("Error fetching inquiries:", err);
      return res.status(500).send({ error: "Database error" });
    }
    res.status(200).json(results);
  });
});

module.exports = router;
