import { useState } from "react";
import { useNavigate } from "react-router-dom";
import { LockKeyhole, Mail, ArrowRight } from "lucide-react";
import "../styles/PharmacyLogin.css";

function PharmacyLogin() {
  const navigate = useNavigate();

  const [email, setEmail] = useState("");
  const [password, setPassword] = useState("");

  function handleSubmit(e) {
    e.preventDefault();

    alert("Authentication will be connected when the backend is ready.");
  }

  return (
    <div className="pharmacy-login-page">
      <div className="pharmacy-login-card">
        <div className="login-icon">
          <LockKeyhole size={28} />
        </div>

        <span className="section-label">PHARMACY PORTAL</span>

        <h1>Welcome Back</h1>

        <p className="login-description">
          Sign in to manage your pharmacy's medicine inventory and availability.
        </p>

        <form onSubmit={handleSubmit}>
          <label htmlFor="email">Email Address</label>

          <div className="login-input-wrapper">
            <Mail size={18} />
            <input
              id="email"
              type="email"
              placeholder="Enter your pharmacy email"
              value={email}
              onChange={(e) => setEmail(e.target.value)}
              required
            />
          </div>

          <label htmlFor="password">Password</label>

          <div className="login-input-wrapper">
            <LockKeyhole size={18} />
            <input
              id="password"
              type="password"
              placeholder="Enter your password"
              value={password}
              onChange={(e) => setPassword(e.target.value)}
              required
            />
          </div>

          <button type="submit" className="login-button">
            Sign In <ArrowRight size={17} />
          </button>
        </form>

        <p className="login-footer">Pharmacy staff access only.</p>

        <button className="back-home-button" onClick={() => navigate("/")}>
          Back to MediLocate
        </button>
      </div>
    </div>
  );
}

export default PharmacyLogin;
