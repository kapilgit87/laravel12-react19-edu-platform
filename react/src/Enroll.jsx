import React from "react";
import Header from "./Header";
import Footer from "./Footer";
import "./Enroll.css";

function Enroll() {
  return (
    <>
      {/* Header */}
      <Header />

      {/* Hero Section */}
      <section className="enroll-hero">
        <div className="container">
          <h1>Enroll in KapilUp Today</h1>
          <p>Unlock your potential with expert-led courses and mentorship.</p>
          <button className="btn-enroll">Get Started</button>
        </div>
      </section>

      {/* Courses Summary */}
      <section className="courses-summary">
        <div className="container">
          <h2>What You'll Get</h2>
          <p>Everything you need to upgrade your skills and career.</p>

          <div className="summary-cards">
            <div className="summary-card">
              <h3>Structured Learning</h3>
              <p>Step-by-step modules, videos, quizzes, and projects.</p>
            </div>
            <div className="summary-card">
              <h3>Expert Mentors</h3>
              <p>Learn from professionals with real-world experience.</p>
            </div>
            <div className="summary-card">
              <h3>Certificate</h3>
              <p>Earn a recognized certificate after course completion.</p>
            </div>
            <div className="summary-card">
              <h3>Flexible Schedule</h3>
              <p>Learn at your own pace, anytime, anywhere.</p>
            </div>
          </div>
        </div>
      </section>

      {/* Enroll Form */}
      <section className="enroll-form-section">
        <div className="container">
          <h2>Fill Your Details</h2>
          <form className="enroll-form">
            <input type="text" placeholder="Full Name" required />
            <input type="email" placeholder="Email Address" required />
            <input type="tel" placeholder="Phone Number" required />
            <select required>
              <option value="">Select Course</option>
              <option value="web-dev">Web Development</option>
              <option value="digital-marketing">Digital Marketing</option>
              <option value="data-science">Data Science</option>
              <option value="ui-ux">UI/UX Design</option>
            </select>
            <button type="submit" className="btn-submit">
              Enroll Now
            </button>
          </form>
        </div>
      </section>

      {/* Footer */}
      <Footer />
    </>
  );
}

export default Enroll;
