--  دلوقتي ندخل على التحليلات المتقدمة باستخدام window functions

-- أكتر مستشفيات عندها مؤشرات "أسوأ من المعدل القومي
SELECT hospital_name, COUNT(*) AS worse_metrics
FROM hospital_data
WHERE compared_to_national = 'Worse than the National Rate'
GROUP BY hospital_name
ORDER BY worse_metrics DESC
LIMIT 10;

--  ترتيب المستشفيات حسب متوسط الأداء العام
SELECT hospital_name, state,
       ROUND(AVG(score), 2) AS avg_score,
       RANK() OVER (ORDER BY AVG(score) DESC) AS performance_rank
FROM hospital_data
GROUP BY hospital_name, state
ORDER BY performance_rank;

--  نجيب المستشفيات اللي بتحسن أو بتسوء بمرور الوقت (لكل مؤشر)
WITH trend AS (
  SELECT hospital_name, measure_name, measure_start_date, score,
         LAG(score) OVER (PARTITION BY hospital_name, measure_name ORDER BY measure_start_date) AS prev_score
  FROM hospital_data
)
SELECT hospital_name, measure_name, (score - prev_score) AS score_change
FROM trend
WHERE prev_score IS NOT NULL
ORDER BY score_change DESC
LIMIT 10;
