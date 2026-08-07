import { NextResponse } from 'next/server';
import { query } from '@/lib/db';

export async function GET() {
  try {
    // 1. Run the database function to get the fees function
    const result = await query('SELECT get_outstanding_fees_json() AS fees');
    
    // 2. Extract the JSON payload returned by PostgreSQL
    const feesData = result.rows[0].fees;

    // 3. Return the JSON array as an HTTP response
    return NextResponse.json(feesData);
  } catch (error) {
    console.error('Database query error:', error);
    return NextResponse.json(
      { error: 'Failed to fetch outstanding fees' },
      { status: 500 }
    );
  }
}