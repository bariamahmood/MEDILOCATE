import { Link } from "react-router-dom";
import { MapPin, Mail } from "lucide-react";

function Footer() {
  return (
    <footer className="footer">
      <div className="footer-container">
        <div className="footer-brand">
          <h2>
            MediLocate<span>.</span>
          </h2>
          <p>Helping you find prescribed medicines at pharmacies near you.</p>
        </div>

        <div className="footer-links">
          <h3>Quick Links</h3>
          <Link to="/">Home</Link>
          <Link to="/about">About Us</Link>
          <Link to="/contact">Contact Us</Link>
        </div>

        <div className="footer-contact">
          <h3>Get in Touch</h3>
          <p>
            <MapPin size={16} /> Cape Coast, Ghana
          </p>
          <p>
            <Mail size={16} /> info@medilocate.com
          </p>
        </div>
      </div>

      <div className="footer-bottom">
        <p>© {new Date().getFullYear()} MediLocate. All rights reserved.</p>
      </div>
    </footer>
  );
}

export default Footer;
