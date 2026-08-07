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

    return NextResponse.json({
      profile: profileRes.rows[0] || null,
    });

  } catch (error) {
    console.error('Lecturer Dashboard Fetch Error:', error);
    return NextResponse.json({ error: 'Server error' }, { status: 500 });
  }
}