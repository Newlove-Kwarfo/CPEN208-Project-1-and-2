'use client';

import styles from './hod.module.css';
import { useState, useEffect } from 'react';
import { useSearchParams } from 'next/navigation';


interface StaffProfile {
  title_status: string;
  surname: string;
  other_names: string;
  email: string;
  phone_number: string;
}

interface DashboardData {
  profile: StaffProfile | null;
}

export default function HodDashboard() {
  const searchParams = useSearchParams();
  const staffId = searchParams.get('staffId');
  
  const [dashboardData, setDashboardData] = useState<DashboardData | null>(null);
  const [loading, setLoading] = useState(true);

  useEffect(() => {
    async function fetchDashboard() {
      if (!staffId) return;
      try {
        const response = await fetch(`/api/hod/dashboard?staffId=${staffId}`);
        const data = await response.json();
        setDashboardData(data);
      } catch (error) {
        console.error('Failed to fetch dashboard data:', error);
      } finally {
        setLoading(false);
      }
    }

    fetchDashboard();
  }, [staffId]);

  if (loading) return <p>Loading your dashboard...</p>;
  if (!dashboardData) return <p>No data found.</p>;

  return (
    <div className={styles.dashboardContainer}>
      <h1>
        Welcome, {dashboardData.profile?.title_status} {dashboardData.profile?.other_names} {dashboardData.profile?.surname}!
      </h1>

      {/* Staff profile info */}
      <div className={styles.profileCard}>
        <h2>Head of Department Profile</h2>
        <p><strong>Name:</strong> {dashboardData.profile?.title_status} {dashboardData.profile?.other_names} {dashboardData.profile?.surname}</p>
        <p><strong>Email:</strong> {dashboardData.profile?.email}</p>
        <p><strong>Phone:</strong> {dashboardData.profile?.phone_number}</p>
      </div>

      {/* Action/page navigation button section*/}
      <div className={styles.actionButtons}>
        <a href='./hod/assignments'>
          <button>
              <h3>COURSE ASSIGNMENT</h3>
              <p>(Assign lecturers and TAs to courses)</p>
          </button>
        </a>
        <a href='./hod/fees'>
            <button>
              <h3>FEES DASHBOARD</h3>
              <p>(View Students Fees Status)</p>
          </button>
        </a>
      </div>
    </div>
  );
}