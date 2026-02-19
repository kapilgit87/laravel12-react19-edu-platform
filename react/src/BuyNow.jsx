import React from "react";
import Header from "./Header";
import Footer from "./Footer";
import "./BuyNow.css";
import { NavLink } from "react-router-dom";

function BuyNow() {
  return (
    <>
      {/* Header */}
      <Header />

      {/* Hero Section */}
      <section className="buy-hero">
        <div className="container">
          <h1>Buy Your Course Now</h1>
          <p>Secure your spot and start learning instantly with KapilUp.</p>
          <NavLink to='../Cart'>  <button className="btn-buy">Buy Now</button></NavLink>
        </div>
      </section>

      {/* Course Details */}
      <section className="course-details">
        <div className="container">
          <h2>Course Overview</h2>
          <p>Get complete access to all modules, assignments, and mentorship.</p>

          <div className="details-cards">
            <div className="details-card">
              <h3>Price</h3>
              <p>$99 - One time payment</p>
            </div>
            <div className="details-card">
              <h3>Duration</h3>
              <p>6 Weeks Intensive Program</p>
            </div>
            <div className="details-card">
              <h3>Access</h3>
              <p>Lifetime access to course materials</p>
            </div>
            <div className="details-card">
              <h3>Support</h3>
              <p>24/7 support and mentorship</p>
            </div>
          </div>
        </div>
      </section>

      {/* Features */}
      <section className="course-features">
        <div className="container">
          <h2>Why Choose This Course?</h2>
          <ul>
            <li>Expert-led practical lessons</li>
            <li>Hands-on projects</li>
            <li>Certificate of completion</li>
            <li>Flexible learning schedule</li>
          </ul>
          <NavLink to='../Cart'>  <button className="btn-buy">Buy Now</button></NavLink>
        
        </div>
      </section>

      {/* Footer */}
      <Footer />
    </>
  );
}

export default BuyNow;
