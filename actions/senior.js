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

// // Handle form submission
// router.post(
//   "/",
//   upload.fields([
//     { name: "ageProof", maxCount: 1 },
//     { name: "aadharCard", maxCount: 1 },
//     { name: "photo", maxCount: 1 },
//   ]),
//   (req, res) => {
//     const {
//       seniorCitizenId,
//       name,
//       age,
//       phone,
//       address,
//       passType,
//       email,
//       user_id,
//     } = req.body;

//     // Ensure files are uploaded
//     if (
//       !req.files ||
//       !req.files.ageProof ||
//       !req.files.aadharCard ||
//       !req.files.photo
//     ) {
//       return res.status(400).json({ message: "All files are required." });
//     }

//     // Extract file names
//     const ageProof = req.files["ageProof"]?.[0]?.filename || null;
//     const aadharCard = req.files["aadharCard"]?.[0]?.filename || null;
//     const photo = req.files["photo"]?.[0]?.filename || null;
//     let amount = 0;
//     if (passType == "daily") {
//       amount = FARE.SENIOR_DAILY;
//     } else if (passType == "weekly") {
//       amount = FARE.SENIOR_WEEKLY;
//     } else if (passType == "monthly") {
//       amount = FARE.SENIOR_MONTHLY;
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

//         const query = `INSERT INTO senior_citizen_bus_pass 
//       (seniorCitizenId, name, email, age, phone, address, passType, ageProof, aadharCard,photo, status,razorpay_order_id,is_payment_done,created_by) 
//       VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?,?,?,?,?,?)`;

//         const values = [
//           seniorCitizenId,
//           name,
//           email,
//           parseInt(age, 10),
//           phone,
//           address,
//           passType,
//           ageProof,
//           aadharCard,
//           photo,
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
//               contact: req.body.phone,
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
//     "SELECT * FROM senior_citizen_bus_pass where status = 0 and is_payment_done = 1";

//   db.query(query, (err, results) => {
//     if (err) {
//       console.error("Error fetching senior pass:", err);
//       return res.status(500).send({ error: "Database error" });
//     }
//     res.status(200).json(results);
//   });
// });

// router.get("/:id", (req, res) => {
//   const id = req.params.id;
//   const query = "SELECT * FROM senior_citizen_bus_pass where id = ?";

//   db.query(query, [id], (err, results) => {
//     if (err) {
//       console.error("Error fetching senior_citizen_bus_pass pass:", err);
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

//     const get_query = `select * from senior_citizen_bus_pass where razorpay_order_id = ?`;
//     db.query(get_query, [req.body.razorpay_order_id], (error, pass) => {
//       if (error) {
//         console.error("Database query failed:", error);
//         return res.status(500).json({
//           error:
//             "Failed to verify application payment. Please try again later.",
//         });
//       }
//       const query = `Update senior_citizen_bus_pass set ? where razorpay_order_id = ?`;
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
//   const get_pass = "select * from senior_citizen_bus_pass where id = ? ";
//   db.query(get_pass, [req.params.id], (err, pass) => {
//     if (err) {
//       return res
//         .status(500)
//         .json({ message: "Error updating pass", error: err });
//     }
//     let get_type = pass[0]?.passType;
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
//       "UPDATE senior_citizen_bus_pass SET status = ? , date_of_expiry = ? WHERE id = ?";
//     db.query(query, [req.body.status, doe, req.params.id], (err, result) => {
//       if (err) {
//         return res
//           .status(500)
//           .json({ message: "Error updating pass", error: err });
//       }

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


// new code after realtime photo and rejection reason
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

// Handle form submission
router.post(
  "/",
  upload.fields([
    { name: "ageProof", maxCount: 1 },
    { name: "aadharCard", maxCount: 1 },
    { name: "photo", maxCount: 1 },
    { name: "realtimePhoto", maxCount: 1 },
  ]),
  (req, res) => {
    try {
      const {
        seniorCitizenId,
        name,
        age,
        phone,
        address,
        passType,
        email,
        user_id,
        realtimePhoto, // Realtime photo as base64 string
      } = req.body;

      // Extract file names
      const ageProof = req.files["ageProof"]?.[0]?.filename || null;
      const aadharCard = req.files["aadharCard"]?.[0]?.filename || null;
      const photo = req.files["photo"]?.[0]?.filename || null;

      // Validate required fields
      if (
        !seniorCitizenId ||
        !name ||
        !age ||
        !phone ||
        !address ||
        !passType ||
        !email
      ) {
        return res.status(400).json({ error: "All fields are required." });
      }

      let amount = 0;
      if (passType == "daily") {
        amount = FARE.SENIOR_DAILY;
      } else if (passType == "weekly") {
        amount = FARE.SENIOR_WEEKLY;
      } else if (passType == "monthly") {
        amount = FARE.SENIOR_MONTHLY;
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

          const query = `INSERT INTO senior_citizen_bus_pass 
          (seniorCitizenId, name, email, age, phone, address, passType, ageProof, aadharCard, photo, realtimePhoto, status, razorpay_order_id, is_payment_done, created_by) 
          VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)`;

          const values = [
            seniorCitizenId,
            name,
            email,
            parseInt(age, 10),
            phone,
            address,
            passType,
            ageProof,
            aadharCard,
            photo,
            realtimePhotoFilename, // Save the filename of the realtime photo
            0, // Status: Pending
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

router.get("/", (req, res) => {
  const query =
    "SELECT * FROM senior_citizen_bus_pass WHERE status = 0 AND is_payment_done = 1";

  db.query(query, (err, results) => {
    if (err) {
      console.error("Error fetching senior pass:", err);
      return res.status(500).send({ error: "Database error" });
    }
    res.status(200).json(results);
  });
});

router.get("/:id", (req, res) => {
  const id = req.params.id;
  const query = "SELECT * FROM senior_citizen_bus_pass WHERE id = ?";

  db.query(query, [id], (err, results) => {
    if (err) {
      console.error("Error fetching senior_citizen_bus_pass:", err);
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

    const get_query = `SELECT * FROM senior_citizen_bus_pass WHERE razorpay_order_id = ?`;
    db.query(get_query, [req.body.razorpay_order_id], (error, pass) => {
      if (error) {
        console.error("Database query failed:", error);
        return res.status(500).json({
          error:
            "Failed to verify application payment. Please try again later.",
        });
      }
      const query = `UPDATE senior_citizen_bus_pass SET ? WHERE razorpay_order_id = ?`;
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
            message: "Payment verification successful",
          });
        }
      );
    });
  } else {
    res.status(400).json({ error: "Payment verification failed" });
  }
});

router.put("/change-status/:id", (req, res) => {
  const get_pass = "SELECT * FROM senior_citizen_bus_pass WHERE id = ?";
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

    const query = "UPDATE senior_citizen_bus_pass SET ? WHERE id = ?";
    db.query(query, [updateFields, req.params.id], (err, result) => {
      if (err) {
        return res
          .status(500)
          .json({ message: "Error updating pass", error: err });
      }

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
          `<p>Your application for the pass with ID:</p><is><strong>${pass[0].id}</strong> is successfully approved. You can download your pass by logging into the portal.</p>`,
          pass[0].email
        );
      }
      
      
      else if (req.body.status == 2) {
        // Include rejection reason in the email
        const rejectionReason = req.body.rejectionReason || "No specific reason provided.";
        console.log("Rejection reason:", rejectionReason);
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


