/*
Phân tích (ngắn gọn)
Toán tử = chỉ so sánh với 1 giá trị duy nhất (scalar)
Subquery:
SELECT price
FROM Courses
WHERE instructor_id = 5
→ Khi ông A có nhiều khóa học ⇒ trả về nhiều giá trị (tập hợp)
👉 SQL phải xử lý kiểu:
price = (100, 200, 300)
→ Lỗi: Subquery returns more than 1 row
*/
 -- Thực thi 
SELECT *
FROM Courses
WHERE price IN (
    SELECT price
    FROM Courses
    WHERE instructor_id = 5
);