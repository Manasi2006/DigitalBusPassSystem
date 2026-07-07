// const express = require("express");
// const db = require("../config/mysql_config.js");
// const upload = require("../config/multer_config.js");
// const crypto = require("crypto");
// const { sendEMail } = require("../config/mail.js");

// const router = express.Router();

// const Razorpay = require("razorpay");
// const { RAZORPAY_KEYS, FARE } = require("../constant.js");

// var instance = new Razorpay({
//   key_id: RAZORPAY_KEYS.KEY_ID,
//   key_secret: RAZORPAY_KEYS.KEY_SECRET,
// });

// // Multer setup for handling file uploads

// // Endpoint to handle form submission and file upload
// router.post(
//   "/",
//   upload.fields([
//     { name: "photo", maxCount: 1 },
//     { name: "employeeProof", maxCount: 1 },
//   ]),
//   (req, res) => {
//     // Extract form data from the request body
//     const {
//       full_name,
//       phone_number,
//       dob,
//       gender,
//       department,
//       designation,
//       employee_type,
//       office_address,
//       from_address,
//       to_address,
//       pass_type,
//       email,
//       user_id,
//     } = req.body;

//     // Extract file paths for uploaded files
//     const photoPath = req.files["photo"]
//       ? req.files["photo"][0].filename
//       : null;
//     const employeeProofPath = req.files["employeeProof"]
//       ? req.files["employeeProof"][0].filename
//       : null;

//     let amount = 0;
//     if (pass_type == "daily") {
//       amount = FARE.WORKER_DAILY;
//     } else if (pass_type == "weekly") {
//       amount = FARE.WORKER_WEEKLY;
//     } else if (pass_type == "monthly") {
//       amount = FARE.WORKER_MONTHLY;
//     }

//     instance.orders.create(
//       {
//         amount: amount * 100,
//         currency: "INR",
//         partial_payment: false,
//       },
//       (razorpay_error, order) => {
//         if (razorpay_error) {
//           console.error("Payment error:", razorpay_error);
//           return res.status(500).json({
//             error: "Failed to submit application. Please try again later.",
//           });
//         }

//         const query = `INSERT INTO workerinfo (full_name,email, phone_number, dob, gender, department, 
//         designation, employee_type, office_address, from_address, to_address, pass_type, 
//         photo, employee_proof,status,razorpay_order_id,is_payment_done,created_by) 
//        VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?,?,?,?,?,?)`;

//         const values = [
//           full_name,
//           email,
//           phone_number,
//           new Date(dob),
//           gender,
//           department,
//           designation,
//           employee_type,
//           office_address,
//           from_address,
//           to_address,
//           pass_type,
//           photoPath,
//           employeeProofPath,
//           0,
//           order.id,
//           false,
//           user_id,
//         ];

//         db.query(query, values, (err) => {
//           if (err) {
//             console.error("Failed to insert data:", err.message);
//             return res.status(500).json({ message: "Internal server error." });
//           }
//           let data = {
//             key: RAZORPAY_KEYS.KEY_ID,
//             amount: order.amount,
//             name: "Buss Pass Portal",
//             order_id: order.id,
//             timeout: 60,
//             prefill: {
//               contact: req.body.phone_number,
//               email: req.body.email,
//             },
//           };

//           res.status(200).json({
//             data: data,
//           });
//         });
//       }
//     );
//   }
// );

// router.get("/", (req, res) => {
//   const query =
//     "SELECT * FROM workerinfo where status = 0 and is_payment_done = 1";

//   db.query(query, (err, results) => {
//     if (err) {
//       console.error("Error fetching worker pass:", err);
//       return res.status(500).send({ error: "Database error" });
//     }
//     res.status(200).json(results);
//   });
// });

// router.get("/:id", (req, res) => {
//   const id = req.params.id;
//   const query = "SELECT * FROM workerinfo where id = ?";

//   db.query(query, [id], (err, results) => {
//     if (err) {
//       console.error("Error fetching workerinfo pass:", err);
//       return res.status(500).send({ error: "Database error" });
//     }
//     res.status(200).json(results);
//   });
// });

// router.post("/verify-payment", (req, res) => {
//   const shasum = crypto.createHmac("sha256", RAZORPAY_KEYS.KEY_SECRET);
//   shasum.update(
//     `${req.body.razorpay_order_id}|${req.body.razorpay_payment_id}`
//   );

//   const digest = shasum.digest("hex");

//   if (digest == req.body.razorpay_signature) {
//     let update_data = {
//       razorpay_payment_id: req.body.razorpay_payment_id,
//       razorpay_signature: req.body.razorpay_signature,
//       is_payment_done: true,
//     };

//     const get_query = `select * from workerinfo where razorpay_order_id = ?`;
//     db.query(get_query, [req.body.razorpay_order_id], (error, pass) => {
//       if (error) {
//         console.error("Database query failed:", error);
//         return res.status(500).json({
//           error:
//             "Failed to verify application payment. Please try again later.",
//         });
//       }
//       const query = `Update workerinfo set ? where razorpay_order_id = ?`;
//       db.query(
//         query,
//         [update_data, req.body.razorpay_order_id],
//         (err, result) => {
//           if (err) {
//             console.error("Database query failed:", err);
//             return res.status(500).json({
//               error:
//                 "Failed to verify application payment. Please try again later.",
//             });
//           }

//           sendEMail(
//             "Application for pass received",
//             "You have done a suucessful payement for travel pass.We will look into the application and let you know soon",
//             pass[0].email
//           );

//           res.status(200).json({
//             message: "Payment Verification successful",
//           });
//         }
//       );
//     });
//   }
// });

// router.put("/change-status/:id", (req, res) => {
//   const get_pass = "select * from workerinfo where id = ? ";

//   db.query(get_pass, [req.params.id], (err, pass) => {
//     if (err) {
//       return res
//         .status(500)
//         .json({ message: "Error updating pass", error: err });
//     }
//     let get_type = pass[0]?.pass_type;
//     let add_days = 0;
//     if (req.body.status == 1) {
//       if (get_type == "daily") {
//         add_days = 1;
//       } else if (get_type == "weekly") {
//         add_days = 7;
//       } else if (get_type == "monthly") {
//         add_days = 30;
//       }
//     }
//     var date = new Date();

//     let doe = new Date(date.setDate(date.getDate() + add_days));
//     const query =
//       "UPDATE workerinfo SET status = ?,date_of_expiry = ? WHERE id = ?";
//     db.query(query, [req.body.status, doe, req.params.id], (err, result) => {
//       if (err)
//         return res
//           .status(500)
//           .json({ message: "Error updating pass", error: err });

//       if (req.body.status == 1) {
//         sendEMail(
//           "Application for pass approved",
//           "Your application to pass is successfully approved.You can download your pass by logging into the portal",
//           pass[0].email
//         );
//       } else if (req.body.status == 2) {
//         sendEMail(
//           "Application for pass reject",
//           "Your application to pass is rejected.Contact admin for more information",
//           pass[0].email
//         );
//       }

//       res.status(200).json({ message: "Pass status changed successfully" });
//     });
//   });
// });

// module.exports = router;



// new code after realtime image and rejection email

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

// Endpoint to handle form submission and file upload
router.post(
  "/",
  upload.fields([
    { name: "photo", maxCount: 1 },
    { name: "employeeProof", maxCount: 1 },
    { name: "realtimePhoto", maxCount: 1 },
  ]),
  (req, res) => {
    // Extract form data from the request body
    const {
      full_name,
      phone_number,
      dob,
      gender,
      department,
      designation,
      employee_type,
      office_address,
      from_address,
      to_address,
      pass_type,
      email,
      user_id,
      realtimePhoto, // Add realtimePhoto as base64 string
    } = req.body;

    // Extract file paths for uploaded files
    const photoPath = req.files["photo"]
      ? req.files["photo"][0].filename
      : null;
    const employeeProofPath = req.files["employeeProof"]
      ? req.files["employeeProof"][0].filename
      : null;

    let amount = 0;
    if (pass_type == "daily") {
      amount = FARE.WORKER_DAILY;
    } else if (pass_type == "weekly") {
      amount = FARE.WORKER_WEEKLY;
    } else if (pass_type == "monthly") {
      amount = FARE.WORKER_MONTHLY;
    }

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

        const query = `INSERT INTO workerinfo (full_name, email, phone_number, dob, gender, department, 
        designation, employee_type, office_address, from_address, to_address, pass_type, 
        photo, employee_proof, realtimePhoto, status, razorpay_order_id, is_payment_done, created_by) 
       VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)`;

        const values = [
          full_name,
          email,
          phone_number,
          new Date(dob),
          gender,
          department,
          designation,
          employee_type,
          office_address,
          from_address,
          to_address,
          pass_type,
          photoPath,
          employeeProofPath,
          realtimePhotoFilename, // Add realtimePhoto filename
          0,
          order.id,
          false,
          user_id,
        ];

        db.query(query, values, (err) => {
          if (err) {
            console.error("Failed to insert data:", err.message);
            return res.status(500).json({ message: "Internal server error." });
          }
          let data = {
            key: RAZORPAY_KEYS.KEY_ID,
            amount: order.amount,
            name: "Bus Pass Portal",
            order_id: order.id,
            timeout: 60,
            prefill: {
              contact: req.body.phone_number,
              email: req.body.email,
            },
          };

          res.status(200).json({
            data: data,
          });
        });
      }
    );
  }
);

router.get("/", (req, res) => {
  const query =
    "SELECT * FROM workerinfo where status = 0 and is_payment_done = 1";

  db.query(query, (err, results) => {
    if (err) {
      console.error("Error fetching worker pass:", err);
      return res.status(500).send({ error: "Database error" });
    }
    res.status(200).json(results);
  });
});

router.get("/:id", (req, res) => {
  const id = req.params.id;
  const query = "SELECT * FROM workerinfo where id = ?";

  db.query(query, [id], (err, results) => {
    if (err) {
      console.error("Error fetching workerinfo pass:", err);
      return res.status(500).send({ error: "Database error" });
    }
    res.status(200).json(results);
  });
});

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

    const get_query = `select * from workerinfo where razorpay_order_id = ?`;
    db.query(get_query, [req.body.razorpay_order_id], (error, pass) => {
      if (error) {
        console.error("Database query failed:", error);
        return res.status(500).json({
          error:
            "Failed to verify application payment. Please try again later.",
        });
      }
      const query = `Update workerinfo set ? where razorpay_order_id = ?`;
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

          sendEMail(
            "Application for pass received",
            "You have done a successful payment for the travel pass. We will look into the application and let you know soon.",
            pass[0].email
          );

          res.status(200).json({
            message: "Payment Verification successful",
          });
        }
      );
    });
  } else {
    res.status(400).json({ error: "Payment verification failed" });
  }
});

router.put("/change-status/:id", (req, res) => {
  const get_pass = "select * from workerinfo where id = ? ";

  db.query(get_pass, [req.params.id], (err, pass) => {
    if (err) {
      return res
        .status(500)
        .json({ message: "Error updating pass", error: err });
    }
    let get_type = pass[0]?.pass_type;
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

    const query = "UPDATE workerinfo SET ? WHERE id = ?";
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

      if (req.body.status == 1) {
        sendEMail(
          "Application for pass approved",
         
          `<p>Your application for the pass with ID:</p><p><strong>${pass[0].id}</strong></p><p>is successfully approved. You can download your pass by logging into the portal.</p>`,
         
          pass[0].email
        );
      }
      
      
      else if (req.body.status == 2) {
        // Include rejection reason in the email
        const rejectionReason = req.body.rejectionReason || "No specific reason provided.";
        sendEMail(
          "Application for pass rejected",
          `<p>Your application for the pass has been rejected for the following reason:</p><p><strong>${rejectionReason}</strong></p><p>If you have any questions, please contact the administrator for more information.</p>`,
          pass[0].email
        );
      }

      res.status(200).json({ message: "Pass status changed successfully" });
    });
  });
});

module.exports = router;

