
-- SELECT SUM(total_spent)
-- FROM (
--     SELECT student_id, SUM(amount) AS total_spent
--     FROM payments
--     GROUP BY student_id
--     HAVING SUM(amount) > 10000000
-- );

-- Derived Table là một câu truy vấn con đặt trong mệnh đề FROM.
-- SQL sẽ xem kết quả truy vấn con đó như một “bảng tạm thời” để xử lý tiếp.

-- Vì nó hoạt động như một bảng thật nên SQL bắt buộc phải đặt alias (bí danh) để:

-- định danh bảng tạm,
-- tham chiếu dữ liệu rõ ràng,
-- tránh mơ hồ khi JOIN hoặc SELECT.

-- Nếu không có alias, MySQL không biết gọi bảng tạm đó là gì nên báo lỗi:

-- Every derived table must have its own alias

SELECT SUM(total_spent)
FROM (
    SELECT student_id, SUM(amount) AS total_spent
    FROM payments
    GROUP BY student_id
    HAVING SUM(amount) > 10000000
) AS vip_students;