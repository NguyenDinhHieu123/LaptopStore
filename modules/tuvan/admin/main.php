<?php

/**
 * Module Tu van mua hang (tuvan) - trang quan tri: thong ke + nhat ky cau khach nhap
 */
if (!defined('NV_IS_FILE_ADMIN')) {
    die('Stop!!!');
}

$page_title = $lang_module['main'];

$table = $db_config['prefix'] . '_' . NV_LANG_DATA . '_' . $module_data . '_log';
$base = NV_BASE_ADMINURL . 'index.php?' . NV_LANG_VARIABLE . '=' . NV_LANG_DATA . '&amp;' . NV_NAME_VARIABLE . '=' . $module_name;
$token = md5($module_name . '-clear-' . NV_CHECK_SESSION);

// Xoa toan bo nhat ky
if ($nv_Request->get_string('clear', 'post', '') === $token) {
    $db->query('TRUNCATE TABLE ' . $table);
    nv_redirect_location(str_replace('&amp;', '&', $base));
}

// Bo loc thoi gian
$days = $nv_Request->get_int('days', 'get', 30);
if (!in_array($days, [1, 7, 30, 0], true)) {
    $days = 30;
}
$where = $days > 0 ? ' WHERE addtime >= ' . (NV_CURRENTTIME - $days * 86400) : '';

// Thong ke (toi da 3000 dong gan nhat)
$rows = $db->query('SELECT query, parsed, top_ids FROM ' . $table . $where . ' ORDER BY id DESC LIMIT 3000')->fetchAll();
$st = tuvan_admin_stats($rows);

// Ten san pham de hien thi
$names = [];
$res = $db->query('SELECT id, ' . NV_LANG_DATA . '_title AS title FROM ' . $db_config['prefix'] . '_shops_rows');
while ($r = $res->fetch()) {
    $names[(int) $r['id']] = $r['title'];
}

// Danh sach co phan trang
$perpage = 20;
$page = max(1, $nv_Request->get_int('page', 'get', 1));
$total = (int) $db->query('SELECT COUNT(*) FROM ' . $table . $where)->fetchColumn();
$pages = max(1, (int) ceil($total / $perpage));
$page = min($page, $pages);
$list = $db->query('SELECT id, userid, query, top_ids, addtime FROM ' . $table . $where . ' ORDER BY id DESC LIMIT ' . $perpage . ' OFFSET ' . (($page - 1) * $perpage))->fetchAll();

$e = function ($s) {
    return htmlspecialchars((string) $s, ENT_QUOTES, 'UTF-8');
};

$h = '<style>
.tv-wrap .cards{display:flex;flex-wrap:wrap;gap:12px;margin-bottom:18px}
.tv-wrap .card1{flex:1 1 160px;border:1px solid #ddd;border-radius:6px;padding:12px 14px;background:#fff}
.tv-wrap .card1 b{display:block;font-size:26px;color:#c0392b}
.tv-wrap .cols{display:flex;flex-wrap:wrap;gap:20px;margin-bottom:18px}
.tv-wrap .col{flex:1 1 300px;border:1px solid #ddd;border-radius:6px;padding:12px 14px;background:#fff}
.tv-wrap h4{margin:0 0 10px;font-size:15px}
.tvb{display:flex;align-items:center;gap:8px;margin:5px 0;font-size:13px}
.tvb-l{flex:0 0 150px}.tvb-t{flex:1;background:#eee;border-radius:3px;height:12px}
.tvb-f{display:block;background:#2e9e5b;height:12px;border-radius:3px}.tvb-n{flex:0 0 30px;text-align:right}
.tv-wrap td.q{max-width:420px}
</style><div class="tv-wrap">';

$h .= '<p>Xem: ';
foreach ([1 => 'Hôm nay', 7 => '7 ngày', 30 => '30 ngày', 0 => 'Tất cả'] as $d => $lb) {
    $h .= ($d === $days ? '<strong>' . $lb . '</strong>' : '<a href="' . $base . '&amp;days=' . $d . '">' . $lb . '</a>') . ' &nbsp;|&nbsp; ';
}
$h .= '</p>';

$h .= '<div class="cards">'
    . '<div class="card1"><b>' . $st['total'] . '</b>Lượt tư vấn' . ($st['total'] >= 3000 ? ' (3000 gần nhất)' : '') . '</div>'
    . '<div class="card1"><b>' . $st['vague'] . '</b>Câu mơ hồ (chưa rõ nhu cầu)</div>'
    . '<div class="card1"><b>' . $st['empty_result'] . '</b>Không có máy phù hợp</div>'
    . '<div class="card1"><b>' . $st['no_purpose'] . '</b>Không nhận ra mục đích</div></div>';

$h .= '<div class="cols"><div class="col"><h4>Mục đích khách hay hỏi</h4>';
$labels = tuvan_admin_purpose_labels();
$mx = max(1, max($st['purposes']));
foreach ($st['purposes'] as $k => $n) {
    $h .= tuvan_admin_bar($labels[$k], $n, $mx);
}
$h .= '</div><div class="col"><h4>Ngân sách khách nêu</h4>';
$mx = max(1, max($st['budget']));
foreach ($st['budget'] as $lb => $n) {
    $h .= tuvan_admin_bar($lb, $n, $mx);
}
$h .= '</div><div class="col"><h4>Máy được đề xuất đầu bảng nhiều nhất</h4>';
$top = array_slice($st['top_products'], 0, 8, true);
$mx = $top ? max($top) : 1;
foreach ($top as $id => $n) {
    $h .= tuvan_admin_bar($names[$id] ?? ('Sản phẩm #' . $id), $n, $mx);
}
if (!$top) {
    $h .= '<em>Chưa có dữ liệu</em>';
}
$h .= '</div></div>';

$h .= '<h4>Câu khách đã nhập (mới nhất trước)</h4>'
    . '<div class="table-responsive"><table class="table table-striped table-bordered table-hover"><thead><tr>'
    . '<th>Thời gian</th><th>Khách</th><th>Câu nhập</th><th>Máy đầu bảng</th></tr></thead><tbody>';
foreach ($list as $r) {
    $ids = array_filter(explode(',', $r['top_ids']), 'strlen');
    $first = $ids ? (int) reset($ids) : 0;
    $h .= '<tr><td>' . nv_date('H:i d/m/Y', $r['addtime']) . '</td><td>' . ($r['userid'] ? '#' . (int) $r['userid'] : 'Khách') . '</td>'
        . '<td class="q">' . $e($r['query']) . '</td><td>' . ($first ? $e($names[$first] ?? ('#' . $first)) : '<em>không có</em>') . '</td></tr>';
}
if (!$list) {
    $h .= '<tr><td colspan="4" class="text-center">Chưa có câu nào.</td></tr>';
}
$h .= '</tbody></table></div>';

if ($pages > 1) {
    $h .= '<p>Trang: ';
    for ($i = 1; $i <= $pages; $i++) {
        $h .= ($i === $page ? '<strong>' . $i . '</strong>' : '<a href="' . $base . '&amp;days=' . $days . '&amp;page=' . $i . '">' . $i . '</a>') . ' ';
    }
    $h .= '</p>';
}

$h .= '<form method="post" action="' . $base . '" onsubmit="return confirm(\'Xoá toàn bộ nhật ký?\');">'
    . '<input type="hidden" name="clear" value="' . $token . '"><button type="submit" class="btn btn-danger btn-sm">Xoá toàn bộ nhật ký</button></form></div>';

include NV_ROOTDIR . '/includes/header.php';
echo nv_admin_theme($h);
include NV_ROOTDIR . '/includes/footer.php';
