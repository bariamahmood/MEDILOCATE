import { useState } from "react";
import { Mail, MapPin, Phone, Send } from "lucide-react";
import "../styles/Contact.css";

function Contact() {
  const [formData, setFormData] = useState({
    name: "",
    email: "",
    subject: "",
    message: "",
  });

  function handleChange(e) {
    setFormData({
      ...formData,
      [e.target.name]: e.target.value,
    });
  }

  function handleSubmit(e) {
    e.preventDefault();
    alert(
      "Thank you for contacting MediLocate! Your message has been received in this demo.",
    );
    setFormData({
      name: "",
      email: "",
      subject: "",
      message: "",
    });
  }

  return (
    <div className="contact-page">
      <section className="contact-hero">
        <span className="section-label">CONTACT US</span>
        <h1>We're here to help.</h1>
        <p>
          Have a question, suggestion or feedback? Get in touch with the
          MediLocate team.
        </p>
      </section>

      <section className="contact-content">
        <div className="contact-information">
          <span className="section-label">GET IN TOUCH</span>
          <h2>We'd love to hear from you.</h2>
          <p className="contact-description">
            Reach out to us with questions or feedback about the MediLocate
            platform.
          </p>

          <div className="contact-detail">
            <div className="contact-detail-icon">
              <Mail size={20} />
            </div>
            <div>
              <h3>Email</h3>
              <p>Contact email to be provided</p>
            </div>
          </div>

          <div className="contact-detail">
            <div className="contact-detail-icon">
              <Phone size={20} />
            </div>
            <div>
              <h3>Phone</h3>
              <p>Contact number to be provided</p>
            </div>
          </div>

          <div className="contact-detail">
            <div className="contact-detail-icon">
              <MapPin size={20} />
            </div>
            <div>
              <h3>Location</h3>
              <p>Cape Coast, Central Region, Ghana</p>
            </div>
          </div>
        </div>

        <form className="contact-form" onSubmit={handleSubmit}>
          <h2>Send us a message</h2>
          <p>Fill in the form below and share your message with us.</p>

          <label htmlFor="name">Full Name</label>
          <input
            id="name"
            name="name"
            type="text"
            placeholder="Enter your name"
            value={formData.name}
            onChange={handleChange}
            required
          />

          <label htmlFor="email">Email Address</label>
          <input
            id="email"
            name="email"
            type="email"
            placeholder="Enter your email"
            value={formData.email}
            onChange={handleChange}
            required
          />

          <label htmlFor="subject">Subject</label>
          <input
            id="subject"
            name="subject"
            type="text"
            placeholder="Enter message subject"
            value={formData.subject}
            onChange={handleChange}
            required
          />

          <label htmlFor="message">Message</label>
          <textarea
            id="message"
            name="message"
            rows="5"
            placeholder="Write your message..."
            value={formData.message}
            onChange={handleChange}
            required
          />

          <button type="submit">
            Send Message <Send size={16} />
          </button>
        </form>
      </section>
    </div>
  );
}

export default Contact;
