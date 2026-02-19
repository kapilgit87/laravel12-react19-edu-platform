
import "./Dashboard.css";
import { useNavigate, Navigate, NavLink } from "react-router-dom";
import React, { useState, useEffect } from "react";
import Admin_Sidebar from "./Admin_Sidebar";

function Dashboard() {
  const [username, setUsername] = useState("");

  useEffect(() => {
  const storedName = localStorage.getItem("username");
  if (storedName) {
    setUsername(storedName);
  }
}, []);
  const navigate = useNavigate();

  // ✅ Step 1: Check token
  const token = localStorage.getItem("authToken");

 
  if (!token) {
    return <Navigate to="/login" replace />;
  }

  return (
    <div className="admin-container">
    
    <Admin_Sidebar></Admin_Sidebar>

      {/* Main Content */}
      <div className="main-content">
        <div className="topbar">
          <h3>Dashboard Overview</h3>
          <div className="admin-profile">
         <span>Welcome, {username} 👋</span>
          </div>
        </div>

        <div className="cards">
          <div className="card">
            <h4>Total Users</h4>
            <p>1,245</p>
          </div>
          <div className="card">
            <h4>Total Orders</h4>
            <p>532</p>
          </div>
          <div className="card">
            <h4>Revenue</h4>
            <p>$12,450</p>
          </div>
          <div className="card">
            <h4>Pending Tasks</h4>
            <p>18</p>
          </div>
        </div>
      </div>
    </div>
  );
}

export default Dashboard;
