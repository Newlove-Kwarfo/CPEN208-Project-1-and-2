'use client';

import styles from './lecturer.module.css';
import { useState, useEffect } from 'react';
import { useSearchParams } from 'next/navigation';

interface StaffProfile {
  title_status: string;
  surname: string;
  other_names: string;
  email: string;
  phone_number: string;
}

interface Course {
  course_code: string;
  course_name: string;
  academic_year: string;
  semester: string;
  ta_surname: string | null;
  ta_other_names: string | null;
}

interface DashboardData {
  profile: StaffProfile | null;
  courses: Course[];
}

export default function StaffDashboard() {
  const searchParams = useSearchParams();
  const staffId = searchParams.get('staffId');
  
  const [dashboardData, setDashboardData] = useState<DashboardData | null>(null);
  const [loading, setLoading] = useState(true);

  useEffect(() => {
    async function fetchDashboard() {
      if (!staffId) return;
      try {
        const response = await fetch(`/api/lecturer/dashboard?staffId=${staffId}`);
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
        <h2>Lecturer Profile</h2>
        <p><strong>Name:</strong> {dashboardData.profile?.title_status} {dashboardData.profile?.other_names} {dashboardData.profile?.surname}</p>
        <p><strong>Email:</strong> {dashboardData.profile?.email}</p>
        <p><strong>Phone:</strong> {dashboardData.profile?.phone_number}</p>
      </div>

      {/* Assigned courses info */}
      <div className={styles.assignedCourses}>
        <h2>Assigned Courses</h2>
        <table className={styles.coursesTable}>
          <thead className={styles.coursesheaderRow}>
            <tr>
              <th>Course Code</th>
              <th>Course Title</th>
              <th>Academic Year</th>
              <th>Semester</th>
              <th>Assigned TA</th>
            </tr>
          </thead>
          <tbody>
            {dashboardData.courses.map((course) => (
              <tr key={course.course_code}>
                <td>{course.course_code}</td>
                <td>{course.course_name}</td>
                <td>{course.academic_year}</td>
                <td>{course.semester}</td>
                <td>
                  {course.ta_surname 
                    ? `${course.ta_other_names} ${course.ta_surname}` 
                    : 'No TA assigned'}
                </td>
              </tr>
            ))}
          </tbody>
        </table>
      </div>
    </div>
  );
}