import { useState } from "react";
import { NavLink } from "react-router-dom";
import { FaUserCircle, FaBell, FaBars } from "react-icons/fa";
import "./Header.css"; // Import CSS

function Header() {
    const [menuOpen, setMenuOpen] = useState(false);
    const [userMenuOpen, setUserMenuOpen] = useState(false);

    return (
       <div>
         {/* Navbar */}
      <nav>
        <div className="nav-container">
          <div className="nav-brand">KapilUp</div>

          <div className={`nav-links ${menuOpen ? 'show' : ''}`}>
            <NavLink to="/" onClick={() => setMenuOpen(false)}>Home</NavLink>
            <NavLink to="/about" onClick={() => setMenuOpen(false)}>About</NavLink>
            <NavLink to="/service" onClick={() => setMenuOpen(false)}>Services</NavLink>
            <NavLink to="/contact" onClick={() => setMenuOpen(false)}>Contact</NavLink>
          </div>

          <div className="nav-buttons">
            <NavLink to="/login" className="nav-btn nav-btn-outline">Login</NavLink>
            <NavLink to="/register" className="nav-btn nav-btn-primary">Register</NavLink>
          </div>

          {/* Mobile menu toggle */}
          <div className="nav-toggle" onClick={() => setMenuOpen(!menuOpen)}>
            <span></span>
            <span></span>
            <span></span>
          </div>
        </div>
      </nav>
       </div>
    );
}

export default Header;
