import { NextResponse } from 'next/server';
import db from '@/lib/db'; // adjust path to your db connection pool

export async function GET(request: Request) {
  try {
    // 1. Get student_id from the request URL parameters
    const { searchParams } = new URL(request.url);
    const studentId = searchParams.get('studentId');

    if (!studentId) {
      return NextResponse.json({ error: 'Student ID required' }, { status: 400 });
    }

    //Fetch Student Profile
    const profileRes = await db.query(
    `SELECT surname, other_names, sex, date_of_birth, level, email, phone_number, citizenship 
    FROM students WHERE student_id = $1`,
    [studentId]
    );

    //Fetch Enrolled Courses
    const coursesRes = await db.query(
    `SELECT enrollments.course_code, courses.course_name, courses.credits, enrollments.grade
    FROM enrollments
    INNER JOIN courses ON enrollments.course_code = courses.course_code
    WHERE enrollments.student_id = $1`,
    [studentId]
    );

    //Fetch Payment Records
    const paymentsRes = await db.query(
    `SELECT payment_reference, amount_paid, payment_type, payment_date
    FROM payments
    WHERE student_id = $1`,
    [studentId]
    );

    return NextResponse.json({
      profile: profileRes.rows[0] || null,
      courses: coursesRes.rows,
      payments: paymentsRes.rows,
    });

  } catch (error) {
    console.error('Dashboard Fetch Error:', error);
    return NextResponse.json({ error: 'Server error' }, { status: 500 });
  }
}