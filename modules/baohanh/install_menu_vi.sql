SET NAMES utf8mb4;

-- Run after installing the Bao Hanh module in NukeViet.
-- Adds one new row at the end of the existing Top menu without updating other rows.

INSERT INTO nv4_vi_menu_rows
    (id, parentid, mid, title, link, icon, image, note, weight, sort, lev, subitem, groups_view, module_name, op, target, css, active_type, status)
SELECT
    ids.next_id,
    0,
    2,
    'Bảo Hành',
    REPLACE(COALESCE(tuvan.link, '/index.php?language=vi&nv=tuvan'), 'nv=tuvan', 'nv=baohanh'),
    '',
    '',
    '',
    (SELECT COALESCE(MAX(weight), 0) + 1 FROM nv4_vi_menu_rows WHERE mid = 2 AND parentid = 0),
    (SELECT COALESCE(MAX(sort), 0) + 1 FROM nv4_vi_menu_rows WHERE mid = 2 AND parentid = 0),
    0,
    '',
    COALESCE(tuvan.groups_view, '6'),
    'baohanh',
    '',
    1,
    '',
    1,
    1
FROM
    (SELECT COALESCE(MAX(id), 0) + 1 AS next_id FROM nv4_vi_menu_rows) AS ids
LEFT JOIN
    (SELECT link, groups_view FROM nv4_vi_menu_rows WHERE mid = 2 AND parentid = 0 AND module_name = 'tuvan' LIMIT 1) AS tuvan
    ON 1 = 1
WHERE NOT EXISTS (
    SELECT 1 FROM nv4_vi_menu_rows WHERE mid = 2 AND parentid = 0 AND module_name = 'baohanh'
);
