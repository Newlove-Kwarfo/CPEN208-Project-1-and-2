import { NextResponse } from "next/server";
import db from '@/lib/db';

export async function POST (request: Request) {
  try {
      const { email, password, role, profileId } = await request.json(); //receives info from front end and splits into these varriables

      //setting values fro the id varables
      let studentId = null;
      let staffId = null;
      let taId= null;

      if (role == 'STUDENT') studentId = profileId;
      if (role == 'LECTURER' || role == 'HOD') staffId = profileId;
      if (role == 'TA') taId = profileId;


      //sending varaible content to db
      const newUser = await db.query(
        `INSERT INTO users (email, password_hash, role, student_id, staff_id, ta_id)
        VALUES ($1, $2, $3, $4, $5, $6)
        RETURNING *`,
        [email, password, role, studentId, staffId, taId]
      );

      //returning successs status to fornt ent
      return NextResponse.json({
        message: 'User created successfuly',
        user: newUser.rows[0],
      });
  } catch (error) {
    console.error("REGISTER API ERROR:", error)
    return NextResponse.json({error: 'Failed to create user'}, {status: 500});
  }
}