const express = require("express");
const db = require("../config/mysql_config.js");
const { FARE, RAZORPAY_KEYS } = require("../constant.js");

const router = express.Router();

const Razorpay = require("razorpay");

var instance = new Razorpay({
  key_id: RAZORPAY_KEYS.KEY_ID,
  key_secret: RAZORPAY_KEYS.KEY_SECRET,
});

router.get("/active/:user_id", (req, res) => {
  let result = {};
  const senior_citizen_query =
    "SELECT * FROM senior_citizen_bus_pass where date_of_expiry > now() and status = 1 and created_by = ?";

  db.query(senior_citizen_query, [req.params.user_id], (err, senior_citizen) => {
    if (err) {
      console.error("Error fetching senior pass:", err);
      return res.status(500).send({ error: "Database error" });
    }

    const student_query =
      "SELECT * FROM student where date_of_expiry > now() and status = 1 and created_by = ?";

    db.query(student_query, [req.params.user_id], (err, student) => {
      if (err) {
        console.error("Error fetching student pass:", err);
        return res.status(500).send({ error: "Database error" });
      }
      const worker_query =
        "SELECT * FROM workerinfo where date_of_expiry > now() and status = 1  and created_by = ?";

      db.query(worker_query, [req.params.user_id], (err, worker) => {
        if (err) {
          console.error("Error fetching worker pass:", err);
          return res.status(500).send({ error: "Database error" });
        }

        result.senior_citizen = senior_citizen;
        result.student = student;
        result.worker = worker;

        res.status(200).json(result);
      });
    });
  });
});

router.get("/renewal/:user_id", (req, res) => {
  let result = {};
  const senior_citizen_query =
    "SELECT * FROM senior_citizen_bus_pass where date_of_expiry < now() and status = 1 and created_by = ?";

  db.query(senior_citizen_query, [req.params.user_id], (err, senior_citizen) => {
    if (err) {
      console.error("Error fetching senior pass:", err);
      return res.status(500).send({ error: "Database error" });
    }

    const student_query =
      "SELECT * FROM student where date_of_expiry < now() and status = 1 and created_by = ?";

    db.query(student_query, [req.params.user_id], (err, student) => {
      if (err) {
        console.error("Error fetching student pass:", err);
        return res.status(500).send({ error: "Database error" });
      }
      const worker_query =
        "SELECT * FROM workerinfo where date_of_expiry < now() and status = 1  and created_by = ?";

      db.query(worker_query, [req.params.user_id], (err, worker) => {
        if (err) {
          console.error("Error fetching worker pass:", err);
          return res.status(500).send({ error: "Database error" });
        }

        result.senior_citizen = senior_citizen;
        result.student = student;
        result.worker = worker;

        res.status(200).json(result);
      });
    });
  });
});

router.post("/renew-pass/:pass_id", (req, res) => {
  let amount = 0;
  const { pass_for, passType } = req.body;
  if (pass_for == "senior_citizen") {
    if (passType == "daily") {
      amount = FARE.SENIOR_DAILY;
    } else if (passType == "weekly") {
      amount = FARE.SENIOR_WEEKLY;
    } else if (passType == "monthly") {
      amount = FARE.SENIOR_MONTHLY;
    }
  } else if (pass_for == "student") {
    if (passType == "daily") {
      amount = FARE.STUDENT_DAILY;
    } else if (passType == "weekly") {
      amount = FARE.STUDENT_WEEKLY;
    } else if (passType == "monthly") {
      amount = FARE.STUDENT_MONTHLY;
    }
  } else if (pass_for == "worker") {
    if (passType == "daily") {
      amount = FARE.WORKER_DAILY;
    } else if (passType == "weekly") {
      amount = FARE.WORKER_WEEKLY;
    } else if (passType == "monthly") {
      amount = FARE.WORKER_MONTHLY;
    }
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
      if (pass_for == "senior_citizen") {
        const query = `INSERT INTO senior_citizen_bus_pass 
      (seniorCitizenId, name, email, age, phone, address, passType, ageProof, aadharCard,photo, status,razorpay_order_id,is_payment_done,created_by) 
      SELECT seniorCitizenId, name, email, age, phone, address, passType, ageProof, aadharCard,photo ,0,?,0,created_by 
      FROM senior_citizen_bus_pass
      WHERE id =?`;

        db.query(query, [order.id, req.params.pass_id], (err) => {
          if (err) {
            console.error("Failed to insert data:", err.message);
            return res.status(500).json({ message: "Internal server error." });
          }

          let delete_query = `delete from senior_citizen_bus_pass where id = ?`;

          db.query(delete_query, [req.params.pass_id], (error) => {
            if (error) {
              console.error("Failed to delete data:", error.message);
              return res
                .status(500)
                .json({ message: "Internal server error." });
            }
          });
        });
      } else if (pass_for == "student") {
        const query = `INSERT INTO student 
        (name, phone,email,homeAddress, dob, gender, collegeName, fromAddress, toAddress, passType, photo, aadhar, bonafide,status,razorpay_order_id,is_payment_done,created_by) 
        SELECT name, phone,email,homeAddress, dob, gender, collegeName, fromAddress, toAddress, passType, photo, aadhar, bonafide,0,?,0,created_by
        FROM student
        WHERE id =?
        `;
        db.query(query, [order.id, req.params.pass_id], (err) => {
          if (err) {
            console.error("Failed to insert data:", err.message);
            return res.status(500).json({ message: "Internal server error." });
          }

          let delete_query = `delete from student where id = ?`;

          db.query(delete_query, [req.params.pass_id], (error) => {
            if (error) {
              console.error("Failed to delete data:", error.message);
              return res
                .status(500)
                .json({ message: "Internal server error." });
            }
          });
        });
      } else if (pass_for == "worker") {
        const query = `INSERT INTO workerinfo (full_name,email, phone_number, dob, gender, department, 
        designation, employee_type, office_address, from_address, to_address, pass_type, 
        photo, employee_proof,status,razorpay_order_id,is_payment_done,created_by)
        SELECT full_name,email, phone_number, dob, gender, department, 
        designation, employee_type, office_address, from_address, to_address, pass_type, 
        photo, employee_proof,0,?,0,created_by
        FROM workerinfo
        WHERE id =?`;

        db.query(query, [order.id, req.params.pass_id], (err) => {
          if (err) {
            console.error("Failed to insert data:", err.message);
            return res.status(500).json({ message: "Internal server error." });
          }

          let delete_query = `delete from workerinfo where id = ?`;

          db.query(delete_query, [req.params.pass_id], (error) => {
            if (error) {
              console.error("Failed to delete data:", error.message);
              return res
                .status(500)
                .json({ message: "Internal server error." });
            }
          });
        });
      }

      let data = {
        key: RAZORPAY_KEYS.KEY_ID,
        amount: order.amount,
        name: "Buss Pass Portal",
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
    }
  );
});

module.exports = router;
