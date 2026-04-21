-- vì where chạy trước nên chưa có sum, vì vậy đoạn code trên bị database engine từ chối
-- muốn lọc theo tổng thì phải dùng having
-- sửa đoạn code: 
	SELECT city, SUM(total_price) AS revenue
	FROM Bookings
	WHERE status = 'COMPLETED'
	GROUP BY city
	HAVING SUM(total_price) > 0;
