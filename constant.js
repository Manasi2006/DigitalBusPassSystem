
const RAZORPAY_KEYS = {
  KEY_ID: "rzp_test_SQE5D6OzNjHFh3",
  KEY_SECRET: "O2bCbDXgT10zU2TmjqMGZ69Z",
};

const FARE = {
  STUDENT_DAILY: 30,
  STUDENT_WEEKLY: 120,
  STUDENT_MONTHLY: 450,
  WORKER_DAILY: 30,
  WORKER_WEEKLY: 120,
  WORKER_MONTHLY: 450,
  SENIOR_DAILY: 30,
  SENIOR_WEEKLY: 120,
  SENIOR_MONTHLY: 450,
};

const DATABASE_COFIG = {
  HOST: "localhost",
  USER: "root",
  PASSWORD: "root123",
  DB_NAME: "bus_pass_portal",
  PORT: "3306",
};

const MAIL_CONFIG = {
  USERNAME: "buspass855@gmail.com",
  PASSWORD: "lknvypbooqpjramx",
};

module.exports = { RAZORPAY_KEYS, FARE, DATABASE_COFIG, MAIL_CONFIG };  