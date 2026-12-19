import { useState } from "react";
import { useSearchParams, useNavigate } from "react-router-dom";
import {
  Search,
  MapPin,
  ArrowLeft,
  Pill,
  ArrowRight,
  CheckCircle,
  AlertCircle,
  XCircle,
} from "lucide-react";
import "../styles/SearchResults.css";

// Sample data for frontend development only
const samplePharmacies = [
  {
    id: 1,
    name: "Coastal Care Pharmacy",
    location: "Cape Coast, Central Region",
    price: "GH₵ 15.00",
    status: "Available",
  },
  {
    id: 2,
    name: "HealthPlus Pharmacy",
    location: "Cape Coast, Central Region",
    price: "GH₵ 13.50",
    status: "Low Stock",
  },
  {
    id: 3,
    name: "CityMed Pharmacy",
    location: "Cape Coast, Central Region",
    price: "GH₵ 12.00",
    status: "Out of Stock",
  },
];

function SearchResults() {
  const [searchParams] = useSearchParams();
  const navigate = useNavigate();

  const initialMedicine = searchParams.get("medicine") || "";
  const [medicine, setMedicine] = useState(initialMedicine);

  function handleSearch(e) {
    e.preventDefault();

    if (medicine.trim()) {
      navigate(`/search?medicine=${encodeURIComponent(medicine.trim())}`);
    }
  }

  function getStatusIcon(status) {
    if (status === "Available") return <CheckCircle size={15} />;
    if (status === "Low Stock") return <AlertCircle size={15} />;
    return <XCircle size={15} />;
  }

  return (
    <div className="search-results-page">
      <div className="results-header">
        <button className="back-button" onClick={() => navigate("/")}>
          <ArrowLeft size={17} />
          Back to Home
        </button>

        <h1>Find your medicine</h1>
        <p>Search for medicines and explore nearby pharmacies.</p>

        <form className="results-search-form" onSubmit={handleSearch}>
          <Search size={20} />
          <input
            type="text"
            placeholder="Enter medicine name..."
            value={medicine}
            onChange={(e) => setMedicine(e.target.value)}
          />
          <button type="submit">Search</button>
        </form>
      </div>

      <div className="results-content">
        <div className="results-title">
          <div>
            <h2>Pharmacy Results</h2>
            <p>
              Showing sample listings for:{" "}
              <strong>{initialMedicine || "No medicine entered"}</strong>
            </p>
          </div>
        </div>

        {!initialMedicine ? (
          <div className="empty-results">
            <Pill size={30} />
            <h3>Search for a medicine</h3>
            <p>Enter a medicine name above to view pharmacy listings.</p>
          </div>
        ) : (
          <>
            <p className="sample-data-notice">
              These are sample listings for interface testing, not live stock
              information.
            </p>

            <div className="pharmacy-results-list">
              {samplePharmacies.map((pharmacy) => (
                <div className="result-pharmacy-card" key={pharmacy.id}>
                  <div className="result-pharmacy-main">
                    <div className="result-pharmacy-icon">
                      <Pill size={23} />
                    </div>

                    <div className="result-pharmacy-info">
                      <h3>{pharmacy.name}</h3>
                      <p>
                        <MapPin size={14} />
                        {pharmacy.location}
                      </p>
                    </div>
                  </div>

                  <div className="result-pharmacy-details">
                    <div className="result-price">
                      <span>Listed price</span>
                      <strong>{pharmacy.price}</strong>
                    </div>

                    <span
                      className={`availability-badge ${
                        pharmacy.status === "Available"
                          ? "available"
                          : pharmacy.status === "Low Stock"
                            ? "low-stock"
                            : "out-of-stock"
                      }`}
                    >
                      {getStatusIcon(pharmacy.status)}
                      {pharmacy.status}
                    </span>

                    <button
                      className="view-pharmacy-button"
                      onClick={() =>
                        navigate(
                          `/pharmacy/${pharmacy.id}?medicine=${encodeURIComponent(initialMedicine)}`,
                        )
                      }
                    >
                      View Details
                      <ArrowRight size={15} />
                    </button>
                  </div>
                </div>
              ))}
            </div>
          </>
        )}
      </div>
    </div>
  );
}

export default SearchResults;
