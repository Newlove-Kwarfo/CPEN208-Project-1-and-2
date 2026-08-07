-- Enums for constrained fields
CREATE TYPE gender_enum AS ENUM ('M', 'F');
CREATE TYPE payment_type_enum AS ENUM ('Facility', 'Departmental Dues', 'Other');

-- 1. LECTURERS TABLE
CREATE TABLE lecturers (
    staff_id VARCHAR(20) PRIMARY KEY,
    title_status VARCHAR(50) NOT NULL, -- e.g., 'Dr.', 'Prof.', 'Senior Lecturer'
    surname VARCHAR(100) NOT NULL,
    other_names VARCHAR(100),
    sex gender_enum NOT NULL,
    date_of_birth DATE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(20) NOT NULL,
    citizenship VARCHAR(100) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- 2. TEACHING ASSISTANTS TABLE
CREATE TABLE teaching_assistants (
    ta_id SERIAL PRIMARY KEY,
    nss_id VARCHAR(50) UNIQUE NOT NULL,
    surname VARCHAR(100) NOT NULL,
    other_names VARCHAR(100),
    sex gender_enum NOT NULL,
    date_of_birth DATE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(20) NOT NULL,
    citizenship VARCHAR(100) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- 3. STUDENTS TABLE (Requirement 1: Studnet Personal Information)
CREATE TABLE students (
    student_id VARCHAR(20) PRIMARY KEY,
    surname VARCHAR(100) NOT NULL,
    other_names VARCHAR(100),
    sex gender_enum NOT NULL,
    date_of_birth DATE NOT NULL,
    level INT NOT NULL CHECK (level IN (100, 200, 300, 400, 500, 600)),
    email VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(20) NOT NULL,
    citizenship VARCHAR(100) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- 4. COURSES TABLE
CREATE TABLE courses (
    course_code VARCHAR(15) PRIMARY KEY, -- e.g., 'CPEN302'
    course_name VARCHAR(150) NOT NULL,
    credits INT NOT NULL CHECK (credits > 0),
    level INT NOT NULL CHECK (level IN (100, 200, 300, 400, 500, 600)),
    is_graduation_requirement BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- 5. PAYMENTS TABLE (Requirement 2: Student Payments)
CREATE TABLE payments (
    payment_id SERIAL PRIMARY KEY,
    student_id VARCHAR(20) NOT NULL,
    payment_reference VARCHAR(100) UNIQUE NOT NULL,
    amount_paid NUMERIC(10, 2) NOT NULL CHECK (amount_paid > 0),
    payment_type payment_type_enum NOT NULL,
    payment_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_student_payment FOREIGN KEY (student_id) 
        REFERENCES students(student_id) 
        ON DELETE CASCADE 
        ON UPDATE CASCADE
);

-- 6. ENROLLMENTS TABLE (Requirement 3: Course Enrollment)
CREATE TABLE enrollments (
    enrollment_id SERIAL PRIMARY KEY,
    student_id VARCHAR(20) NOT NULL,
    course_code VARCHAR(15) NOT NULL,
    academic_year VARCHAR(9) NOT NULL, -- e.g., '2025/2026'
    semester INT NOT NULL CHECK (semester IN (1, 2)),
    grade VARCHAR(2) CHECK (grade IN ('A', 'B+', 'B', 'C+', 'C', 'D+', 'D', 'E', 'F')),
    enrolled_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_enrollment_student FOREIGN KEY (student_id) 
        REFERENCES students(student_id) ON DELETE CASCADE,
    CONSTRAINT fk_enrollment_course FOREIGN KEY (course_code) 
        REFERENCES courses(course_code) ON DELETE RESTRICT,
    CONSTRAINT unique_student_course_term UNIQUE (student_id, course_code, academic_year, semester)
);

-- 7. COURSE ASSIGNMENTS TABLE (Requirement 4: Lecturers to Course Assignment)
CREATE TABLE course_assignments (
    assignment_id SERIAL PRIMARY KEY,
    course_code VARCHAR(15) NOT NULL,
    staff_id VARCHAR(20) NOT NULL,
    academic_year VARCHAR(9) NOT NULL,
    semester INT NOT NULL CHECK (semester IN (1, 2)),
    CONSTRAINT fk_assignment_course FOREIGN KEY (course_code) 
        REFERENCES courses(course_code) ON DELETE CASCADE,
    CONSTRAINT fk_assignment_lecturer FOREIGN KEY (staff_id) 
        REFERENCES lecturers(staff_id) ON DELETE CASCADE,
    CONSTRAINT unique_course_lecturer_term UNIQUE (course_code, staff_id, academic_year, semester)
);

-- 8. TA ASSIGNMENTS TABLE (Requirement 5: TA assigned to Lecturer & Course)
CREATE TABLE ta_assignments (
    ta_assignment_id SERIAL PRIMARY KEY,
    assignment_id INT NOT NULL, -- FK to course_assignments (links Lecturer + Course + Term)
    ta_id INT NOT NULL,
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_ta_assignment_course_lecturer FOREIGN KEY (assignment_id) 
        REFERENCES course_assignments(assignment_id) ON DELETE CASCADE,
    CONSTRAINT fk_ta_assignment_ta FOREIGN KEY (ta_id) 
        REFERENCES teaching_assistants(ta_id) ON DELETE CASCADE,
    CONSTRAINT unique_ta_per_course_lecturer UNIQUE (assignment_id, ta_id)
);