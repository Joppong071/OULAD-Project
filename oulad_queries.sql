

-- ---- QUERY 1: Final results per module ----
SELECT code_module,
       final_result,
       COUNT(*) AS num_students
FROM studentInfo
GROUP BY code_module, final_result
ORDER BY code_module, final_result;


-- ---- QUERY 2: Does VLE activity relate to final result? ----
SELECT si.final_result,
       COUNT(DISTINCT si.id_student)      AS num_students,
       ROUND(AVG(clicks.total_clicks), 1) AS avg_total_clicks
FROM studentInfo si
JOIN (
    SELECT id_student, code_module, code_presentation,
           SUM(sum_click) AS total_clicks
    FROM studentVle
    GROUP BY id_student, code_module, code_presentation
) AS clicks
  ON  si.id_student        = clicks.id_student
  AND si.code_module       = clicks.code_module
  AND si.code_presentation = clicks.code_presentation
GROUP BY si.final_result
ORDER BY avg_total_clicks DESC;


-- ---- QUERY 3: Hardest assessments (lowest average score) ----
SELECT a.id_assessment,
       a.code_module,
       a.assessment_type,
       COUNT(sa.score)         AS num_scores,
       ROUND(AVG(sa.score), 1) AS avg_score
FROM assessments a
JOIN studentAssessment sa ON a.id_assessment = sa.id_assessment
WHERE sa.score IS NOT NULL
GROUP BY a.id_assessment, a.code_module, a.assessment_type
HAVING COUNT(sa.score) >= 50
ORDER BY avg_score ASC
LIMIT 10;


-- ---- QUERY 4: Outcomes by demographic (disability + gender) ----
SELECT disability,
       gender,
       final_result,
       COUNT(*) AS num_students,
       ROUND(100.0 * COUNT(*) /
             SUM(COUNT(*)) OVER (PARTITION BY disability, gender), 1) AS pct_within_group
FROM studentInfo
GROUP BY disability, gender, final_result
ORDER BY disability, gender, final_result;


-- ---- Quick check: list all tables in the database ----
SELECT name FROM sqlite_master WHERE type='table' ORDER BY name;


-- ---- Quick check: confirm row counts ----
SELECT 'studentVle' AS table_name, COUNT(*) AS rows FROM studentVle
UNION ALL SELECT 'studentAssessment', COUNT(*) FROM studentAssessment
UNION ALL SELECT 'studentInfo', COUNT(*) FROM studentInfo
UNION ALL SELECT 'assessments', COUNT(*) FROM assessments
UNION ALL SELECT 'courses', COUNT(*) FROM courses;
