USE sakila;

-- NHIỆM VỤ 1: GIAO DỊCH CÓ GIÁ TRỊ CAO

SELECT 
    customer_id, 
    amount, 
    payment_date
FROM payment
WHERE payment_date > '2005-08-01'
  AND amount > 9.00
ORDER BY amount DESC;

-- NHIỆM VỤ 2: GIAO DỊCH BẤT THƯỜNG
SELECT 
    payment_id, 
    customer_id, 
    staff_id, 
    amount
FROM payment
WHERE amount = 0.00
   OR (staff_id = 1 AND amount > 10.00)
ORDER BY customer_id ASC;

-- NHIỆM VỤ 3: PHÂN TÍCH VÀ NHẬN ĐỊNH


PHÂN TÍCH & NHẬN ĐỊNH(

1. Khách hàng VIP:
   - Dựa vào kết quả Nhiệm vụ 1, nhóm khách hàng chi tiêu nhiều (amount > 9.00) thể hiện hành vi mua/rent phim thường xuyên hoặc chọn các phim đắt hơn.
   - Việc sắp xếp theo amount giảm dần giúp nhanh chóng nhận diện những khách hàng chi tiêu cao nhất, từ đó xác định nhóm “khách hàng VIP” để triển khai các chương trình tri ân hoặc ưu đãi riêng.

2. Giao dịch Bất thường:
   - Các giao dịch có amount = 0.00 có thể là:
       + Giao dịch miễn phí trong chương trình khuyến mãi.
       + Hoặc lỗi hệ thống khi ghi nhận thanh toán.
   - Quản lý cần quan tâm vì:
       + Nếu là khuyến mãi → cần đánh giá hiệu quả chương trình.
       + Nếu là lỗi → cần khắc phục để tránh thất thoát doanh thu.

3. Hiệu suất Nhân viên:
   - Nhân viên có staff_id = 1 thực hiện nhiều giao dịch giá trị cao (>10.00) có thể là dấu hiệu tốt (chăm chỉ, phục vụ khách hàng VIP).
   - Tuy nhiên, để kết luận chính xác cần thêm thông tin:
       + Số lượng giao dịch trung bình của nhân viên khác.
       + Doanh thu tổng thể theo từng nhân viên.
       + Thông tin về ca làm việc hoặc khu vực phục vụ.
);
