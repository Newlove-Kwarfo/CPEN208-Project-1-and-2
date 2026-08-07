"use client";

import styles from "./ta.module.css";
import { useState, useEffect } from "react";
import { useSearchParams } from "next/navigation";

interface TaProfile {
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
  lect_title: string | null;
  lect_surname: string | null;
  lect_other_names: string | null;
}

interface DashboardData {
  profile: TaProfile | null;
  courses: Course[];
}

export default function TADashboard() {
  const searchParams = useSearchParams();
  const taId = searchParams.get("taId");

  const [dashboardData, setDashboardData] = useState<DashboardData | null>(
    null,
  );
  const [loading, setLoading] = useState(true);

  useEffect(() => {
    async function fetchDashboard() {
      if (!taId) return;
      try {
        const response = await fetch(`/api/ta/dashboard?taId=${taId}`);
        const data = await response.json();
        setDashboardData(data);
      } catch (error) {
        console.error("Failed to fetch dashboard data:", error);
      } finally {
        setLoading(false);
      }
    }

    fetchDashboard();
  }, [taId]);

  if (loading) return <p>Loading your dashboard...</p>;
  if (!dashboardData) return <p>No data found.</p>;

  return (
    <div className={styles.dashboardContainer}>
      <h1>
        Welcome, {dashboardData.profile?.other_names} {dashboardData.profile?.surname}!
      </h1>

      {/* TA profile info */}
      <div className={styles.profileCard}>
        <h2>Lecturer Profile</h2>
        <p>
          <strong>Name:</strong> {dashboardData.profile?.other_names} {dashboardData.profile?.surname}
        </p>
        <p>
          <strong>Email:</strong> {dashboardData.profile?.email}
        </p>
        <p>
          <strong>Phone:</strong> {dashboardData.profile?.phone_number}
        </p>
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
              <th>Assigned Lecturer</th>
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
                  {course.lect_surname
                    ? `${course.lect_title} ${course.lect_other_names} ${course.lect_surname}`
                    : "No Lecturer assigned"}
                </td>
              </tr>
            ))}
          </tbody>
        </table>
      </div>
    </div>
  );
}
