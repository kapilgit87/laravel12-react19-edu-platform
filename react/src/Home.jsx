import { useEffect, useState } from "react";
import { NavLink } from "react-router-dom";
import { FaUserCircle, FaBell, FaBars } from "react-icons/fa";
import "./Home.css"; // Import CSS
import Header from "./Header";
import Footer from "./Footer";


function Home() {
   const [content,setContent]=useState([]);
   const [course,setCourse]=useState([]);
    useEffect(()=>{
       contentView();
       pcourseView();
    },[])

    async function contentView(){
       const url="http://localhost:8000/api/contentView";
       const response=await fetch(url);
       let data=await response.json();
     setContent(data);
    }


     async function pcourseView(){
       const url="http://localhost:8000/api/pcourseView";
       const response=await fetch(url);
       let data=await response.json();
     setCourse(data);
    }
   

    return (
     <div>
<Header></Header>
   <section className="hero">
  <div className="hero-text">
    {content.length > 0 && (
      <>
        <h1>{content[0].heading}</h1>
        <p>{content[0].paragraph}</p>
       <NavLink to="/Contact"> <button>Explore Courses</button></NavLink>
      </>
    )}
  </div>
  <div className="hero-img">
    {content.length > 0 && (
      <img src={`http://localhost:8000/${content[0].image}`} alt="Online Learning" />
    )}
  </div>
</section>



 <section className="courses">
  <h2>Popular Courses</h2>
  <div className="course-container">
    {course.length > 0 ? (
      course.map((courses) => (
        <div className="course-card" key={courses.id}>
          <img 
            src={`http://localhost:8000/${courses.image}`} 
            alt={courses.heading} 
          />
          <h3 className="heading">{courses.heading}</h3>
          <p className="paragraph">{courses.paragraph}</p>
          <p className="price">{courses.price}</p>
         <NavLink to='BuyNow'><button>Buy Now</button></NavLink> 
        </div>
      ))
    ) : (
      <p>No courses available.</p>
    )}
  </div>
</section>


  
    <section className="cta">
        <h2>Start Learning Today</h2>
        <p>Join thousands of students already learning on LearnHub.</p>
        <br />
        <button>Get Started</button>
    </section>
     
<Footer></Footer>

     </div>
        
    );
}

export default Home;
