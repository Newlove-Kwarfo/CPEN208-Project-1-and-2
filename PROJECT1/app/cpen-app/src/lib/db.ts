import { Pool } from "pg";

// creates a pool of connestions to db to make querying faster
const pool = new Pool({
    connectionString: process.env.DATABASE_URL,
});

//creates a function to make querying easy and exports it to be used in all files in app
export const query = (text: string, params?: any[]) => pool.query(text, params);
export default pool;