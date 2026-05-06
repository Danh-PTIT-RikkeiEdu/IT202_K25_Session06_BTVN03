select user_id, 
       SUM(case when status = 'CANCELLED' then 1 else 0 end) as total_cancel_booking
from Bookings
group by user_id
having COUNT(*) >= 10 
   and SUM(case when status = 'CANCELLED' then 1 else 0 end) > 5;

-- Biểu thức status = 'CANCELLED' trả về 1 nếu đúng và 0 nếu sai. Khi dùng hàm SUM(), 
-- hệ thống sẽ cộng các số 1 lại, trả ra chính xác tổng số đơn bị hủy.