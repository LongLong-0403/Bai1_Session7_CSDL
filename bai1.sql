SELECT title, price
FROM Courses
WHERE price = (SELECT price FROM Courses WHERE instructor_id = 5);

/*
Toán tử = trong SQL (cũng như trong toán học) là so sánh 1 giá trị với 1 giá trị
Subquery này về bản chất là một tập hợp (set)
	Khi ông A chỉ có 1 khóa học → subquery trả về 1 giá trị → OK
	Khi ông A có 2 khóa học trở lên → subquery trả về nhiều dòng (set)
		SQL không biết phải so sánh price với giá nào → nên nó báo lỗi
        Lúc đầu: instructor_id = 5 chỉ có 1 khóa học
        
        
Lúc sau: có nhiều khóa học với nhiều price khác nhau
=> Subquery từ scalar (1 giá trị) biến thành multi-row (nhiều giá trị)
=> Toán tử = không xử lý được nữa → hệ thống sập


*/
-- sửa code 

SELECT title, price
FROM Courses
WHERE price IN (
    SELECT price 
    FROM Courses 
    WHERE instructor_id = 5
);