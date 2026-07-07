// new code code rejection reason

const express = require("express");
const db = require("../config/mysql_config.js");
const upload = require("../config/multer_config.js");
const crypto = require("crypto");
const { sendEMail } = require("../config/mail.js");
const router = express.Router();

const Razorpay = require("razorpay");
const { RAZORPAY_KEYS, FARE } = require("../constant.js");

var instance = new Razorpay({
  key_id: RAZORPAY_KEYS.KEY_ID,
  key_secret: RAZORPAY_KEYS.KEY_SECRET,
});

// Route to handle student pass application
router.post(
  "/",
  upload.fields([
    { name: "photo", maxCount: 1 },
    { name: "aadhar", maxCount: 1 },
    { name: "bonafide", maxCount: 1 },
    { name: "realtimePhoto", maxCount: 1 },
  ]),
  (req, res) => {
    try {
      // Extract data from the form
      const {
        name,
        phone,
        homeAddress,
        dob,
        gender,
        collegeName,
        fromAddress,
        toAddress,
        passType,
        email,
        user_id,
        realtimePhoto, // Realtime photo as base64 string
      } = req.body;

      // Extract file names
      const photo = req.files["photo"]?.[0]?.filename || null;
      const aadhar = req.files["aadhar"]?.[0]?.filename || null;
      const bonafide = req.files["bonafide"]?.[0]?.filename || null;

      // Validate required fields
      if (
        !name ||
        !phone ||
        !homeAddress ||
        !dob ||
        !gender ||
        !collegeName ||
        !fromAddress ||
        !toAddress ||
        !passType
      ) {
        return res.status(400).json({ error: "All fields are required." });
      }

      // Calculate amount based on pass type
      let amount = 0;
      if (passType == "daily") {
        amount = FARE.STUDENT_DAILY;
      } else if (passType == "weekly") {
        amount = FARE.STUDENT_WEEKLY;
      } else if (passType == "monthly") {
        amount = FARE.STUDENT_MONTHLY;
      }

      // Create Razorpay order
      instance.orders.create(
        {
          amount: amount * 100,
          currency: "INR",
          partial_payment: false,
        },
        (razorpay_error, order) => {
          if (razorpay_error) {
            console.error("Payment error:", razorpay_error);
            return res.status(500).json({
              error: "Failed to submit application. Please try again later.",
            });
          }

          // Convert base64 realtime photo to a file and save it
          let realtimePhotoFilename = null;
          if (realtimePhoto) {
            const base64Data = realtimePhoto.replace(/^data:image\/\w+;base64,/, "");
            const buffer = Buffer.from(base64Data, "base64");
            const filename = `realtimePhoto_${Date.now()}.png`;
            const filePath = `./uploads/${filename}`;

            require("fs").writeFileSync(filePath, buffer); // Save the file
            realtimePhotoFilename = filename;
          }

          // Insert application data into the database
          const query = `INSERT INTO student 
            (name, phone, email, homeAddress, dob, gender, collegeName, fromAddress, toAddress, passType, photo, aadhar, bonafide, realtimePhoto, status, razorpay_order_id, is_payment_done, created_by) 
            VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)`;
          const values = [
            name,
            phone,
            email,
            homeAddress,
            new Date(dob),
            gender,
            collegeName,
            fromAddress,
            toAddress,
            passType,
            photo,
            aadhar,
            bonafide,
            realtimePhotoFilename, // Save the filename of the realtime photo
            0, // Status: Pending
            order.id, // Razorpay order ID
            false, // Payment not done yet
            user_id, // User ID
          ];

          db.query(query, values, (err, result) => {
            if (err) {
              console.error("Database query failed:", err);
              return res.status(500).json({
                error: "Failed to submit application. Please try again later.",
              });
            }

            // Prepare Razorpay payment data
            let data = {
              key: RAZORPAY_KEYS.KEY_ID,
              amount: order.amount,
              name: "Bus Pass Portal",
              order_id: order.id,
              timeout: 60,
              prefill: {
                contact: req.body.phone,
                email: req.body.email,
              },
            };

            res.status(200).json({
              data: data,
            });
          });
        }
      );
    } catch (error) {
      console.error("Unexpected error:", error);
      res.status(500).json({
        error: "An unexpected error occurred. Please try again later.",
      });
    }
  }
);
// Route to verify payment
router.post("/verify-payment", (req, res) => {
  const shasum = crypto.createHmac("sha256", RAZORPAY_KEYS.KEY_SECRET);
  shasum.update(
    `${req.body.razorpay_order_id}|${req.body.razorpay_payment_id}`
  );

  const digest = shasum.digest("hex");

  if (digest == req.body.razorpay_signature) {
    let update_data = {
      razorpay_payment_id: req.body.razorpay_payment_id,
      razorpay_signature: req.body.razorpay_signature,
      is_payment_done: true,
    };

    const get_query = `SELECT * FROM student WHERE razorpay_order_id = ?`;
    db.query(get_query, [req.body.razorpay_order_id], (error, pass) => {
      if (error) {
        console.error("Database query failed:", error);
        return res.status(500).json({
          error:
            "Failed to verify application payment. Please try again later.",
        });
      }

      const query = `UPDATE student SET ? WHERE razorpay_order_id = ?`;
      db.query(
        query,
        [update_data, req.body.razorpay_order_id],
        (err, result) => {
          if (err) {
            console.error("Database query failed:", err);
            return res.status(500).json({
              error:
                "Failed to verify application payment. Please try again later.",
            });
          }

          // Send confirmation email
          sendEMail(
            "Application for pass received",
            "You have done a successful payment for the travel pass. We will look into the application and let you know soon.",
            pass[0].email
          );

          res.status(200).json({
            message: "Payment verification successful",
          });
        }
      );
    });
  } else {
    res.status(400).json({ error: "Payment verification failed" });
  }
});

// Route to fetch all student pass applications
router.get("/", (req, res) => {
  const query =
    "SELECT * FROM student WHERE status = 0 AND is_payment_done = 1";

  db.query(query, (err, results) => {
    if (err) {
      console.error("Error fetching student pass:", err);
      return res.status(500).send({ error: "Database error" });
    }
    res.status(200).json(results);
  });
});

// Route to fetch a specific student pass application by ID
router.get("/:id", (req, res) => {
  const id = req.params.id;
  const query = "SELECT * FROM student WHERE id = ?";

  db.query(query, [id], (err, results) => {
    if (err) {
      console.error("Error fetching student pass:", err);
      return res.status(500).send({ error: "Database error" });
    }
    res.status(200).json(results);
  });
});

// Route to change the status of a student pass application
router.put("/change-status/:id", (req, res) => {
  const get_pass = "SELECT * FROM student WHERE id = ?";

  db.query(get_pass, [req.params.id], (err, pass) => {
    if (err) {
      return res
        .status(500)
        .json({ message: "Error updating pass", error: err });
    }

    let get_type = pass[0]?.passType;
    let add_days = 0;
    if (req.body.status == 1) {
      if (get_type == "daily") {
        add_days = 1;
      } else if (get_type == "weekly") {
        add_days = 7;
      } else if (get_type == "monthly") {
        add_days = 30;
      }
    }

    var date = new Date();
    let doe = new Date(date.setDate(date.getDate() + add_days));
    
    // Add rejection reason to the database update if provided
    let updateFields = { status: req.body.status };
    
    if (req.body.status == 1) {
      updateFields.date_of_expiry = doe;
    }
    
    if (req.body.rejectionReason) {
      updateFields.rejection_reason = req.body.rejectionReason;
    }

    const query = "UPDATE student SET ? WHERE id = ?";
    db.query(query, [updateFields, req.params.id], (err, result) => {
      if (err)
        return res
          .status(500)
          .json({ message: "Error updating pass", error: err });

      // if (req.body.status == 1) {
      //   sendEMail(
      //     "Application for pass approved",
      //     "Your application for the pass is successfully approved. You can download your pass by logging into the portal.",
      //     pass[0].email
      //   );
      // } 

      // if (req.body.status == 1) {
      //   sendEMail(
      //     "Application for pass approved",
      //     '<>Your application for the pass with ID <strong>${pass[0].id}</strong></p>is successfully approved. You can download your pass by logging into the portal.</p>',
      //     pass[0].email
      //   );
      // }


      if (req.body.status == 1) {
        sendEMail(
          "Application for pass approved",
         
          `<p>Your application for the pass with ID </p><p><strong>${pass[0].id}</strong></p>is successfully approved. You can download your pass by logging into the portal.</p>`,
          pass[0].email
        );
      }

      else if (req.body.status == 2) {
        // Include rejection reason in the email
        const rejectionReason = req.body.rejectionReason || "No specific reason provided.";
        console.log("Rejection reason:", rejectionReason);
        sendEMail(
          "Application for pass rejected",
          `<p>Your application for the pass has been rejected for the following reason:</p><p><strong>${rejectionReason}</strong></p>If you have any questions, please contact the administrator for more information.</p>`,
          pass[0].email
        );
      }

      res.status(200).json({ message: "Pass status changed successfully" });
    });
  });
});

// Route to fetch all passes for a specific user
router.get("/user-passes/:userId", (req, res) => {
  const userId = req.params.userId;
  
  if (!userId) {
    return res.status(400).json({ error: "User ID is required" });
  }
  
  const query = "SELECT * FROM student WHERE created_by = ?";
  
  db.query(query, [userId], (err, results) => {
    if (err) {
      console.error("Error fetching user passes:", err);
      return res.status(500).json({ error: "Database error" });
    }
    
    res.status(200).json(results);
  });
});

module.exports = router;