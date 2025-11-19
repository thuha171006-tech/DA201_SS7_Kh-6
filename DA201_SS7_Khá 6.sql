CREATE TABLE nhat_ky_nguoi_dung(
id_nhat_ky INT PRIMARY KEY,
id_nguoi_dung INT,
id_bai_viet INT,
chuyen_muc VARCHAR(100),
thoi_gian_doc_giay INT,
ngay_ghi_nhat_ky DATE
);

INSERT INTO nhat_ky_nguoi_dung 
VALUES 
(1, 1, 101, 'Lap trinh', 300, '2023-10-01'),
(2, 2, 102, 'Thiet ke', 180, '2023-10-01'),
(3, 1, 103, 'Lap trinh', 450, '2023-10-02'),
(4, 3, 104, 'Bao mat', 600, '2023-10-03'),
(5, 2, 101, 'Lap trinh', 240, '2023-10-03'),
(6, 1, 104, 'Bao mat', 500, '2023-10-04'),
(7, 4, 102, 'Thiet ke', 120, '2023-10-04'),
(8, 3, 101, 'Lap trinh', 320, '2023-10-05'),
(9, 2, 105, 'Thiet ke', 200, '2023-10-05');
-- Tính tổng thời gian đọc của mỗi người dùng --
SELECT id_nguoi_dung, SUM(thoi_gian_doc_giay) AS tong_thoi_gian_doc
FROM nhat_ky_nguoi_dung
GROUP BY id_nguoi_dung
ORDER BY tong_thoi_gian_doc DESC;
-- Đếm số lượt đọc cho mỗi chuyên mục. Hiển thị chuyen_muc và so_luot_doc--
SELECT chuyen_muc,COUNT(id_nhat_ky) AS so_luot_doc
FROM nhat_ky_nguoi_dung
GROUP BY chuyen_muc;
-- Tìm những bài viết (id_bai_viet) được đọc bởi nhiều hơn 1 người dùng. Chỉ hiển thị id_bai_viet--
SELECT id_bai_viet
FROM nhat_ky_nguoi_dung
GROUP BY id_bai_viet
HAVING COUNT(DISTINCT id_nguoi_dung) > 1;
-- Liệt kê những người dùng có thời gian đọc trung bình cho mỗi bài viết lớn hơn 350 giây--
SELECT id_nguoi_dung,AVG(thoi_gian_doc_giay) AS thoi_gian_trung_binh
FROM nhat_ky_nguoi_dung
GROUP BY id_nguoi_dung
HAVING AVG(thoi_gian_doc_giay) > 350;




