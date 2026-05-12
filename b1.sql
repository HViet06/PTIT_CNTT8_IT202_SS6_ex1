/*
Phân tích lỗi theo Execution Order:
Trong SQL, thứ tự thực thi của một câu lệnh SELECT không giống thứ tự ta viết. Database Engine sẽ xử lý theo pipeline sau:
FROM: lấy bảng nguồn
WHERE: lọc từng dòng trước khi tính toán
GROUP BY: gom nhóm dữ liệu
HAVING: lọc sau khi đã gom nhóm (dùng được với hàm tổng hợp như SUM, COUNT)
SELECT: chọn cột và tính toán
ORDER BY: sắp xếp kết quả

Ở WHERE, Fresher đã dùng SUM(total_price)
Nhưng tại thời điểm WHERE chạy, dữ liệu vẫn đang ở mức row-level (từng dòng), chưa hề gom nhóm
Do đó, Database Engine báo lỗi cú pháp: không thể dùng hàm tổng hợp (SUM) trong WHERE

*/
SELECT city, SUM(total_price) AS revenue
FROM Bookings
WHERE status = 'COMPLETED'
GROUP BY city
HAVING SUM(total_price) > 0;
