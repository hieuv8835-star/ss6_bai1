/*
Fresher đặt SUM(total_price) > 0 trong WHERE. Nhưng WHERE chỉ xử lý điều kiện trên từng dòng, không thể dùng hàm tổng hợp (SUM) ở đó. Do đó MySQL báo lỗi cú pháp
*/
SELECT city, SUM(total_price) AS revenue
FROM Bookings
WHERE status = 'COMPLETED'
GROUP BY city
HAVING SUM(total_price) > 0;
