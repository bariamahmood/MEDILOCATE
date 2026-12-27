import { Link, NavLink } from "react-router-dom";
import { MapPin } from "lucide-react";
import "../styles/Navbar.css";

function Navbar() {
  return (
    <header className="navbar">
      <div className="navbar-container">
        <Link to="/" className="brand">
          <MapPin size={24} />
          <span>MediLocate</span>
        </Link>

        <nav className="nav-links">
          <NavLink to="/" end>
            Home
          </NavLink>
          <NavLink to="/about">About</NavLink>
          <NavLink to="/contact">Contact Us</NavLink>
        </nav>

        <Link to="/search" className="nav-button">
          Find Medicine
        </Link>
      </div>
    </header>
  );
}

export default Navbar;
