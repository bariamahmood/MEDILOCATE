import { useState } from "react";
import { useNavigate } from "react-router-dom";
import { Search, MapPin, Pill } from "lucide-react";
import "../styles/Home.css";

function Home() {
  const [medicine, setMedicine] = useState("");
  const navigate = useNavigate();

  function handleSearch(e) {
    e.preventDefault();
    if (medicine.trim()) {
      navigate(`/search?medicine=${encodeURIComponent(medicine.trim())}`);
    }
  }

  return (
    <div className="home-page">
      <section className="hero">
        <div className="hero-content">
          <span className="hero-label">YOUR MEDICINE, MADE EASIER TO FIND</span>

          <h1>
            Find your medicine.
            <br />
            <span>Find it nearby.</span>
          </h1>

          <p className="hero-description">
            Search for your prescribed medicines and discover nearby pharmacies
            where they are available.
          </p>

          <form className="search-form" onSubmit={handleSearch}>
            <Search size={21} className="search-icon" />
            <input
              type="text"
              placeholder="Enter medicine name..."
              value={medicine}
              onChange={(e) => setMedicine(e.target.value)}
            />
            <button type="submit">Search Medicine</button>
          </form>

          <p className="search-note">
            <MapPin size={15} />
            Find pharmacies near your location
          </p>
        </div>

        <div className="hero-visual">
          <div className="medicine-card">
            <div className="medicine-icon">
              <Pill size={35} />
            </div>
            <h3>Medicine availability</h3>
            <p>Search. Locate. Find.</p>
            <div className="availability-status">
              <span></span>
              Simple and convenient
            </div>
          </div>
        </div>
      </section>

      <section className="how-it-works">
        <div className="section-heading">
          <span className="section-label">HOW IT WORKS</span>
          <h2>Finding your medicine is simple</h2>
          <p>Three easy steps to help you locate your prescribed medicine.</p>
        </div>

        <div className="steps-container">
          <div className="step-card">
            <div className="step-number">01</div>
            <h3>Search</h3>
            <p>Enter the name of the medicine you need.</p>
          </div>

          <div className="step-card">
            <div className="step-number">02</div>
            <h3>Locate</h3>
            <p>Explore pharmacies that list your medicine as available.</p>
          </div>

          <div className="step-card">
            <div className="step-number">03</div>
            <h3>Find</h3>
            <p>View pharmacy details, location and medicine prices.</p>
          </div>
        </div>
      </section>
      <section className="why-medilocate">
        <div className="section-heading">
          <span className="section-label">WHY MEDILOCATE</span>
          <h2>A simpler way to find your medicine</h2>
          <p>Spend less time searching and make informed pharmacy choices.</p>
        </div>

        <div className="benefits-container">
          <div className="benefit-card">
            <h3>Save time</h3>
            <p>Check medicine availability before visiting a pharmacy.</p>
          </div>

          <div className="benefit-card">
            <h3>Find nearby pharmacies</h3>
            <p>Discover pharmacies around your preferred location.</p>
          </div>

          <div className="benefit-card">
            <h3>Compare prices</h3>
            <p>View listed medicine prices to make informed choices.</p>
          </div>
        </div>
      </section>
      {/* FEATURED PHARMACIES */}
      <section className="featured-pharmacies">
        <div className="section-heading">
          <span className="section-label">PHARMACY NETWORK</span>
          <h2>Explore nearby pharmacies</h2>
          <p>Find pharmacies where you can check medicine availability.</p>
        </div>

        <div className="pharmacy-container">
          <div className="pharmacy-card">
            <div className="pharmacy-card-top">
              <div className="pharmacy-icon">+</div>
              <span className="pharmacy-status">Registered pharmacy</span>
            </div>

            <h3>Pharmacy One</h3>
            <p>Cape Coast, Central Region</p>
            <span className="pharmacy-link">View pharmacy details →</span>
          </div>

          <div className="pharmacy-card">
            <div className="pharmacy-card-top">
              <div className="pharmacy-icon">+</div>
              <span className="pharmacy-status">Registered pharmacy</span>
            </div>

            <h3>Pharmacy Two</h3>
            <p>Cape Coast, Central Region</p>
            <span className="pharmacy-link">View pharmacy details →</span>
          </div>

          <div className="pharmacy-card">
            <div className="pharmacy-card-top">
              <div className="pharmacy-icon">+</div>
              <span className="pharmacy-status">Registered pharmacy</span>
            </div>

            <h3>Pharmacy Three</h3>
            <p>Cape Coast, Central Region</p>
            <span className="pharmacy-link">View pharmacy details →</span>
          </div>
        </div>
      </section>
    </div>
  );
}

export default Home;
