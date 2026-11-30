<?php

if (!defined('NV_IS_FILE_ADMIN')) {
    die('Stop!!!');
}

$page_title = 'Quản lý hồ sơ đăng ký trả góp';
$table_name = NV_PREFIXLANG . '_' . $module_data . '_orders';

// Xử lý xóa hồ sơ
$del_id = $nv_Request->get_int('del_id', 'get', 0);
if ($del_id > 0) {
    $db->query('DELETE FROM ' . $table_name . ' WHERE id=' . $del_id);
    nv_redirect_location(NV_BASE_ADMINURL . 'index.php?' . NV_LANG_VARIABLE . '=' . NV_LANG_DATA . '&' . NV_NAME_VARIABLE . '=' . $module_name);
}

// Xử lý Duyệt (status = 1) hoặc Hủy duyệt (status = 0)
$approve_id = $nv_Request->get_int('approve_id', 'get', 0);
if ($approve_id > 0) {
    $new_status = $nv_Request->get_int('status', 'get', 1);
    $db->query('UPDATE ' . $table_name . ' SET status = ' . $new_status . ' WHERE id=' . $approve_id);
    nv_redirect_location(NV_BASE_ADMINURL . 'index.php?' . NV_LANG_VARIABLE . '=' . NV_LANG_DATA . '&' . NV_NAME_VARIABLE . '=' . $module_name);
}

$xtpl = new XTemplate('main.tpl', NV_ROOTDIR . '/themes/' . $global_config['module_theme'] . '/modules/' . $module_file);
$xtpl->assign('LANG', $lang_module);

$sql = 'SELECT * FROM ' . $table_name . ' ORDER BY id DESC';
$result = $db->query($sql);

$stt = 0;
$count_approved = 0;
$count_pending = 0;

while ($row = $result->fetch()) {
    $stt++;
    $row['stt'] = $stt;
    $row['laptop_price'] = number_format((float)$row['laptop_price'], 0, ',', '.') . ' VNĐ';
    $row['monthly_payment'] = number_format((float)$row['monthly_payment'], 0, ',', '.') . ' VNĐ';
    
    $time_val = !empty($row['created_at']) ? $row['created_at'] : 0;
    $row['add_time'] = ($time_val > 0) ? nv_date('d/m/Y H:i', $time_val) : '';
    
    $status = isset($row['status']) ? (int)$row['status'] : 0;
    $base_url = NV_BASE_ADMINURL . 'index.php?' . NV_LANG_VARIABLE . '=' . NV_LANG_DATA . '&' . NV_NAME_VARIABLE . '=' . $module_name;

    if ($status == 1) {
        $count_approved++;
        $row['row_class'] = 'success';
        $row['status_text'] = '<span class="label label-success"><i class="fa fa-check"></i> Đã tư vấn</span>';
        $row['btn_action'] = '<a href="' . $base_url . '&approve_id=' . $row['id'] . '&status=0" class="btn btn-warning btn-xs" title="Chuyển lại về Chờ liên hệ"><i class="fa fa-undo"></i> Hủy duyệt</a>';
    } else {
        $count_pending++;
        $row['row_class'] = '';
        $row['status_text'] = '<span class="label label-warning"><i class="fa fa-clock-o"></i> Chờ liên hệ</span>';
        $row['btn_action'] = '<a href="' . $base_url . '&approve_id=' . $row['id'] . '&status=1" class="btn btn-success btn-xs" title="Đánh dấu đã tư vấn cho khách"><i class="fa fa-check"></i> Duyệt</a>';
    }

    $row['url_del'] = $base_url . '&del_id=' . $row['id'];

    $xtpl->assign('ROW', $row);
    $xtpl->parse('main.loop');
}

$xtpl->assign('TOTAL_ALL', $stt);
$xtpl->assign('TOTAL_PENDING', $count_pending);
$xtpl->assign('TOTAL_APPROVED', $count_approved);

if ($stt == 0) {
    $xtpl->parse('main.empty');
}

$xtpl->parse('main');
$contents = $xtpl->text('main');

include NV_ROOTDIR . '/includes/header.php';
echo nv_admin_theme($contents);
include NV_ROOTDIR . '/includes/footer.php';
