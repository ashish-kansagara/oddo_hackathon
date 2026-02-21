const db = require("../connection.js");
const bcrypt = require("bcryptjs");
const jwt = require("jsonwebtoken");

exports.login = async (req, res) => {
  const { email, password } = req.body;

  try {
    const [rows] = await db
      .promise()
      .query(
        `SELECT u.id, u.name, u.email, u.password, r.role_name
         FROM users u
         JOIN roles r ON u.role_id = r.id
         WHERE u.email = ? AND u.status='active'`,
        [email]
      );

    if (rows.length === 0) {
      return res.status(401).json({ message: "Invalid email or password" });
    }

    const user = rows[0];

    const isMatch = await bcrypt.compare(password, user.password);
    if (!isMatch) {
      return res.status(401).json({ message: "Invalid email or password" });
    }

    const token = jwt.sign(
      {
        id: user.id,
        role: user.role_name,
      },
      process.env.JWT_SECRET,
      { expiresIn: process.env.JWT_EXPIRE }
    );

    res.json({
      message: "Login successful",
      token,
      user: {
        id: user.id,
        name: user.name,
        email: user.email,
        role: user.role_name,
      },
    });
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
};


exports.register = async (req, res) => {
  const { name, email, password, role } = req.body;

  try {
    // 1. Check email exists
    const [existing] = await db
      .promise()
      .query("SELECT id FROM users WHERE email = ?", [email]);

    if (existing.length > 0) {
      return res.status(400).json({ message: "Email already registered" });
    }

    // 2. Get role_id from roles table
    const [roles] = await db
      .promise()
      .query("SELECT id FROM roles WHERE role_name = ?", [role]);

    if (roles.length === 0) {
      return res.status(400).json({ message: "Invalid role" });
    }

    const role_id = roles[0].id;

    // 3. Hash password
    const hashedPassword = await bcrypt.hash(password, 10);

    // 4. Insert user
    await db
      .promise()
      .query(
        `INSERT INTO users (name, email, password, role_id)
         VALUES (?,?,?,?)`,
        [name, email, hashedPassword, role_id]
      );

    res.status(201).json({
      message: "User registered successfully",
    });
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
};