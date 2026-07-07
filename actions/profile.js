// const express = require("express");
// const db = require("../config/mysql_config.js");
// const upload = require("../config/multer_config.js");

// const router = express.Router();

// router.post("/", upload.single("photo"), (req, res) => {
//   const { name, address, id } = req.body;

//   if (!name || !address) {
//     return res.status(400).send({ error: "name and address are required" });
//   }

//   const query =
//     "INSERT INTO profile (user_id,name, address,photo) VALUES (?, ?,?,?)";

//   db.query(query, [id, name, address, req.file?.filename], (err, result) => {
//     if (err) {
//       console.error("Error inserting profile: ", err);
//       return res.status(500).send({ error: "Database error" });
//     }
//     res.status(200).json({ message: "Profile submitted successfully" });
//   });
// });

// router.put("/:id", upload.single("photo"), (req, res) => {
//   let update_data = {
//     name: req.body.name,
//     address: req.body.address,
//     photo: req.file?.filename,
//   };
//   const query = "Update profile set ? where user_id = ?";

//   db.query(query, [update_data, req.params.id], (err, results) => {
//     if (err) {
//       console.error("Error updating profile:", err);
//       return res.status(500).send({ error: "Database error" });
//     }
//     res.status(200).json(results);
//   });
// });

// router.get("/:id", (req, res) => {
//   const query = "SELECT * FROM profile where user_id = ?";

//   db.query(query, [req.params.id], (err, results) => {
//     if (err) {
//       console.error("Error fetching profile:", err);
//       return res.status(500).send({ error: "Database error" });
//     }
//     res.status(200).json(results[0]);
//   });
// });

// module.exports = router;


const express = require("express");
const db = require("../config/mysql_config.js");
const upload = require("../config/multer_config.js");

const router = express.Router();

// =============================
// 1. Create Profile (POST)
// =============================
router.post("/", upload.single("photo"), (req, res) => {
  const { name, address, user_id } = req.body;

  if (!name || !address) {
    return res.status(400).send({ error: "Name and address are required" });
  }

  if (!user_id || isNaN(user_id)) {
    return res.status(400).send({ error: "Valid User ID is required" });
  }

  const query = "INSERT INTO profile (user_id, name, address, photo) VALUES (?, ?, ?, ?)";

  db.query(query, [user_id, name, address, req.file?.filename || null], (err, result) => {
    if (err) {
      console.error("Error inserting profile:", err);
      return res.status(500).send({ error: "Database error" });
    }
    res.status(201).json({ message: "Profile submitted successfully" });
  });
});

// =============================
// 2. Update Profile (PUT)
// =============================
router.put("/:id", upload.single("photo"), (req, res) => {
  const userId = req.params.id;

  if (!userId || isNaN(userId)) {
    return res.status(400).send({ error: "Invalid User ID" });
  }

  let update_data = {
    name: req.body.name,
    address: req.body.address,
  };

  if (req.file?.filename) {
    update_data.photo = req.file.filename;
  } else {
    delete update_data.photo; // Prevent updating with undefined
  }

  // Check if user exists before updating
  const checkUserQuery = "SELECT * FROM profile WHERE user_id = ?";
  db.query(checkUserQuery, [userId], (err, results) => {
    if (err) {
      console.error("Error checking user:", err);
      return res.status(500).send({ error: "Database error" });
    }

    if (results.length === 0) {
      return res.status(404).send({ error: "User not found" });
    }

    // Proceed with update query
    const updateQuery = "UPDATE profile SET ? WHERE user_id = ?";
    db.query(updateQuery, [update_data, userId], (err, results) => {
      if (err) {
        console.error("Error updating profile:", err);
        return res.status(500).send({ error: "Database error" });
      }
      res.status(200).json({ message: "Profile updated successfully", results });
    });
  });
});

// =============================
// 3. Get Profile (GET)
// =============================
router.get("/:id", (req, res) => {
  const userId = req.params.id;

  if (!userId || isNaN(userId)) {
    return res.status(400).send({ error: "Invalid User ID" });
  }

  const query = "SELECT * FROM profile WHERE user_id = ?";
  db.query(query, [userId], (err, results) => {
    if (err) {
      console.error("Error fetching profile:", err);
      return res.status(500).send({ error: "Database error" });
    }

    if (results.length === 0) {
      return res.status(404).send({ error: "Profile not found" });
    }

    res.status(200).json(results[0]);
  });
});

module.exports = router;

