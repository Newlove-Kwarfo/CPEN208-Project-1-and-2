import { NextResponse } from 'next/server';
import db from '@/lib/db'; // Uses your existing database helper

export async function POST(request: Request) {
  try {
    const { email, password } = await request.json();

    // 1. Find the user by email in the database
    const userResult = await db.query(
      'SELECT user_id, student_id, staff_id, ta_id, email, password_hash, role FROM users WHERE email = $1',
      [email]
    );

    if (userResult.rows.length == 0) {
      return NextResponse.json({ error: 'Invalid credentials' }, { status: 401 });
    }

    const user = userResult.rows[0];

    // 2. Check if password matches (Simplest direct check for now)
    if (user.password_hash !== password) {
      return NextResponse.json({ error: 'Invalid credentials' }, { status: 401 });
    }

    // 3. Send back success and user role
    return NextResponse.json({
      message: 'Login successful',
      userId: user.user_id,
      role: user.role,
      studentId: user.student_id,
      staffId: user.staff_id,
      taId: user.ta_id
    });

  } catch (error) {
    return NextResponse.json({ error: 'Server error' }, { status: 500 });
  }
}