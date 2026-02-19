import React, { useEffect, useState } from "react";
import { useNavigate } from "react-router-dom";
import "./Admin_Home_content.css";
import Admin_Sidebar from "./Admin_Sidebar";

function Admin_Home_content() {
  const navigate = useNavigate();
  const BASE_URL = "http://127.0.0.1:8000/api";
  const IMAGE_BASE = "http://127.0.0.1:8000/content/";

  const [posts, setPosts] = useState([]);
  const [heading, setHeading] = useState("");
  const [paragraph, setParagraph] = useState("");
  const [image, setImage] = useState(null);
  const [editId, setEditId] = useState(null);
  const [message, setMessage] = useState("");

  // ================= LOGIN CHECK =================
  useEffect(() => {
    const token = localStorage.getItem("authToken");
    if (!token) {
      navigate("/login"); // redirect agar login nahi hua
    } else {
      fetchPosts(); // login hai → load content
    }
  }, []);

  const fetchPosts = async () => {
    const res = await fetch(`${BASE_URL}/contentView`, {
      headers: {
        Authorization: `Bearer ${localStorage.getItem("authToken")}`,
      },
    });
    const data = await res.json();
    setPosts(data);
  };

  const handleSubmit = async (e) => {
    e.preventDefault();

    const formData = new FormData();
    formData.append("heading", heading);
    formData.append("paragraph", paragraph);
    if (image) formData.append("image", image);

    const url = editId
      ? `${BASE_URL}/contentEdit/${editId}`
      : `${BASE_URL}/contentAdd`;

    await fetch(url, {
      method: "POST",
      headers: {
        Authorization: `Bearer ${localStorage.getItem("authToken")}`,
      },
      body: formData,
    });

    setMessage(editId ? "Content Updated ✅" : "Content Added ✅");
    setHeading("");
    setParagraph("");
    setImage(null);
    setEditId(null);

    fetchPosts();
    setTimeout(() => setMessage(""), 3000);
  };

  const handleDelete = async (id) => {
    if (!window.confirm("Delete this content?")) return;

    await fetch(`${BASE_URL}/contentDelete/${id}`, {
      method: "DELETE",
      headers: {
        Authorization: `Bearer ${localStorage.getItem("authToken")}`,
      },
    });

    setMessage("Content Deleted ✅");
    fetchPosts();
    setTimeout(() => setMessage(""), 3000);
  };

  const handleEdit = async (id) => {
    const res = await fetch(`${BASE_URL}/contentShow/${id}`, {
      headers: {
        Authorization: `Bearer ${localStorage.getItem("authToken")}`,
      },
    });
    const data = await res.json();

    setHeading(data.heading);
    setParagraph(data.paragraph);
    setEditId(data.id);

    window.scrollTo({ top: 0, behavior: "smooth" });
  };

  return (
    <div className="admin-layout">
      <Admin_Sidebar />

      <div className="admin-content">
        <h2 className="page-title">Content Management</h2>

        {message && <div className="success-message">{message}</div>}

        {/* FORM CARD */}
        <div className="card">
          <h3 className="form-title">
            {editId ? "Update Content" : "Add New Content"}
          </h3>

          <form onSubmit={handleSubmit}>
            <input
              type="text"
              placeholder="Heading"
              value={heading}
              onChange={(e) => setHeading(e.target.value)}
              className="form-input"
              required
            />

            <textarea
              placeholder="Paragraph"
              value={paragraph}
              onChange={(e) => setParagraph(e.target.value)}
              className="form-input"
              required
            />

            <input
              type="file"
              onChange={(e) => setImage(e.target.files[0])}
              className="file-input"
            />

            <button
              type="submit"
              className={`btn ${editId ? "btn-update" : "btn-add"}`}
            >
              {editId ? "Update Content" : "Add Content"}
            </button>
          </form>
        </div>

        {/* CONTENT GRID */}
        <div className="content-grid">
          {posts.map((post) => (
            <div key={post.id} className="content-card">
              <h4 className="content-title">{post.heading}</h4>
              <p className="content-text">{post.paragraph}</p>

              {post.image && (
                <img
                  src={IMAGE_BASE + post.image}
                  alt="content"
                  className="content-image"
                />
              )}

              <div className="btn-group">
                <button
                  onClick={() => handleEdit(post.id)}
                  className="btn btn-edit"
                >
                  Edit
                </button>

                <button
                  onClick={() => handleDelete(post.id)}
                  className="btn btn-delete"
                >
                  Delete
                </button>
              </div>
            </div>
          ))}
        </div>
      </div>
    </div>
  );
}

export default Admin_Home_content;
