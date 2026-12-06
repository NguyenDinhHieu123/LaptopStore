<?php

if (!defined('NV_IS_MOD_SOSANH')) {
    die('Stop!!!');
}

$compare_api = $nv_Request->get_int('compare_api', 'get', 0);
if ($compare_api) {
    $action = $nv_Request->get_title('compare_action', 'get', '');
    if ($action !== 'search') {
        nv_jsonOutput([
            'status' => 'error',
            'message' => 'Yêu cầu không hợp lệ.'
        ]);
    }

    $keyword = trim($nv_Request->get_title('q', 'get', '', 1));
    if (mb_strlen($keyword, 'UTF-8') < 2) {
        nv_jsonOutput([
            'status' => 'ok',
            'items' => []
        ]);
    }

    $lang = preg_match('/^[a-z]{2}$/', NV_LANG_DATA) ? NV_LANG_DATA : 'vi';
    $sql = 'SELECT r.id, r.' . $lang . '_title AS title, r.product_price AS price,
        s.brand, s.cpu_name, s.cpu_score, s.ram_gb, s.ssd_gb, s.gpu_name, s.gpu_score,
        s.has_dgpu, s.screen_inch, s.screen_note, s.weight_kg, s.battery_hours
        FROM ' . $db_config['prefix'] . '_shops_rows r
        INNER JOIN ' . $db_config['prefix'] . '_tuvan_specs s ON s.product_id = r.id
        WHERE r.status = 1 AND r.' . $lang . '_title LIKE :keyword
        ORDER BY r.' . $lang . '_title ASC
        LIMIT 8';
    $stmt = $db->prepare($sql);
    $stmt->bindValue(':keyword', '%' . $keyword . '%', PDO::PARAM_STR);
    $stmt->execute();

    $products = [];
    while ($row = $stmt->fetch()) {
        $products[] = [
            'id' => (int) $row['id'],
            'title' => $row['title'],
            'price' => (float) $row['price'],
            'brand' => $row['brand'],
            'cpu_name' => $row['cpu_name'],
            'cpu_score' => (int) $row['cpu_score'],
            'ram_gb' => (int) $row['ram_gb'],
            'ssd_gb' => (int) $row['ssd_gb'],
            'gpu_name' => $row['gpu_name'],
            'gpu_score' => (int) $row['gpu_score'],
            'has_dgpu' => (int) $row['has_dgpu'],
            'screen_inch' => (float) $row['screen_inch'],
            'screen_note' => $row['screen_note'],
            'weight_kg' => (float) $row['weight_kg'],
            'battery_hours' => (float) $row['battery_hours']
        ];
    }

    nv_jsonOutput([
        'status' => 'ok',
        'items' => $products
    ]);
}

$page_title = 'So sánh laptop';
$contents = nv_theme_sosanh_main();

include NV_ROOTDIR . '/includes/header.php';
echo nv_site_theme($contents);
include NV_ROOTDIR . '/includes/footer.php';
