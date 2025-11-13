-- Các câu lệnh SQL sẽ được thực thi trên cơ sở dữ liệu 'sakila' có sẵn.
-- Bảng chính sẽ làm việc là 'film'.

USE sakila;

-- NHIỆM VỤ 1: XÁC ĐỊNH DANH SÁCH PHIM ÁP DỤNG KHUYẾN MÃI

SELECT 
    film_id,
    title,
    rating,
    length,
    rental_rate
FROM film
WHERE (rating = 'PG' OR rating = 'G')
  AND length > 100
  AND rental_rate >= 2.99
ORDER BY rental_rate DESC;

-- NHIỆM VỤ 2: THỰC THI CHIẾN DỊCH "CHÀO THU, GIÁ SỐC!"

UPDATE film
SET rental_rate = rental_rate / 2
WHERE (rating = 'PG' OR rating = 'G')
  AND length > 100
  AND rental_rate >= 2.99;

-- NHIỆM VỤ 3: KẾ HOẠCH HOÀN TÁC & PHÂN TÍCH RỦI RO

(
PHÂN TÍCH RỦI RO & KẾ HOẠCH HÀNH ĐỘNG

1. RỦI RO LỚN NHẤT:
   - Nếu chạy lệnh UPDATE mà KHÔNG có mệnh đề WHERE, hoặc WHERE bị sai,
     thì TẤT CẢ các phim trong bảng film sẽ bị giảm 50% giá thuê.
   - Hậu quả:
       + Doanh thu từ tiền thuê phim sẽ giảm mạnh trên toàn hệ thống.
       + Các báo cáo tài chính, khuyến mãi, và lợi nhuận sẽ bị sai lệch nghiêm trọng.
       + Có thể mất hàng giờ hoặc hàng ngày để khôi phục dữ liệu gốc.

2. KẾ HOẠCH HOÀN TÁC (ROLLBACK PLAN):
   - Giả sử sau khi chạy lệnh UPDATE phát hiện sai phạm, 
     ta có thể phục hồi giá thuê bằng lệnh sau:
     
     UPDATE film
     SET rental_rate = rental_rate * 2
     WHERE (rating = 'PG' OR rating = 'G')
       AND length > 100
       AND rental_rate < 2.99;  -- Sau khi giảm giá, rental_rate nhỏ hơn giá ban đầu.

   - Việc có kế hoạch hoàn tác là bắt buộc trong quản trị dữ liệu chuyên nghiệp,
     vì:
       + Giúp nhanh chóng phục hồi hệ thống khi có lỗi.
       + Giảm thiểu tổn thất tài chính và đảm bảo tính toàn vẹn dữ liệu.

3. ĐỀ XUẤT CẢI TIẾN:
   - Trước khi cập nhật giá, nên tạo một cột mới để lưu giá gốc, ví dụ:
       ALTER TABLE film ADD COLUMN original_rental_rate DECIMAL(4,2);
       UPDATE film SET original_rental_rate = rental_rate;
   - Hoặc sao lưu dữ liệu tạm thời vào bảng backup:
       CREATE TABLE film_backup AS SELECT * FROM film;
   - Những bước này giúp đảm bảo có thể “khôi phục nhanh” nếu có lỗi
     trong quá trình triển khai chiến dịch khuyến mãi.
)

