const express = require("express");
const db = require("../config/mysql_config.js");
const upload = require("../config/multer_config.js");

const router = express.Router();

router.get("/", (req, res) => {
  let result = {};
  const senior_citizen_query =
    "SELECT * FROM senior_citizen_bus_pass where date_of_expiry > now() and status =1";

  db.query(senior_citizen_query, (err, senior_citizen) => {
    if (err) {
      console.error("Error fetching senior pass:", err);
      return res.status(500).send({ error: "Database error" });
    }

    const student_query =
      "SELECT * FROM student where date_of_expiry > now() and status =1";

    db.query(student_query, (err, student) => {
      if (err) {
        console.error("Error fetching student pass:", err);
        return res.status(500).send({ error: "Database error" });
      }
      const worker_query =
        "SELECT * FROM workerinfo where date_of_expiry > now() and status =1";

      db.query(worker_query, (err, worker) => {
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

module.exports = router;
