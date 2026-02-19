import { NavLink } from 'react-router-dom';
import Footer from './Footer';
import Header from './Header';
import './Service.css';

function Service() {
  return (
    <>
      <Header />

      {/* Hero Section */}
      <div className="hero">
        <h1>Upgrade Your Skills with KapilUp</h1>
        <p>Learn smarter, grow faster, and achieve your goals with expert-led programs.</p>
        <button className="btn-hero">Start Learning</button>
      </div>

      {/* What We Offer */}
      <section className="section">
        <div className="section-title">
          <h2>What We Offer</h2>
          <p>High-quality online courses designed for your success.</p>
        </div>

        <div className="cards">
          <div className="card">
            <h3>Structured Courses</h3>
            <p>Step-by-step learning modules with videos, assignments, and certification.</p>
          </div>

          <div className="card">
            <h3>Live Interactive Classes</h3>
            <p>Engage directly with expert instructors in real-time sessions.</p>
          </div>

          <div className="card">
            <h3>Skill-Based Programs</h3>
            <p>Industry-relevant courses focused on real-world practical skills.</p>
          </div>

          <div className="card">
            <h3>Personal Mentorship</h3>
            <p>Get personalized guidance and doubt-clearing support from experts.</p>
          </div>
        </div>
      </section>

      {/* Why Choose Us */}
      <section className="why">
        <div className="section-title">
          <h2>Why Choose KapilUp?</h2>
          <p>Everything you need to grow and succeed online.</p>
        </div>

        <div className="cards">
          <div className="card">
            <h3>Expert Trainers</h3>
            <p>Learn from experienced professionals and industry leaders.</p>
          </div>

          <div className="card">
            <h3>Affordable Pricing</h3>
            <p>High-quality education at accessible pricing for everyone.</p>
          </div>

          <div className="card">
            <h3>Flexible Learning</h3>
            <p>Access courses anytime, anywhere on any device.</p>
          </div>

          <div className="card">
            <h3>Certification</h3>
            <p>Earn recognized certificates to boost your career profile.</p>
          </div>
        </div>
      </section>

      {/* Call to Action */}
      <div className="cta">
        <h2>Start Your Learning Journey Today</h2>
        <p>Upgrade your skills and unlock new opportunities with KapilUp.</p>
      <NavLink to='../Enroll'><button className="btn-cta">Enroll Now</button></NavLink>
      </div>

      <Footer />
    </>
  );
}

export default Service;
