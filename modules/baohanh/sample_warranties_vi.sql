SET NAMES utf8mb4;

-- Adds up to six synthetic warranty records for lookup testing.
-- INSERT IGNORE leaves existing records unchanged when a test code already exists.
INSERT IGNORE INTO nv4_vi_baohanh_warranties
    (machine_code, brand, model, details, image_url, customer_name, phone, purchase_date, warranty_months, created_at)
VALUES
    ('TEST-BAOHANH-001', 'Lenovo', 'ThinkPad E14 Gen 5', 'Du lieu gia lap de kiem thu tra cuu.', '', 'Khach thu nghiem 01', '', '2026-06-03', 12, UNIX_TIMESTAMP()),
    ('TEST-BAOHANH-002', 'Dell', 'Inspiron 14 5430', 'Du lieu gia lap de kiem thu tra cuu.', '', 'Khach thu nghiem 02', '', '2024-01-15', 12, UNIX_TIMESTAMP()),
    ('TEST-BAOHANH-003', 'ASUS', 'Vivobook 15 X1504', 'Du lieu gia lap de kiem thu tra cuu.', '', 'Khach thu nghiem 03', '', '2025-12-03', 24, UNIX_TIMESTAMP()),
    ('TEST-BAOHANH-004', 'Acer', 'Aspire 5 A515', 'Du lieu gia lap de kiem thu tra cuu.', '', 'Khach thu nghiem 04', '', '2023-08-20', 6, UNIX_TIMESTAMP()),
    ('TEST-BAOHANH-005', 'HP', 'Pavilion 15', 'Du lieu gia lap de kiem thu tra cuu.', '', 'Khach thu nghiem 05', '', '2026-01-10', 12, UNIX_TIMESTAMP()),
    ('TEST-BAOHANH-006', 'MSI', 'Modern 14 C13M', 'Du lieu gia lap de kiem thu tra cuu.', '', 'Khach thu nghiem 06', '', '2026-10-15', 6, UNIX_TIMESTAMP());
