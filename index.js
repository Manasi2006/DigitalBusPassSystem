// const express = require("express");
// const bodyParser = require("body-parser");
// const path = require("path");
// const fs = require("fs");
// const signup = require("./actions/signup");
// const login = require("./actions/login");
// const contact = require("./actions/contact");
// const feedback = require("./actions/Feedback");
// const student_pass = require("./actions/student_pass");
// const senior = require("./actions/senior");
// const worker = require("./actions/worker");
// const profile = require("./actions/profile");
// const passanger = require("./actions/passanger");
// const user = require("./actions/user");


// const app = express();
// const port = 4000;

// // Middleware
// app.use(bodyParser.json());
// app.use(bodyParser.urlencoded({ extended: true }));
// app.use("/", express.static(path.join(__dirname, "public")));
// app.use("/", express.static(path.join(__dirname, "uploads")));

// // Ensure uploads directory exists
// if (!fs.existsSync("uploads")) {
//   fs.mkdirSync("uploads");
// }
// app.use("/api/signup", signup);
// app.use("/api/login", login);
// app.use("/api/inquiry", contact);
// app.use("/api/feedback", feedback);
// app.use("/api/student-pass", student_pass);
// app.use("/api/senior-pass", senior);
// app.use("/api/worker-pass", worker);
// app.use("/api/profile", profile);
// app.use("/api/passanger", passanger);
// app.use("/api/user", user);

// // Start server
// app.listen(port, () => {
//   console.log(`Server running at http://localhost:${port}`);
// });


const express = require("express");
const bodyParser = require("body-parser");
const path = require("path");
const fs = require("fs");
const signup = require("./actions/signup");
const login = require("./actions/login");
const contact = require("./actions/contact");
const feedback = require("./actions/Feedback");
const student_pass = require("./actions/student_pass");
const senior = require("./actions/senior");
const worker = require("./actions/worker");
const profile = require("./actions/profile");
const passanger = require("./actions/passanger");
const user = require("./actions/user");
// Create a new pass verification route
const pass = require("./actions/pass");

const app = express();
const port = 4000;

// Middleware
app.use(bodyParser.json());
app.use(bodyParser.urlencoded({ extended: true }));
app.use("/", express.static(path.join(__dirname, "public")));
app.use("/", express.static(path.join(__dirname, "uploads")));

// Ensure uploads directory exists
if (!fs.existsSync("uploads")) {
  fs.mkdirSync("uploads");
}
app.use("/api/signup", signup);
app.use("/api/login", login);
app.use("/api/inquiry", contact);
app.use("/api/feedback", feedback);
app.use("/api/student-pass", student_pass);
app.use("/api/senior-pass", senior);
app.use("/api/worker-pass", worker);
app.use("/api/profile", profile);
app.use("/api/passanger", passanger);
app.use("/api/user", user);
// Add the pass verification route
app.use("/api/pass", pass);

// Start server
app.listen(port, () => {
  console.log(`Server running at http://localhost:${port}`);
});