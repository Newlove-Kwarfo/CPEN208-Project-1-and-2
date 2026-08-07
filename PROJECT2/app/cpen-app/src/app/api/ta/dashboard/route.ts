import { NextResponse } from 'next/server';
import db from '@/lib/db';

export async function GET(request: Request) {
  try {
    const { searchParams } = new URL(request.url);
    const taId = searchParams.get('taId');

    if (!taId) {
      return NextResponse.json({ error: 'TA ID required' }, { status: 400 });
    }

    // 1. Fetch Lecturer Profile
    const profileRes = await db.query(
      `SELECT surname, other_names, sex, email, phone_number, citizenship
       FROM teaching_assistants WHERE ta_id = $1`,
      [taId]
    );

    // 2. Fetch Assigned Courses + TAs in one query
    const coursesRes = await db.query(
      `SELECT 
        ca.course_code,
        c.course_name,
        ca.academic_year,
        ca.semester,
        l.title_status AS lect_title,
        l.surname AS lect_surname,
        l.other_names AS lect_other_names
       FROM course_assignments ca
       INNER JOIN courses c ON ca.course_code = c.course_code
       LEFT JOIN ta_assignments ta_a ON ca.assignment_id = ta_a.assignment_id
       LEFT JOIN lecturers l ON l.staff_id = ca.staff_id
       WHERE ta_a.ta_id = $1`,
      [taId]
    );

    return NextResponse.json({
      profile: profileRes.rows[0] || null,
      courses: coursesRes.rows,
    });

  } catch (error) {
    console.error('TA Dashboard Fetch Error:', error);
    return NextResponse.json({ error: 'Server error' }, { status: 500 });
  }
}