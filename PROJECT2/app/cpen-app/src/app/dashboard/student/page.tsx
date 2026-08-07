'use client';

import styles from './student.module.css';

import { useState, useEffect } from 'react';
import { useSearchParams } from 'next/navigation';

interface StudentProfile {
  surname: string;
  other_names: string;
  email: string;
  level: string;
  phone_number: string;
  citizenship: string;
}

interface Course {
  course_code: string;
  course_name: string;
  credits: number;
  grade: string;
}

interface Payment {
  payment_reference: string;
  amount_paid: number;
  payment_type: string;
  payment_date: string;
}

interface DashboardData {
  profile: StudentProfile | null;
  courses: Course[];
  payments: Payment[];
}

export default function StudentDashboard() {
  const searchParams = useSearchParams();
  const studentId = searchParams.get('studentId') || '21577538';
  
  const [dashboardData, setDashboardData] = useState<DashboardData | null>(null);
  const [loading, setLoading] = useState(true);

    useEffect(() => {
    async function fetchDashboard() {
        try {
        //Fetch from the API
        const response = await fetch(`/api/student/dashboard?studentId=${studentId}`);
        const data = await response.json();

        setDashboardData(data);

        } catch (error) {
        console.error('Failed to fetch dashboard data:', error);
        } finally {
        //Turn off the loading state
        setLoading(false);
        }
    }

    fetchDashboard();
    }, []);

  if (loading) return <p>Loading your dashboard...</p>;
  if (!dashboardData) return <p>No data found.</p>;

  return (
    <div className={styles.dashboardContainer}>
        <h1>
            Welcome, {dashboardData.profile?.other_names} {dashboardData.profile?.surname}! 👋
        </h1>


      {/*Student bio info displayed here*/}
        <div className={styles.profileCard}>
            <h2>Student Profile</h2>
            <p><strong>Name:</strong> {dashboardData.profile?.other_names} {dashboardData.profile?.surname}</p>
            <p><strong>Email:</strong> {dashboardData.profile?.email}</p>
            <p><strong>Level:</strong> {dashboardData.profile?.level}</p>
            <p><strong>Phone:</strong> {dashboardData.profile?.phone_number}</p>
            <p><strong>Citizenship:</strong> {dashboardData.profile?.citizenship}</p>
        </div>


      {/*Student courses enrolled info displayed here*/}
        <div className={styles.enrolledCourses}>
            <h2>Enrolled Courses</h2>
            <table className={styles.coursesTable}>
                <thead className={styles.coursesheaderRow}>
                    <tr>
                        <th>Course Code</th>
                        <th>Course Title</th>
                        <th>Credits</th>
                        <th>Grade</th>
                    </tr>
                </thead>
                <tbody>
                    {dashboardData.courses.map((course) => (
                            <tr key={course.course_code}>
                            <td>{course.course_code}</td>
                            <td>{course.course_name}</td>
                            <td>{course.credits}</td>
                            <td>{course.grade}</td>
                            </tr>
                        ))}
                </tbody>
        </table>
        </div>
        
        {/*Student payment history displayed here*/}
        <div className={styles.paymentHistory}>
            <h2>Payment History</h2>
            <table className={styles.paymentTable}>
                <thead className={styles.paymentheaderRow}>
                    <tr>
                        <th>Payment Reference</th>
                        <th>Amount Paid (GHS)</th>
                        <th>Payment Type</th>
                        <th>Payment Date</th>
                    </tr>
                </thead>
                <tbody>
                    {dashboardData.payments.map((payment) => (
                            <tr key={payment.payment_reference}>
                            <td>{payment.payment_reference}</td>
                            <td>{payment.amount_paid}</td>
                            <td>{payment.payment_type}</td>
                            <td>{payment.payment_date}</td>
                            </tr>
                        ))}
                </tbody>
        </table>
        </div>
    </div>
  );
}