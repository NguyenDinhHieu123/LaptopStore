<?php

/**
 * Module Tu van mua hang (tuvan) - ham dung chung phia khach
 */
if (!defined('NV_SYSTEM')) {
    die('Stop!!!');
}

define('NV_IS_MOD_TUVAN', true);

// Ten module Shops tren site (dung de tao duong dan toi trang chi tiet san pham)
if (!defined('TUVAN_SHOPS_MODULE')) {
    // Tu tim ten module dang chay code "shops" (ten module co the khac "shops" tren site cua ban)
    $tuvan_shops_name = 'shops';
    if (!empty($GLOBALS['site_mods']) and is_array($GLOBALS['site_mods'])) {
        foreach ($GLOBALS['site_mods'] as $tuvan_mod_name => $tuvan_mod_info) {
            if (isset($tuvan_mod_info['module_file']) and $tuvan_mod_info['module_file'] === 'shops') {
                $tuvan_shops_name = $tuvan_mod_name;
                break;
            }
        }
    }
    define('TUVAN_SHOPS_MODULE', $tuvan_shops_name);
}

require_once NV_ROOTDIR . '/modules/' . $module_file . '/extract.php';
require_once NV_ROOTDIR . '/modules/' . $module_file . '/scoring.php';

/**
 * Doc san pham Shops dang ban, ghep voi bang thong so so cua module tuvan.
 * Chi lay may co dong thong so trong nv4_tuvan_specs.
 */
function tuvan_load_products()
{
    global $db, $db_config, $module_data;

    $lang = preg_match('/^[a-z]{2}$/', NV_LANG_DATA) ? NV_LANG_DATA : 'vi';
    $rows = $db_config['prefix'] . '_shops_rows';
    $specs = $db_config['prefix'] . '_' . $module_data . '_specs';
    $cats = $db_config['prefix'] . '_shops_catalogs';

    $sqlJoin = 'SELECT r.id, r.listcatid, r.' . $lang . '_title AS title, r.' . $lang . '_alias AS alias, r.product_price AS price,
        r.homeimgfile, r.homeimgthumb, c.' . $lang . '_alias AS cat_alias, s.*
        FROM ' . $rows . ' r
        INNER JOIN ' . $specs . ' s ON s.product_id = r.id
        LEFT JOIN ' . $cats . ' c ON c.catid = r.listcatid
        WHERE r.status = 1';
    $sqlPlain = 'SELECT r.id, r.listcatid, r.' . $lang . '_title AS title, r.' . $lang . '_alias AS alias, r.product_price AS price,
        r.homeimgfile, r.homeimgthumb, \'\' AS cat_alias, s.*
        FROM ' . $rows . ' r
        INNER JOIN ' . $specs . ' s ON s.product_id = r.id
        WHERE r.status = 1';

    try {
        $result = $db->query($sqlJoin);
    } catch (PDOException $e) {
        // Neu bang danh muc khac ten cot, van doc duoc san pham (khi do duong dan se khong co alias danh muc)
        $result = $db->query($sqlPlain);
    }

    $products = [];
    while ($row = $result->fetch()) {
        $row['id'] = (int) $row['id'];
        $row['price'] = (int) $row['price'];
        $row['cpu_score'] = (int) $row['cpu_score'];
        $row['gpu_score'] = (int) $row['gpu_score'];
        $row['ram_gb'] = (int) $row['ram_gb'];
        $row['ssd_gb'] = (int) $row['ssd_gb'];
        $row['has_dgpu'] = (int) $row['has_dgpu'];
        $row['screen_inch'] = (float) $row['screen_inch'];
        $row['weight_kg'] = (float) $row['weight_kg'];
        $row['battery_hours'] = (float) $row['battery_hours'];
        $products[] = $row;
    }
    return $products;
}

/**
 * Duong dan toi trang chi tiet san pham (Shops)
 */
function tuvan_product_url($p)
{
    global $global_config;

    $op = (!empty($p['cat_alias']) ? $p['cat_alias'] . '/' : '') . $p['alias'];
    $url = NV_BASE_SITEURL . 'index.php?' . NV_LANG_VARIABLE . '=' . NV_LANG_DATA . '&' . NV_NAME_VARIABLE . '=' . TUVAN_SHOPS_MODULE . '&' . NV_OP_VARIABLE . '=' . $op . $global_config['rewrite_exturl'];
    return nv_url_rewrite($url, true);
}

/**
 * Duong dan anh dai dien san pham, hoac chuoi rong neu khong co anh.
 * Lam giong Shops: homeimgfile la ten file, homeimgthumb la CO (khong phai duong dan):
 *   0 = khong co anh, 1 = anh thu nho (thu muc files), 2 = anh goc (thu muc uploads), 3 = homeimgfile la dia chi URL.
 */
function tuvan_product_image($p)
{
    $file = trim((string) ($p['homeimgfile'] ?? ''));
    $flag = (int) ($p['homeimgthumb'] ?? 0);
    if ($file === '' or $file === '0' or $flag === 0) {
        return '';
    }
    if ($flag === 3 or preg_match('#^https?://#', $file)) {
        return $file;
    }

    // Thu muc luu anh cua module Shops (thuong trung ten module)
    $upload = TUVAN_SHOPS_MODULE;
    if (!empty($GLOBALS['site_mods'][TUVAN_SHOPS_MODULE]['module_upload'])) {
        $upload = $GLOBALS['site_mods'][TUVAN_SHOPS_MODULE]['module_upload'];
    }

    $dirs = ($flag === 1) ? [NV_FILES_DIR, NV_UPLOADS_DIR] : [NV_UPLOADS_DIR, NV_FILES_DIR];
    foreach ($dirs as $dir) {
        $path = $dir . '/' . $upload . '/' . $file;
        if (is_file(NV_ROOTDIR . '/' . $path)) {
            return NV_BASE_SITEURL . $path;
        }
    }
    return '';
}

/**
 * Ghi nhat ky cau khach nhap
 */
function tuvan_log($query, $crit, $items)
{
    global $db, $db_config, $module_data, $user_info;

    try {
        $ids = [];
        foreach ($items as $it) {
            $ids[] = $it['product']['id'];
        }
        $parsed = json_encode([
            'purposes' => $crit['purposes'],
            'budget' => $crit['budget'],
            'priorities' => $crit['priorities'],
            'max_weight' => $crit['max_weight'],
            'screen_inch' => $crit['screen_inch'],
            'exclude_brands' => $crit['exclude_brands'],
            'prefer_lines' => $crit['prefer_lines'],
            'vague' => $crit['vague']
        ], JSON_UNESCAPED_UNICODE);

        $stmt = $db->prepare('INSERT INTO ' . $db_config['prefix'] . '_' . NV_LANG_DATA . '_' . $module_data . '_log (userid, query, parsed, top_ids, addtime)
            VALUES (:userid, :query, :parsed, :top_ids, ' . NV_CURRENTTIME . ')');
        $stmt->bindValue(':userid', defined('NV_IS_USER') ? (int) $user_info['userid'] : 0, PDO::PARAM_INT);
        $stmt->bindValue(':query', mb_substr($query, 0, 500), PDO::PARAM_STR);
        $stmt->bindValue(':parsed', $parsed, PDO::PARAM_STR);
        $stmt->bindValue(':top_ids', implode(',', $ids), PDO::PARAM_STR);
        $stmt->execute();
    } catch (Exception $e) {
        // Loi ghi nhat ky khong duoc lam hong trang tu van
        trigger_error($e->getMessage());
    }
}
