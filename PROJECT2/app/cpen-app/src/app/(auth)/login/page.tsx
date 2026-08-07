'use client';

import { useState } from 'react';
import { useRouter } from "next/navigation";
import styles from './login.module.css';

export default function LoginPage() {

  const router = useRouter();

  // 1. State for form fields
  const [email, setEmail] = useState('');
  const [password, setPassword] = useState('');

  // 2. Form submission handler
  const handleSubmit = async (e: React.FormEvent) => {
    e.preventDefault();

    // Call the login API
    const response = await fetch('/api/auth/login', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({ email, password }),
    });

    const data = await response.json();

    if (response.ok) {
        
      if (data.role == 'STUDENT'){
        alert("Login sucessful!");
        router.push(`/dashboard/student?studentId=${data.studentId}`);
      }
      if (data.role == 'LECTURER'){
        alert("Login sucessful!");
        router.push(`/dashboard/lecturer?staffId=${data.staffId}`);
      }
      if (data.role == 'TA'){
        alert("Login sucessful!");
        router.push(`/dashboard/ta?taId=${data.taId}`);
      }
      if (data.role == 'HOD'){
        alert("Login sucessful!");
        router.push(`/dashboard/hod?staffId=${data.staffId}`);
      }

    } else {
        alert("Login Failed!");
    }
  };

  return (
    <div className={styles.logAuthBackground}>
      <div className={styles.logAuthContainer}>
        <h2>Login</h2>
        
        <form onSubmit={handleSubmit}>
          <div>
            <label htmlFor="email" style={{ display: "block", marginBottom: "5px" }}>Email</label>
            <input
              type="email"
              id="email"
              value={email}
              onChange={(e) => setEmail(e.target.value)}
              required
              style={{ width: "100%", padding: "8px" }}
            />
          </div>

          <div>
            <label htmlFor="password" style={{ display: "block", marginBottom: "5px" }}>Password</label>
            <input
              type="password"
              id="password"
              value={password}
              onChange={(e) => setPassword(e.target.value)}
              required
              style={{ width: "100%", padding: "8px" }}
            />
          </div>

          <button type="submit" style={{ width: "100%", padding: "10px", marginTop: "10px" }}>Login</button>
        </form>
      </div>
    </div>
  );
}