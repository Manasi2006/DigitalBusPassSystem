var nodemailer = require("nodemailer");
const { MAIL_CONFIG } = require("../constant");

// async function sendEMail(subject, message, sendTo, attachment, cc, bcc, type) {
//   const transporter = nodemailer.createTransport({
//     service: "gmail",
//     auth: {
//       user: MAIL_CONFIG.USERNAME,
//       pass: MAIL_CONFIG.PASSWORD,
//     },
//   });

//   let mailOptions = {
//     from: `"Buss Pass" <${MAIL_CONFIG.USERNAME}>`,
//     to: sendTo,
//     cc: cc,
//     bcc: bcc,
//     subject: subject,
//     html: message,
//     attachments: attachment,
//   };

//   transporter
//     .sendMail(mailOptions)
//     .then((info) => {
//       return true;
//     })
//     .catch(console.error);
// }

async function sendEMail(subject, message, sendTo, attachment, cc, bcc, type) {
  const transporter = nodemailer.createTransport({
    service: "gmail",
    auth: {
      user: MAIL_CONFIG.USERNAME,
      pass: MAIL_CONFIG.PASSWORD,
    },
  });

  let mailOptions = {
    from: `"Buss Pass" <${MAIL_CONFIG.USERNAME}>`,
    to: sendTo,
    cc: cc,
    bcc: bcc,
    subject: subject,
    html: message,
    attachments: attachment,
  };

  transporter
    .sendMail(mailOptions)
    .then((info) => {
      console.log("Email sent:", info.response); // Log success
      return true;
    })
    .catch((err) => {
      console.error("Error sending email:", err); // Log error
    });
}
module.exports = { sendEMail };
