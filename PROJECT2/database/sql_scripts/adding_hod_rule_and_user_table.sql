-- 1. Adding an is_hod column to lecturers (defaulting to false)
ALTER TABLE lecturers 
ADD COLUMN is_hod BOOLEAN NOT NULL DEFAULT FALSE;

-- 2. Creating a rule that ensures ONLY ONE lecturer can have is_hod = TRUE
CREATE UNIQUE INDEX single_hod_idx 
ON lecturers (is_hod) 
WHERE is_hod = TRUE;

-- Updating lecturer's table to determin hod
update lecturers
set is_hod = TRUE
where staff_id = 'UG830142'

-- 3. Creating the role enum for our authentication users
CREATE TYPE user_role_enum AS ENUM ('STUDENT', 'LECTURER', 'TA', 'HOD');

-- 4. Creating the central users table for login credentials and role mapping
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    email VARCHAR(255) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    role user_role_enum NOT NULL,
    
    student_id VARCHAR(20) REFERENCES students(student_id) ON DELETE CASCADE,
    staff_id VARCHAR(20) REFERENCES lecturers(staff_id) ON DELETE CASCADE,
    ta_id INT REFERENCES teaching_assistants(ta_id) ON DELETE CASCADE,
    
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);