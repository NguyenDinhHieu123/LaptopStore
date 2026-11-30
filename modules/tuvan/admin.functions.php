<?php

/**
 * Module Tu van mua hang (tuvan) - ham dung chung phia quan tri
 */
if (!defined('NV_ADMIN') and !defined('TUVAN_CLI')) {
    die('Stop!!!');
}

// Danh sach chuc nang admin duoc phep goi (op). Thieu dong nay NukeViet bao loi 404
$allow_func = ['main'];

define('NV_IS_FILE_ADMIN', true);

/**
 * Nhan hien thi cua muc dich
 */
function tuvan_admin_purpose_labels()
{
    return [
        'hoc_tap' => 'Học tập',
        'van_phong' => 'Văn phòng',
        'lap_trinh' => 'Lập trình',
        'do_hoa' => 'Đồ hoạ',
        'gaming' => 'Gaming',
        'di_chuyen' => 'Di chuyển nhiều'
    ];
}

/**
 * Thong ke tu cac dong nhat ky. $rows: mang cac dong [query, parsed(json), top_ids].
 * Tra ve cac bo dem de ve bieu do.
 */
function tuvan_admin_stats($rows)
{
    $labels = tuvan_admin_purpose_labels();
    $st = [
        'total' => 0,
        'purposes' => array_fill_keys(array_keys($labels), 0),
        'no_purpose' => 0,
        'budget' => ['Dưới 10 triệu' => 0, '10 - 15 triệu' => 0, '15 - 20 triệu' => 0, '20 - 30 triệu' => 0, 'Trên 30 triệu' => 0, 'Không nêu ngân sách' => 0],
        'vague' => 0,
        'empty_result' => 0,
        'top_products' => []
    ];
    foreach ($rows as $r) {
        $st['total']++;
        $p = json_decode($r['parsed'], true);
        if (!is_array($p)) {
            $p = [];
        }
        $has = false;
        if (!empty($p['purposes']) and is_array($p['purposes'])) {
            foreach ($p['purposes'] as $k => $w) {
                if (isset($st['purposes'][$k])) {
                    $st['purposes'][$k]++;
                    $has = true;
                }
            }
        }
        if (!$has) {
            $st['no_purpose']++;
        }
        $b = isset($p['budget']) && is_array($p['budget']) ? $p['budget'] : [];
        $v = null;
        if (!empty($b['max'])) {
            $v = (int) $b['max'];
        } elseif (!empty($b['min'])) {
            $v = (int) $b['min'];
        }
        if ($v === null) {
            $st['budget']['Không nêu ngân sách']++;
        } elseif ($v < 10000000) {
            $st['budget']['Dưới 10 triệu']++;
        } elseif ($v < 15000000) {
            $st['budget']['10 - 15 triệu']++;
        } elseif ($v < 20000000) {
            $st['budget']['15 - 20 triệu']++;
        } elseif ($v <= 30000000) {
            $st['budget']['20 - 30 triệu']++;
        } else {
            $st['budget']['Trên 30 triệu']++;
        }
        if (!empty($p['vague'])) {
            $st['vague']++;
        }
        $ids = array_filter(explode(',', (string) $r['top_ids']), 'strlen');
        if (empty($ids)) {
            $st['empty_result']++;
        } else {
            $first = (int) reset($ids);
            $st['top_products'][$first] = ($st['top_products'][$first] ?? 0) + 1;
        }
    }
    arsort($st['top_products']);
    return $st;
}

/**
 * Ve mot dong thanh ngang bang HTML/CSS
 */
function tuvan_admin_bar($label, $count, $max)
{
    $pct = $max > 0 ? round($count * 100 / $max) : 0;
    return '<div class="tvb"><span class="tvb-l">' . htmlspecialchars($label) . '</span>'
        . '<span class="tvb-t"><span class="tvb-f" style="width:' . $pct . '%"></span></span>'
        . '<span class="tvb-n">' . (int) $count . '</span></div>';
}
