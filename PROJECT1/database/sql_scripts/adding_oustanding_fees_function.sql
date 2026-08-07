--  Function that calculates the outstanding fees for each student in the db
database
CREATE OR REPLACE FUNCTION get_outstanding_fees_json()
RETURNS JSON
LANGUAGE plpgsql
AS $$
DECLARE
    result_json JSON;
BEGIN
    WITH student_fee_due AS (
        SELECT 
            student_id,
            surname,
            other_names,
            level,
            -- Required fee schedule per level (Facility + Dues)
            CASE level
                WHEN 100 THEN 1650.00
                WHEN 200 THEN 1950.00
                WHEN 300 THEN 2250.00
                WHEN 400 THEN 2650.00
                ELSE 2000.00
            END AS total_fee_required
        FROM students
    ),
    student_total_paid AS (
        SELECT 
            student_id,
            COALESCE(SUM(amount_paid), 0.00) AS total_paid
        FROM payments
        GROUP BY student_id
    )
    SELECT json_agg(
        json_build_object(
            'student_id', fd.student_id,
            'student_name', TRIM(CONCAT(fd.other_names, ' ', fd.surname)),
            'level', fd.level,
            'total_fee_required', fd.total_fee_required,
            'total_paid', COALESCE(tp.total_paid, 0.00),
            'outstanding_balance', fd.total_fee_required - COALESCE(tp.total_paid, 0.00)
        )
        ORDER BY fd.student_id
    )
    INTO result_json
    FROM student_fee_due fd
    LEFT JOIN student_total_paid tp ON fd.student_id = tp.student_id;

    RETURN COALESCE(result_json, '[]'::json);
END;
$$;

--To run this query, we execute:
-- SELECT get_outstanding_fees_json();