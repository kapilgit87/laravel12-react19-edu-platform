import { useEffect, useState } from 'react';
import './About.css';
import Footer from './Footer';
import Header from './Header';

function About() {
  const [content, setContent] = useState([]);
  const API_BASE = "http://localhost:8000";

  useEffect(() => {
    AboutContent();
  }, []);

  async function AboutContent() {
    const url = `${API_BASE}/api/AdminAboutView`;

    try {
      const response = await fetch(url);
      const data = await response.json();
      setContent(Array.isArray(data) ? data : [data]); // ensure array
    } catch (error) {
      console.error("Fetch error:", error);
    }
  }

  return (
    <div>
      <Header />

      <section className="hero">
        <h1>About LearnHub</h1>
        <p>Empowering students worldwide with high-quality online courses designed to boost skills, confidence, and career growth.</p>
      </section>

      <section className="about">
        <div className="about-text">
          {
            content.map((item, index) => (
              <div key={index}>
                <h2>{item.heading}</h2>
                <p>{item.paragraph}</p>
              </div>
            ))
          }
        </div>
        <div className="about-image">
          {
            content.length > 0 && content[0].image && (
              <img
                src={`${API_BASE}/${content[0].image}`}
                alt={content[0].heading}
              />
            )
          }
        </div>
      </section>

      <section className="stats">
        <div className="stat-box">
          <h3>50K+</h3>
          <p>Students Enrolled</p>
        </div>
        <div className="stat-box">
          <h3>120+</h3>
          <p>Premium Courses</p>
        </div>
        <div className="stat-box">
          <h3>35+</h3>
          <p>Expert Instructors</p>
        </div>
        <div className="stat-box">
          <h3>4.9★</h3>
          <p>Average Rating</p>
        </div>
      </section>

      <section className="team">
        <h2>Meet Our Experts</h2>
        <div className="team-members">
          <div className="member">
            <img src="https://randomuser.me/api/portraits/men/32.jpg" alt="John Carter" />
            <h4>John Carter</h4>
            <p>Full Stack Developer</p>
          </div>
          <div className="member">
            <img src="https://randomuser.me/api/portraits/women/44.jpg" alt="Sarah Lee" />
            <h4>Sarah Lee</h4>
            <p>UI/UX Designer</p>
          </div>
          <div className="member">
            <img src="https://randomuser.me/api/portraits/men/75.jpg" alt="Michael Smith" />
            <h4>Michael Smith</h4>
            <p>Digital Marketing Expert</p>
          </div>
        </div>
      </section>

      <Footer />
    </div>
  );
}

export default About;
