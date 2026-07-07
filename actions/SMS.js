const express = require("express");
const router = express.Router();

// Import the Twilio module
const twilio = require("twilio");

// Your Twilio credentials from the dashboard
const accountSid = "AC6bb6087b0303148decb0c6850ef4c777"; // Replace with your Account SID
const authToken = "289d88693499a90676dc740066535b6e"; // Replace with your Auth Token
const client = twilio(accountSid, authToken);

// Function to send SMS
const sendSMS = (to, message) => {
  client.messages
    .create({
      body: message, // Message content
      messagingServiceSid: "MGe8afb6fe5cbdcf76fd0cb63f16ef169d", // Your Messaging Service SID
      to: +919322941422, // Recipient's phone number
    })
    .then((message) => {
      console.log("Message sent successfully:", message.sid);
    })
    .catch((error) => {
      console.error("Failed to send message:", error);
    });
};

// Example usage
sendSMS("+919322941422", "Hello! This is a test message from Twilio.");
module.exports = router;
