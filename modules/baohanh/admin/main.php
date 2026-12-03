<?php

if (!defined('NV_IS_FILE_ADMIN')) {
    die('Stop!!!');
}

$page_title = $lang_module['requests'];
$prefix = $db_config['prefix'] . '_' . NV_LANG_DATA . '_' . $module_data;
$requests_table = $prefix . '_requests';
$warranties_table = $prefix . '_warranties';
$request_meta_table = $prefix . '_request_meta';
$history_table = $prefix . '_history';
$base_url = NV_BASE_ADMINURL . 'index.php?' . NV_LANG_VARIABLE . '=' . NV_LANG_DATA . '&amp;' . NV_NAME_VARIABLE . '=' . $module_name;
$message = '';
$message_type = 'success';
$action = $nv_Request->get_string('action', 'post', '');
$token = $nv_Request->get_string('checkss', 'post', '');

$escape = function ($value) {
    return htmlspecialchars((string) $value, ENT_QUOTES, 'UTF-8');
};

$is_valid_image = function ($url) {
    if ($url === '') {
        return true;
    }
    if (preg_match('#^https://[^\s]+$#i', $url)) {
        return true;
    }

    return isset($url[0]) and $url[0] === '/' and strpos($url, '//') !== 0 and strpos($url, '..') === false and !preg_match('/[\r\n]/', $url);
};

if ($action !== '') {
    if (!hash_equals(NV_CHECK_SESSION, $token)) {
        $message = 'Phiên cập nhật không hợp lệ. Vui lòng tải lại trang và thử lại.';
        $message_type = 'danger';
    } elseif ($action === 'create_warranty') {
        $machine_code = strtoupper(trim($nv_Request->get_string('machine_code', 'post', '')));
        $brand = trim($nv_Request->get_string('brand', 'post', ''));
        $model = trim($nv_Request->get_string('model', 'post', ''));
        $details = trim($nv_Request->get_string('details', 'post', ''));
        $image_url = trim($nv_Request->get_string('image_url', 'post', ''));
        $customer_name = trim($nv_Request->get_string('customer_name', 'post', ''));
        $phone = trim($nv_Request->get_string('phone', 'post', ''));
        $purchase_date = trim($nv_Request->get_string('purchase_date', 'post', ''));
        $warranty_months = $nv_Request->get_int('warranty_months', 'post', 12);

        if (!baohanh_valid_code($machine_code)) {
            $message = 'Mã máy cần có từ 2 đến 80 ký tự gồm chữ, số hoặc dấu . _ / -.';
            $message_type = 'danger';
        } elseif ($brand === '' or mb_strlen($brand) > 80 or $model === '' or mb_strlen($model) > 255) {
            $message = 'Vui lòng nhập hãng và tên máy hợp lệ.';
            $message_type = 'danger';
        } elseif (mb_strlen($details) > 2000 or !$is_valid_image($image_url)) {
            $message = 'Thông tin máy hoặc đường dẫn ảnh không hợp lệ.';
            $message_type = 'danger';
        } elseif ($customer_name !== '' and mb_strlen($customer_name) > 120) {
            $message = 'Tên khách hàng tối đa 120 ký tự.';
            $message_type = 'danger';
        } elseif ($phone !== '' and !preg_match('/^[0-9+().\-\s]{8,20}$/D', $phone)) {
            $message = 'Số điện thoại khách hàng chưa đúng định dạng.';
            $message_type = 'danger';
        } elseif (!baohanh_valid_date($purchase_date)) {
            $message = 'Ngày mua không hợp lệ.';
            $message_type = 'danger';
        } elseif ($purchase_date > date('Y-m-d')) {
            $message = 'Ngày mua không thể nằm trong tương lai.';
            $message_type = 'danger';
        } elseif ($warranty_months < 1 or $warranty_months > 120) {
            $message = 'Thời hạn bảo hành phải từ 1 đến 120 tháng.';
            $message_type = 'danger';
        } else {
            $stmt = $db->prepare('SELECT id FROM ' . $warranties_table . ' WHERE machine_code = :machine_code LIMIT 1');
            $stmt->bindValue(':machine_code', $machine_code, PDO::PARAM_STR);
            $stmt->execute();
            if ($stmt->fetchColumn()) {
                $message = 'Mã máy này đã có hồ sơ bảo hành.';
                $message_type = 'warning';
            } else {
                $stmt = $db->prepare('INSERT INTO ' . $warranties_table . ' (
                    machine_code, brand, model, details, image_url, customer_name, phone, purchase_date, warranty_months, created_at
                ) VALUES (
                    :machine_code, :brand, :model, :details, :image_url, :customer_name, :phone, :purchase_date, :warranty_months, :created_at
                )');
                $stmt->bindValue(':machine_code', $machine_code, PDO::PARAM_STR);
                $stmt->bindValue(':brand', $brand, PDO::PARAM_STR);
                $stmt->bindValue(':model', $model, PDO::PARAM_STR);
                $stmt->bindValue(':details', $details, PDO::PARAM_STR);
                $stmt->bindValue(':image_url', $image_url, PDO::PARAM_STR);
                $stmt->bindValue(':customer_name', $customer_name, PDO::PARAM_STR);
                $stmt->bindValue(':phone', $phone, PDO::PARAM_STR);
                $stmt->bindValue(':purchase_date', $purchase_date, PDO::PARAM_STR);
                $stmt->bindValue(':warranty_months', $warranty_months, PDO::PARAM_INT);
                $stmt->bindValue(':created_at', NV_CURRENTTIME, PDO::PARAM_INT);
                $stmt->execute();
                nv_redirect_location(str_replace('&amp;', '&', $base_url . '&saved=warranty'));
            }
        }
    } elseif ($action === 'confirm_request') {
        $request_id = $nv_Request->get_int('request_id', 'post', 0);
        $branch_address = trim($nv_Request->get_string('branch_address', 'post', ''));
        $estimate_cost = $nv_Request->get_int('estimate_cost', 'post', -1);

        if ($request_id < 1 or $estimate_cost < 0 or $branch_address === '' or mb_strlen($branch_address) > 500) {
            $message = 'Thông tin phản hồi không hợp lệ.';
            $message_type = 'danger';
        } else {
            $stmt = $db->prepare('SELECT id, status FROM ' . $requests_table . ' WHERE id = :id LIMIT 1');
            $stmt->bindValue(':id', $request_id, PDO::PARAM_INT);
            $stmt->execute();
            $existing_request = $stmt->fetch();

            if (!$existing_request) {
                $message = 'Không tìm thấy yêu cầu cần cập nhật.';
                $message_type = 'danger';
            } elseif ((int) $existing_request['status'] !== 0) {
                $message = 'Yêu cầu này đã được xác nhận trước đó.';
                $message_type = 'warning';
            } else {
                $stmt = $db->prepare('UPDATE ' . $requests_table . '
                    SET status = 1, updated_at = :updated_at WHERE id = :id');
                $stmt->bindValue(':updated_at', NV_CURRENTTIME, PDO::PARAM_INT);
                $stmt->bindValue(':id', $request_id, PDO::PARAM_INT);
                $stmt->execute();

                $stmt = $db->prepare('INSERT INTO ' . $request_meta_table . ' (
                    request_id, preferred_location, branch_name, branch_address, estimate_cost, updated_at
                ) VALUES (
                    :request_id, \'\', \'\', :branch_address, :estimate_cost, :updated_at
                ) ON DUPLICATE KEY UPDATE branch_address = VALUES(branch_address),
                    estimate_cost = VALUES(estimate_cost), updated_at = VALUES(updated_at)');
                $stmt->bindValue(':request_id', $request_id, PDO::PARAM_INT);
                $stmt->bindValue(':branch_address', $branch_address, PDO::PARAM_STR);
                $stmt->bindValue(':estimate_cost', $estimate_cost, PDO::PARAM_INT);
                $stmt->bindValue(':updated_at', NV_CURRENTTIME, PDO::PARAM_INT);
                $stmt->execute();

                nv_redirect_location(str_replace('&amp;', '&', $base_url . '&saved=request'));
            }
        }
    } elseif ($action === 'add_history') {
        $warranty_id = $nv_Request->get_int('warranty_id', 'post', 0);
        $service_date = trim($nv_Request->get_string('service_date', 'post', ''));
        $service_center = trim($nv_Request->get_string('service_center', 'post', ''));
        $issue = trim($nv_Request->get_string('history_issue', 'post', ''));
        $resolution = trim($nv_Request->get_string('resolution', 'post', ''));
        $cost = $nv_Request->get_int('cost', 'post', -1);

        if ($warranty_id < 1 or !baohanh_valid_date($service_date) or $service_date > date('Y-m-d') or $service_center === ''
            or mb_strlen($service_center) > 255 or $issue === '' or mb_strlen($issue) > 2000
            or $resolution === '' or mb_strlen($resolution) > 2000 or $cost < 0) {
            $message = 'Vui lòng kiểm tra thông tin lịch sử sửa chữa.';
            $message_type = 'danger';
        } else {
            $stmt = $db->prepare('SELECT id FROM ' . $warranties_table . ' WHERE id = :id LIMIT 1');
            $stmt->bindValue(':id', $warranty_id, PDO::PARAM_INT);
            $stmt->execute();
            if (!$stmt->fetchColumn()) {
                $message = 'Không tìm thấy hồ sơ máy để thêm lịch sử.';
                $message_type = 'danger';
            } else {
                $stmt = $db->prepare('INSERT INTO ' . $history_table . ' (
                    warranty_id, service_date, service_center, issue, resolution, cost, created_at
                ) VALUES (
                    :warranty_id, :service_date, :service_center, :issue, :resolution, :cost, :created_at
                )');
                $stmt->bindValue(':warranty_id', $warranty_id, PDO::PARAM_INT);
                $stmt->bindValue(':service_date', $service_date, PDO::PARAM_STR);
                $stmt->bindValue(':service_center', $service_center, PDO::PARAM_STR);
                $stmt->bindValue(':issue', $issue, PDO::PARAM_STR);
                $stmt->bindValue(':resolution', $resolution, PDO::PARAM_STR);
                $stmt->bindValue(':cost', $cost, PDO::PARAM_INT);
                $stmt->bindValue(':created_at', NV_CURRENTTIME, PDO::PARAM_INT);
                $stmt->execute();
                nv_redirect_location(str_replace('&amp;', '&', $base_url . '&saved=history'));
            }
        }
    }
}

$saved = $nv_Request->get_title('saved', 'get', '');
if ($saved === 'warranty') {
    $message = 'Đã tạo hồ sơ bảo hành thủ công.';
} elseif ($saved === 'request') {
    $message = 'Đã xác nhận nhận hồ sơ; khách có thể mang máy đến địa chỉ đã gửi.';
} elseif ($saved === 'history') {
    $message = 'Đã thêm lịch sử bảo hành.';
}

$warranties = $db->query('SELECT id, machine_code, brand, model, customer_name, phone, purchase_date, warranty_months
    FROM ' . $warranties_table . ' ORDER BY id DESC LIMIT 100')->fetchAll();
$requests = $db->query('SELECT r.id, r.customer_name, r.phone, r.email, r.product_name, r.serial_number, r.issue,
        r.status, r.created_at, m.preferred_location, m.branch_address, m.estimate_cost
    FROM ' . $requests_table . ' r
    LEFT JOIN ' . $request_meta_table . ' m ON m.request_id = r.id
    ORDER BY r.id DESC LIMIT 300')->fetchAll();

$html = '<style>
.warranty-admin .warranty-record{border:1px solid #ddd;border-radius:6px;padding:14px;margin:12px 0;background:#fff}
.warranty-admin .warranty-record h4{margin-top:0}
.warranty-admin .warranty-history-form{border-top:1px solid #eee;margin-top:12px;padding-top:12px}
.warranty-admin .warranty-table td{vertical-align:middle}
.warranty-admin .warranty-history-details{min-width:240px}
.warranty-admin textarea{min-height:64px}
</style><div class="warranty-admin">';
if ($message !== '') {
    $html .= '<div class="alert alert-' . $escape($message_type) . '">' . $escape($message) . '</div>';
}

$html .= '<section class="warranty-record"><h3>Tạo hồ sơ bảo hành thủ công</h3>'
    . '<p>Nhập sản phẩm và mã máy/serial tại đây; không cần module bán hàng. Hạn bảo hành được tính từ ngày mua và số tháng.</p>'
    . '<form method="post" action="' . $base_url . '"><input type="hidden" name="checkss" value="' . $escape(NV_CHECK_SESSION) . '">'
    . '<input type="hidden" name="action" value="create_warranty">'
    . '<div class="row"><div class="col-sm-6 form-group"><label>Mã máy/serial *</label><input class="form-control" name="machine_code" maxlength="80" required></div>'
    . '<div class="col-sm-6 form-group"><label>Hãng *</label><input class="form-control" name="brand" maxlength="80" required></div></div>'
    . '<div class="form-group"><label>Tên máy/model *</label><input class="form-control" name="model" maxlength="255" required></div>'
    . '<div class="form-group"><label>Thông tin/cấu hình máy</label><textarea class="form-control" name="details" maxlength="2000"></textarea></div>'
    . '<div class="form-group"><label>Đường dẫn ảnh (https:// hoặc đường dẫn /uploads/...)</label><input class="form-control" name="image_url" maxlength="500"></div>'
    . '<div class="row"><div class="col-sm-6 form-group"><label>Chủ máy</label><input class="form-control" name="customer_name" maxlength="120"></div>'
    . '<div class="col-sm-6 form-group"><label>Số điện thoại</label><input class="form-control" name="phone" maxlength="20"></div></div>'
    . '<div class="row"><div class="col-sm-6 form-group"><label>Ngày mua *</label><input class="form-control" type="date" name="purchase_date" required></div>'
    . '<div class="col-sm-6 form-group"><label>Thời hạn bảo hành (tháng) *</label><input class="form-control" type="number" name="warranty_months" min="1" max="120" value="12" required></div></div>'
    . '<button class="btn btn-success" type="submit">Tạo hồ sơ</button></form></section>';

$html .= '<h3>Danh sách bảo hành (100 hồ sơ mới nhất)</h3>'
    . '<p class="help-block">Trạng thái được tính tự động theo ngày hiện tại khi mở trang. Yêu cầu chuyển sang “Đã hoàn tất” được ghi vào lịch sử tự động.</p>';
if (!$warranties) {
    $html .= '<p>Chưa có hồ sơ máy. Tạo hồ sơ ở biểu mẫu phía trên.</p>';
} else {
    $html .= '<div class="table-responsive"><table class="table table-striped table-bordered warranty-table">'
        . '<thead><tr><th>Mã máy</th><th>Hãng/model</th><th>Chủ máy</th><th>Ngày mua</th>'
        . '<th>Thời hạn</th><th>Hạn đến</th><th>Tình trạng</th><th>Lịch sử</th></tr></thead><tbody>';

    foreach ($warranties as $warranty) {
        $warranty_id = (int) $warranty['id'];
        $expiry_date = baohanh_expiry_date($warranty['purchase_date'], (int) $warranty['warranty_months']);
        $is_active = baohanh_is_warranty_active($warranty['purchase_date'], (int) $warranty['warranty_months']);
        $expiry_text = $expiry_date ? nv_date('d/m/Y', strtotime($expiry_date)) : 'Chưa xác định';
        $status_text = $expiry_date === null ? 'Chưa xác định' : ($is_active ? 'Còn hạn' : 'Hết hạn');
        $status_class = $expiry_date === null ? 'default' : ($is_active ? 'success' : 'danger');

        $history_stmt = $db->prepare('SELECT service_date, service_center, issue, resolution, cost FROM ' . $history_table . '
            WHERE warranty_id = :warranty_id ORDER BY service_date DESC, id DESC');
        $history_stmt->bindValue(':warranty_id', $warranty_id, PDO::PARAM_INT);
        $history_stmt->execute();
        $machine_history = $history_stmt->fetchAll();

        $html .= '<tr><td><strong>' . $escape($warranty['machine_code']) . '</strong></td>'
            . '<td>' . $escape($warranty['brand'] . ' ' . $warranty['model']) . '</td>'
            . '<td>' . $escape($warranty['customer_name'] ?: '—') . '<br>' . $escape($warranty['phone']) . '</td>'
            . '<td>' . $escape(nv_date('d/m/Y', strtotime($warranty['purchase_date']))) . '</td>'
            . '<td>' . (int) $warranty['warranty_months'] . ' tháng</td>'
            . '<td>' . $escape($expiry_text) . '</td>'
            . '<td><span class="label label-' . $status_class . '">' . $status_text . '</span></td>'
            . '<td class="warranty-history-details"><details><summary>Xem/thêm lịch sử</summary>';
        if ($machine_history) {
            $html .= '<h5>Lịch sử đã ghi nhận</h5><ul>';
            foreach ($machine_history as $entry) {
                $html .= '<li>' . $escape(nv_date('d/m/Y', strtotime($entry['service_date']))) . ' — ' . $escape($entry['service_center'])
                    . ': ' . $escape($entry['issue']) . ' / ' . $escape($entry['resolution'])
                    . ' (' . number_format((int) $entry['cost'], 0, ',', '.') . ' đ)</li>';
            }
            $html .= '</ul>';
        } else {
            $html .= '<p>Chưa có lịch sử bảo hành.</p>';
        }
        $html .= '<div class="warranty-history-form"><strong>Thêm lịch sử bảo hành/sửa chữa</strong>'
            . '<form method="post" action="' . $base_url . '"><input type="hidden" name="checkss" value="' . $escape(NV_CHECK_SESSION) . '">'
            . '<input type="hidden" name="action" value="add_history"><input type="hidden" name="warranty_id" value="' . $warranty_id . '">'
            . '<div class="form-group"><label>Ngày xử lý</label><input class="form-control" type="date" name="service_date" required></div>'
            . '<div class="form-group"><label>Cửa hàng/trung tâm</label><input class="form-control" name="service_center" maxlength="255" required></div>'
            . '<div class="form-group"><label>Tình trạng máy</label><textarea class="form-control" name="history_issue" maxlength="2000" required></textarea></div>'
            . '<div class="form-group"><label>Kết quả xử lý</label><textarea class="form-control" name="resolution" maxlength="2000" required></textarea></div>'
            . '<div class="form-group"><label>Chi phí (đ)</label><input class="form-control" type="number" name="cost" min="0" value="0" required></div>'
            . '<button class="btn btn-default btn-sm" type="submit">Lưu lịch sử</button></form></div>'
            . '</details></td></tr>';
    }

    $html .= '</tbody></table></div>';
}

$html .= '<h3>Yêu cầu từ khách hàng (300 yêu cầu mới nhất)</h3>';
foreach ($requests as $request) {
    $request_id = (int) $request['id'];
    $status = (int) $request['status'];
    $html .= '<section class="warranty-record"><h4>BH' . date('ym', (int) $request['created_at'])
        . str_pad((string) $request_id, 6, '0', STR_PAD_LEFT) . ' — ' . $escape($request['product_name']) . '</h4>'
        . '<div>Khách: ' . $escape($request['customer_name']) . ' · ' . $escape($request['phone'])
        . ($request['email'] !== '' ? ' · ' . $escape($request['email']) : '') . '</div>'
        . '<div>Mã máy: <strong>' . $escape($request['serial_number']) . '</strong></div>'
        . '<div>Khu vực khách chọn: ' . $escape($request['preferred_location'] ?: 'Chưa cung cấp') . '</div>'
        . '<div>Tình trạng/yêu cầu: ' . nl2br($escape($request['issue'])) . '</div>';
    if ($status === 0) {
        $html .= '<form method="post" action="' . $base_url . '"><input type="hidden" name="checkss" value="' . $escape(NV_CHECK_SESSION) . '">'
            . '<input type="hidden" name="action" value="confirm_request"><input type="hidden" name="request_id" value="' . $request_id . '">'
            . '<div class="form-group"><label>Địa chỉ cửa hàng gần nhất</label><input class="form-control" name="branch_address" maxlength="500" placeholder="Nhập địa chỉ khách có thể mang máy đến" value="' . $escape($request['branch_address']) . '" required></div>'
            . '<div class="form-group"><label>Chi phí dự kiến (đ; nhập 0 nếu miễn phí)</label><input class="form-control" type="number" min="0" name="estimate_cost" value="' . (int) $request['estimate_cost'] . '" required></div>'
            . '<button class="btn btn-primary" type="submit">Xác nhận đã nhận hồ sơ — khách có thể mang điện thoại đến từ lúc này</button></form>';
    } else {
        $html .= '<div class="alert alert-success"><strong>' . $escape(baohanh_status_label($status)) . '</strong>'
            . '<div>Địa chỉ cửa hàng gần nhất: ' . $escape($request['branch_address']) . '</div>'
            . '<div>Chi phí dự kiến: ' . number_format((int) $request['estimate_cost'], 0, ',', '.') . ' đ</div></div>';
    }
    $html .= '</section>';
}
if (!$requests) {
    $html .= '<p>Chưa có yêu cầu nào từ khách hàng.</p>';
}
$html .= '</div>';

include NV_ROOTDIR . '/includes/header.php';
echo nv_admin_theme($html);
include NV_ROOTDIR . '/includes/footer.php';
