-- Các câu lệnh SQL sẽ được thực thi trên cơ sở dữ liệu 'sakila' có sẵn.
-- Bảng chính sẽ làm việc là 'customer'.

USE sakila;

-- NHIỆM VỤ 1: THÊM MỘT KHÁCH HÀNG MỚI

INSERT INTO customer (store_id, first_name, last_name, email, address_id, active, create_date)
VALUES (2, 'ANNA', 'HILL', 'ANNA.HILL@sakilacustomer.org', 5, 1, NOW());

-- NHIỆM VỤ 2: CẬP NHẬT EMAIL CHO NHÓM KHÁCH HÀNG

UPDATE customer
SET email = REPLACE(email, '@sakilacustomer.org', '@sakilacustomer.com')
WHERE first_name = 'JENNIFER';

-- NHIỆM VỤ 3: TẠM KHÓA TÀI KHOẢN (SOFT DELETE)

UPDATE customer
SET active = 0
WHERE customer_id = 25;

-- PHÂN TÍCH & NHẬN ĐỊNH


(TẠI SAO NÊN “ĐÁNH DẤU KHÔNG HOẠT ĐỘNG” (SOFT DELETE)
THAY VÌ XÓA VĨNH VIỄN (HARD DELETE)?

1. Bảo toàn dữ liệu cho mục đích phân tích:
   - Việc giữ lại hồ sơ khách hàng giúp bộ phận kinh doanh và phân tích dữ liệu
     theo dõi hành vi khách hàng cũ, đánh giá lý do rời bỏ dịch vụ,
     hoặc đo lường tỷ lệ khách hàng quay lại (retention rate).

2. An toàn và dễ khôi phục:
   - Nếu khách hàng thay đổi ý định hoặc có sai sót trong quá trình xử lý,
     tài khoản có thể được kích hoạt lại mà không cần nhập lại toàn bộ thông tin.
   - Điều này giảm rủi ro mất dữ liệu quan trọng (ví dụ: lịch sử thanh toán, thuê phim).

=> Vì vậy, “soft delete” là giải pháp thân thiện với cả vận hành và phân tích dữ liệu.
);