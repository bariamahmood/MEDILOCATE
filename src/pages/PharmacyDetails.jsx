import { useNavigate, useParams, useSearchParams } from "react-router-dom";
import {
  ArrowLeft,
  MapPin,
  Phone,
  Clock,
  Pill,
  CheckCircle,
  AlertCircle,
  XCircle,
} from "lucide-react";
import "../styles/PharmacyDetails.css";

const samplePharmacies = [
  {
    id: 1,
    name: "Coastal Care Pharmacy",
    location: "Cape Coast, Central Region",
    phone: "Contact information unavailable",
    hours: "Operating hours unavailable",
    price: "GH₵ 15.00",
    status: "Available",
  },
  {
    id: 2,
    name: "HealthPlus Pharmacy",
    location: "Cape Coast, Central Region",
    phone: "Contact information unavailable",
    hours: "Operating hours unavailable",
    price: "GH₵ 13.50",
    status: "Low Stock",
  },
  {
    id: 3,
    name: "CityMed Pharmacy",
    location: "Cape Coast, Central Region",
    phone: "Contact information unavailable",
    hours: "Operating hours unavailable",
    price: "GH₵ 12.00",
    status: "Out of Stock",
  },
];

function PharmacyDetails() {
  const navigate = useNavigate();
  const { id } = useParams();
  const [searchParams] = useSearchParams();

  const medicine = searchParams.get("medicine") || "Paracetamol";

  const pharmacy = samplePharmacies.find((item) => item.id === Number(id));

  if (!pharmacy) {
    return (
      <div className="pharmacy-details-page">
        <div className="pharmacy-details-content">
          <h2>Pharmacy not found</h2>
          <button onClick={() => navigate("/")}>Return to Homepage</button>
        </div>
      </div>
    );
  }

  function getStatusIcon() {
    if (pharmacy.status === "Available") return <CheckCircle size={16} />;
    if (pharmacy.status === "Low Stock") return <AlertCircle size={16} />;
    return <XCircle size={16} />;
  }

  return (
    <div className="pharmacy-details-page">
      <div className="pharmacy-details-header">
        <button className="back-button" onClick={() => navigate(-1)}>
          <ArrowLeft size={17} />
          Back to results
        </button>

        <span className="section-label">PHARMACY INFORMATION</span>
        <h1>{pharmacy.name}</h1>
        <p>View pharmacy information and medicine availability.</p>
      </div>

      <div className="pharmacy-details-content">
        <section className="pharmacy-information-card">
          <div className="pharmacy-information-top">
            <div className="pharmacy-detail-icon">
              <Pill size={28} />
            </div>

            <div>
              <h2>{pharmacy.name}</h2>
              <span className="pharmacy-id">Pharmacy ID: {pharmacy.id}</span>
            </div>
          </div>

          <div className="pharmacy-information-list">
            <div>
              <MapPin size={19} />
              <p>{pharmacy.location}</p>
            </div>
            <div>
              <Phone size={19} />
              <p>{pharmacy.phone}</p>
            </div>
            <div>
              <Clock size={19} />
              <p>{pharmacy.hours}</p>
            </div>
          </div>
        </section>

        <section className="pharmacy-medicines-card">
          <div className="pharmacy-medicines-heading">
            <h2>Medicine Availability</h2>
            <p>Availability information for your searched medicine.</p>
          </div>

          <div className="medicine-detail-card">
            <div className="medicine-detail-icon">
              <Pill size={24} />
            </div>

            <div className="medicine-detail-info">
              <h3>{medicine}</h3>
              <span>Medicine search result</span>
            </div>

            <div className="medicine-detail-price">
              <span>Listed price</span>
              <strong>{pharmacy.price}</strong>
            </div>
          </div>

          <div
            className={`medicine-detail-status ${
              pharmacy.status === "Available"
                ? "available"
                : pharmacy.status === "Low Stock"
                  ? "low-stock"
                  : "out-of-stock"
            }`}
          >
            {getStatusIcon()}
            <span>{pharmacy.status}</span>
          </div>

          <p className="medicine-detail-note">
            Sample information for frontend testing only. Actual prices and
            stock availability must be confirmed by the pharmacy.
          </p>
        </section>
      </div>
    </div>
  );
}

export default PharmacyDetails;
