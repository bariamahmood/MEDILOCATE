import { Search, MapPin, ClipboardList, HeartHandshake } from "lucide-react";
import "../styles/About.css";

function About() {
  return (
    <div className="about-page">
      <section className="about-hero">
        <span className="section-label">ABOUT MEDILOCATE</span>
        <h1>Making medicine discovery easier.</h1>
        <p>
          We help patients find pharmacies where their prescribed medicines are
          listed as available, saving time and making the search easier.
        </p>
      </section>

      <section className="about-introduction">
        <div className="about-intro-content">
          <span className="section-label">WHO WE ARE</span>
          <h2>Bringing patients and pharmacies closer.</h2>
          <p>
            MediLocate is a pharmacy drug availability finder designed to make
            it easier for patients to locate prescribed medicines.
          </p>
          <p>
            Rather than visiting multiple pharmacies to check for a medicine,
            users can search online, explore pharmacy listings and view
            available medicine information.
          </p>
        </div>

        <div className="about-highlight-card">
          <HeartHandshake size={35} />
          <h3>Our purpose</h3>
          <p>
            To make finding prescribed medicines more convenient through
            accessible pharmacy information.
          </p>
        </div>
      </section>

      <section className="about-how">
        <div className="section-heading">
          <span className="section-label">WHAT WE DO</span>
          <h2>How MediLocate helps</h2>
        </div>

        <div className="about-features">
          <div className="about-feature-card">
            <Search size={26} />
            <h3>Search medicines</h3>
            <p>Search for the prescribed medicine you need.</p>
          </div>

          <div className="about-feature-card">
            <MapPin size={26} />
            <h3>Locate pharmacies</h3>
            <p>Explore pharmacies and their location information.</p>
          </div>

          <div className="about-feature-card">
            <ClipboardList size={26} />
            <h3>Check availability</h3>
            <p>View listed stock information and medicine prices.</p>
          </div>
        </div>
      </section>
    </div>
  );
}

export default About;
