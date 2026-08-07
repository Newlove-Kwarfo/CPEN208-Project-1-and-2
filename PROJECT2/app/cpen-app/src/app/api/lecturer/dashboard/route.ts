import { NextResponse } from 'next/server';
import db from '@/lib/db';

export async function GET(request: Request) {
  try {
    const { searchParams } = new URL(request.url);
    const staffId = searchParams.get('staffId');

    if (!staffId) {
      return NextResponse.json({ error: 'Staff ID required' }, { status: 400 });
    }

    // 1. Fetch Lecturer Profile
    const profileRes = await db.query(
      `SELECT title_status, surname, other_names, sex, email, phone_number, citizenship
       FROM lecturers WHERE staff_id = $1`,
      [staffId]
    );

    // 2. Fetch Assigned Courses + TAs in one query
    const coursesRes = await db.query(
      `SELECT 
        ca.course_code,
        c.course_name,
        ca.academic_year,
        ca.semester,
        ta.surname AS ta_surname,
        ta.other_names AS ta_other_names
       FROM course_assignments ca
       INNER JOIN courses c ON ca.course_code = c.course_code
       LEFT JOIN ta_assignments ta_a ON ca.assignment_id = ta_a.assignment_id
       LEFT JOIN teaching_assistants ta ON ta_a.ta_id = ta.ta_id
       WHERE ca.staff_id = $1`,
      [staffId]
    );

    return NextResponse.json({
      profile: profileRes.rows[0] || null,
      courses: coursesRes.rows,
    });

  } catch (error) {
    console.error('Lecturer Dashboard Fetch Error:', error);
    return NextResponse.json({ error: 'Server error' }, { status: 500 });
  }
}