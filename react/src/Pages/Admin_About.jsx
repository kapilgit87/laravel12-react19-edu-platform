import React, { useState, useEffect } from "react";
import Admin_Sidebar from "./Admin_Sidebar";
import "./AdminAbout.css"; 

function Admin_About() {
  const [about, setAbout] = useState({});
  const [heading, setHeading] = useState("");
  const [paragraph, setParagraph] = useState("");
  const [image, setImage] = useState(null);
  const [message, setMessage] = useState("");

  const API_BASE = "http://localhost:8000/api";
  const ABOUT_ID = 1; 

  // 🔹 Fetch About record
  const fetchAbout = async () => {
    try {
      const res = await fetch(`${API_BASE}/AdminAboutShow/${ABOUT_ID}`);
      const data = await res.json();
      if (data) {
        setAbout(data);
        setHeading(data.heading || "");
        setParagraph(data.paragraph || "");
      }
    } catch (err) {
      console.error("Fetch Error:", err);
      setMessage("Failed to fetch About data.");
    }
  };

  useEffect(() => {
    fetchAbout();
  }, []);

  // 🔹 Update About
  const handleSubmit = async (e) => {
    e.preventDefault();
    if (!heading || !paragraph) return setMessage("Heading & paragraph required.");

    try {
      const formData = new FormData();
      formData.append("heading", heading);
      formData.append("paragraph", paragraph);
      if (image) formData.append("image", image); 

      const res = await fetch(`${API_BASE}/AdminAboutUpdate/${ABOUT_ID}`, {
        method: "POST",
        body: formData,
        credentials: "include",
      });

      const data = await res.json();
      setMessage(data.message || data.Message || "Updated successfully");
      setImage(null);
      fetchAbout();
    } catch (err) {
      console.error("Update Error:", err);
      setMessage("Something went wrong!");
    }
  };

  return (
    <div className="admin-about-container">
      <Admin_Sidebar />
      <div className="admin-about-content">
        <h2>About Admin Panel</h2>

        {message && <p className="message">{message}</p>}

        <div className="about-form-container">
          <form onSubmit={handleSubmit} encType="multipart/form-data">
            <div className="form-group">
              <label>Heading</label>
              <input
                type="text"
                placeholder="Heading"
                value={heading}
                onChange={(e) => setHeading(e.target.value)}
                required
              />
            </div>

            <div className="form-group">
              <label>Paragraph</label>
              <textarea
                placeholder="Paragraph"
                value={paragraph}
                onChange={(e) => setParagraph(e.target.value)}
                required
              />
            </div>

            <div className="form-group">
              <label>Image</label>
              <input type="file" onChange={(e) => setImage(e.target.files[0])} />
            </div>

            <button type="submit" className="update-btn">
              Update About
            </button>
          </form>

          {about.image && (
            <div className="current-image">
              <h4>Current Image</h4>
              <img
                src={`http://localhost:8000/${about.image}`}
                alt="About"
              />
            </div>
          )}
        </div>
      </div>
    </div>
  );
}

export default Admin_About;
