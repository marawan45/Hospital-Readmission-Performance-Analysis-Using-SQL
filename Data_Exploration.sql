--  هنا بنبدأ مرحلة الاستكشاف علشان نفهم البيانات أكتر

--  عدد المستشفيات في كل ولاية
SELECT state, COUNT(DISTINCT hospital_name) AS total_hospitals
FROM hospital_data
GROUP BY state
ORDER BY total_hospitals DESC;

--  متوسط الأداء العام في كل ولاية
SELECT state, ROUND(AVG(score), 2) AS avg_state_score
FROM hospital_data
GROUP BY state
ORDER BY avg_state_score DESC;

--  توزيع المستشفيات بالنسبة للأداء القومي (أحسن / أسوأ / زي القومي)
SELECT compared_to_national, COUNT(*) AS count
FROM hospital_data
GROUP BY compared_to_national;

--  أعلى 10 مستشفيات من حيث المتوسط العام
SELECT hospital_name, state, ROUND(AVG(score), 2) AS avg_score
FROM hospital_data
GROUP BY hospital_name, state
ORDER BY avg_score DESC
LIMIT 10;

-- أقل 10 مستشفيات أداء
SELECT hospital_name, state, ROUND(AVG(score), 2) AS avg_score
FROM hospital_data
GROUP BY hospital_name, state
ORDER BY avg_score ASC
LIMIT 10;
