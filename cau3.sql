-- Phân tích:
-- Dữ liệu đầu vào: status = 'AVAILABLE', trust_score > 80, distance_km xếp theo thứ tự km tăng dần và nếu cùng 1 khoảng cách, ai tín nhiệm cao hơn thì xếp trên
-- Logic điều kiện:
-- Nếu ta set cho min_trust_score mặc định = 80
-- if min_trust_score < 0 => Lỗi hoặc chỉnh về 80
-- if min_trust_score < 80 => Chỉnh về 80
-- if min_trust_score >= 80 => Lấy

-- Code:
SELECT * FROM Drivers
WHERE status = 'AVAILABLE' AND trust_score >= 80
ORDER BY distance_km ASC, trust_score DESC;