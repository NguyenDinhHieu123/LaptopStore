<?php

/**
 * Module Tu van mua hang (tuvan) - trang tu van cho khach
 */
if (!defined('NV_IS_MOD_TUVAN')) {
    die('Stop!!!');
}

$page_title = $module_info['custom_title'];
$key_words = $module_info['keywords'];

// Cau khach nhap (toi da 500 ky tu, bo the HTML)
$q = $nv_Request->get_string('q', 'post,get', '');
$q = trim(strip_tags($q));
$q = mb_substr($q, 0, 500);

$form_action = NV_BASE_SITEURL . 'index.php?' . NV_LANG_VARIABLE . '=' . NV_LANG_DATA . '&amp;' . NV_NAME_VARIABLE . '=' . $module_name;

$crit = null;
$result = null;
if ($q !== '') {
    $crit = tuvan_extract($q);
    $result = tuvan_recommend($crit, tuvan_load_products(), 5);
    tuvan_log($q, $crit, $result['items']);
}

// Giao dien: uu tien file theme.php cua giao dien dang dung, neu khong co thi dung ban di kem module
if (!function_exists('nv_theme_tuvan_main')) {
    $theme_file = NV_ROOTDIR . '/themes/' . $module_info['template'] . '/modules/' . $module_info['module_theme'] . '/theme.php';
    require_once is_file($theme_file) ? $theme_file : NV_ROOTDIR . '/modules/' . $module_file . '/theme.php';
}

// Yeu cau AJAX: chi tra ve phan ket qua, khong kem khung trang
if ($nv_Request->get_int('ajax', 'post,get', 0) === 1) {
    nv_htmlOutput($crit !== null ? nv_theme_tuvan_results($crit, $result) : '');
}

$contents = nv_theme_tuvan_main($q, $crit, $result, $form_action);

include NV_ROOTDIR . '/includes/header.php';
echo nv_site_theme($contents);
include NV_ROOTDIR . '/includes/footer.php';
