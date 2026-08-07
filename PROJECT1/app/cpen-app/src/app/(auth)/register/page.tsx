"use client";

import styles from './register.module.css';

import { useState } from "react";
import { useRouter } from "next/navigation";

export default function RegisterPage() {
  const router = useRouter();

  const [formData, setFormData] = useState({
    email: "",
    password: "",
    role: "STUDENT",
    profileId: "",
  });

  const [error, setError] = useState(""); //state vairable for when ther is an error
  const [loading, setLoading] = useState(false); //stat vairable to sho when page is loading

  //This function handles redirection to login page
  const handleLoginRedirect = (e:React.MouseEvent<HTMLButtonElement>) => {
    e.preventDefault();
    router.push("/login");
  }
  //Thid function handles submision
  const handleSubmit = async (e: React.FormEvent) => {
    e.preventDefault(); //stops browser defual refresh
    setError(""); // clear old errors
    setLoading(true); // start loading indicator

    try {
      //send form data to api route
      const res = await fetch("/api/auth/register", {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify(formData),
      });

      //waits fro the json respons form nextresponse about status or failure
      const data = await res.json();

      if (res.ok) {
        alert("User registered sucessfuly!");
        router.push("/login"); //redirect to login page
      } else {
        setError(data.error || "Registration Failed");
      }
    } catch (err) {
      setError("An error occured. Please Try again.");
    } finally {
      setLoading(false); //stop loading no mattaer what happens
    }
  };

  return (
    <div className={styles.regAuthBackground}>
        <div className={styles.regAuthContainer}>
        <h2>Create An Account</h2>

        <form onSubmit={handleSubmit}>
            {/* div for email entry*/}
            <div>
            <label style={{ display: "block", marginBottom: "5px" }}>
                Email:
            </label>
            <input
                type="email"
                required
                value={formData.email}
                onChange={(e) =>
                setFormData({ ...formData, email: e.target.value })
                }
                style={{ width: "100%", padding: "8px" }}
            />
            </div>

            {/*div for password entry (this is a comment btw)*/}
            <div style={{ marginBottom: "15px" }}>
            <label style={{ display: "block", marginBottom: "5px" }}>
                Password:
            </label>
            <input
                type="password"
                required
                value={formData.password}
                onChange={(e) =>
                setFormData({ ...formData, password: e.target.value })
                }
                style={{ width: "100%", padding: "8px" }}
            />
            </div>

            {/*div for role selection*/}
            <div style={{ marginBottom: "15px" }}>
            <label style={{ display: "block", marginBottom: "5px" }}>Role:</label>
            <select
                value={formData.role}
                onChange={(e) => setFormData({ ...formData, role: e.target.value })}
                style={{ width: "100%", padding: "8px" }}
            >
                <option value="STUDENT">Student</option>
                <option value="LECTURER">Lecturer</option>
                <option value="TA">Teaching Assistant</option>
                <option value="HOD">Head of Department</option>
            </select>
            </div>

            {/*div for inputting staff or student ID*/}
            <div style={{ marginBottom: "15px" }}>
            <label style={{ display: "block", marginBottom: "5px" }}>ID:</label>
            <input
                type="text"
                required
                value={formData.profileId}
                onChange={(e) =>
                setFormData({ ...formData, profileId: e.target.value })
                }
                style={{ width: "100%", padding: "8px" }}
            />
            </div>

            <div className={styles.actionButtons}>
              {/*Submit button*/}
              <button
              type="submit"
              disabled={loading}
              style={{ width: "100%", padding: "10px", marginTop: "10px" }}
              >
              {loading ? "Registering..." : "Register"}
              </button>


              <button
              type="button"
              onClick={handleLoginRedirect}
              style={{ width: "100%", padding: "10px", marginTop: "10px" }}
              >
              Login
              </button>
            </div>
            <p >Already have an account? Go to login</p>

        </form>
        </div>
    </div>
  );
}
