--  أول خطوة نبدأ ننضف البيانات ونظبطها علشان تكون جاهزة للتحليل

-- نخلي شكل النصوص موحّد (مثلاً اسم المستشفى بالأحرف الكبيرة الأولى)
UPDATE hospital_data
SET hospital_name = INITCAP(TRIM(hospital_name)),
    city = INITCAP(TRIM(city)),
    state = UPPER(TRIM(state));

-- نحذف الصفوف اللي فيها درجات ناقصة أو القيم صفر (ملهاش لازمة)
DELETE FROM hospital_data
WHERE score IS NULL OR denominator = 0;

-- نحول التواريخ للصيغة الصح
ALTER TABLE hospital_data
ALTER COLUMN measure_start_date TYPE DATE USING TO_DATE(measure_start_date, 'YYYY-MM-DD');

ALTER TABLE hospital_data
ALTER COLUMN measure_end_date TYPE DATE USING TO_DATE(measure_end_date, 'YYYY-MM-DD');

-- نحذف أي صفوف مكررة (نفس المستشفى ونفس المؤشر والتاريخ)
DELETE FROM hospital_data
WHERE ctid NOT IN (
  SELECT MIN(ctid)
  FROM hospital_data
  GROUP BY hospital_name, measure_name, measure_start_date
);
