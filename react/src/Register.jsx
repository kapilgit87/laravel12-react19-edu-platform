import { useState } from "react";
import './Register.css';
import {NavLink,useNavigate } from "react-router-dom";

function Register() {
 const  Navigate=useNavigate();
    const [name, setName] = useState('');
    const [email, setEmail] = useState('');
    const [password, setPassword] = useState('');
    const [message, setMessage] = useState('');

   async function HandleForm(e) {
    e.preventDefault(); 

    try {
        const response = await fetch("http://localhost:8000/api/register", {
            method: "POST",
            headers: { "Content-Type": "application/json" },
            body: JSON.stringify({ name, email, password })
        });

        const res = await response.json();
        console.log(res);

        if (response.ok && res.token) {

            localStorage.setItem("authToken", res.token);
            localStorage.setItem("username", res.name);

            Navigate('/admin');   // ✅ Auto login

        } else {
            setMessage(res.message || "Registration failed!");
        }

    } catch (error) {
        console.error("Error:", error);
        setMessage("Something went wrong!");
    }
}
  return (
  <div className="register-container">
    <div className="register-card">
      <h2 className="register-title">Create Account</h2>

      <form onSubmit={HandleForm} method="post" className="register-form">

        <div className="input-group">
          <label>Full Name</label>
          <input
            type="text"
            value={name}
            onChange={(e) => setName(e.target.value)}
            placeholder="Enter your name"
            required
          />
        </div>

        <div className="input-group">
          <label>Email Address</label>
          <input
            type="email"
            value={email}
            onChange={(e) => setEmail(e.target.value)}
            placeholder="Enter your email"
            required
          />
        </div>

        <div className="input-group">
          <label>Password</label>
          <input
            type="password"
            value={password}
            onChange={(e) => setPassword(e.target.value)}
            placeholder="Enter your password"
            required
          />
        </div>

        <button type="submit" className="register-button">
          Register
        </button>

<br /><br />
         <NavLink to="/"><button type="submit" className="login-btn">Back to Home</button></NavLink>
      </form>

      {message && (
        <p
          className={`message ${
            message.includes("successful") ? "success" : "error"
          }`}
        >
          {message}
        </p>
      )}
    </div>
  </div>
);
}

export default Register;
