-- SELECT city, SUM(total_price) as revenue from bookings where status = 'completed' and SUM(total_price) > 0 order by city;
-- SUM là hàm tổng hợp và where chỉ dùng để lọc các dòng trước khi nhóm lại bằng group by
-- ở đoạn code này sum không thể đặt ở trong where do đó dẫn đến sai cú pháp
-- sửa lại
SELECT city, SUM(total_price) as revenue 
from bookings 
where status = 'completed'
GROUP BY city
HAVING SUM(total_price) > 0 
order by city;