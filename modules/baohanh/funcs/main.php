<?php

if (!defined('NV_IS_MOD_BAOHANH')) {
    die('Stop!!!');
}

$page_title = $module_info['custom_title'];
$key_words = $module_info['keywords'];
$requests_table = $db_config['prefix'] . '_' . NV_LANG_DATA . '_' . $module_data . '_requests';
$warranties_table = $db_config['prefix'] . '_' . NV_LANG_DATA . '_' . $module_data . '_warranties';
$request_meta_table = $db_config['prefix'] . '_' . NV_LANG_DATA . '_' . $module_data . '_request_meta';
$history_table = $db_config['prefix'] . '_' . NV_LANG_DATA . '_' . $module_data . '_history';
$checkss = $nv_Request->get_string('checkss', 'post', '');
$action = $nv_Request->get_string('action', 'post', '');
$live_request_id = 0;
$live_access_token = '';
$lookup_code = '';
$lookup_requested = false;
$warranty = false;
$warranty_expiry_date = null;
$warranty_active = false;
$history = [];
$requests = [];
$message = '';
$message_type = 'info';
$issue_categories = [
    'screen' => 'Màn hình',
    'battery' => 'Pin',
    'system' => 'Hệ thống',
    'other' => 'Khác'
];
$form = [
    'customer_name' => '',
    'phone' => '',
    'email' => '',
    'machine_code' => '',
    'product_name' => '',
    'preferred_location' => '',
    'issue_category' => '',
    'issue' => ''
];

$escape = function ($value) {
    return htmlspecialchars((string) $value, ENT_QUOTES, 'UTF-8');
};

if ($action === 'live_status') {
    $request_id = $nv_Request->get_int('request_id', 'post', 0);
    $access_token = $nv_Request->get_string('access_token', 'post', '');
    $session_token_hash = $request_id > 0
        ? $nv_Request->get_string('baohanh_live_token_hash_' . $request_id, 'session', '')
        : '';

    if (!hash_equals(NV_CHECK_SESSION, $checkss) or $request_id < 1
        or !preg_match('/^[a-f0-9]{64}$/D', $session_token_hash)
        or !hash_equals($session_token_hash, hash('sha256', $access_token))) {
        nv_jsonOutput([
            'status' => 'ERROR',
            'message' => 'Không thể xác thực yêu cầu cập nhật.'
        ]);
    }

    $stmt = $db->prepare('SELECT r.status, m.branch_address, m.estimate_cost
        FROM ' . $requests_table . ' r
        LEFT JOIN ' . $request_meta_table . ' m ON m.request_id = r.id
        WHERE r.id = :request_id LIMIT 1');
    $stmt->bindValue(':request_id', $request_id, PDO::PARAM_INT);
    $stmt->execute();
    $live_request = $stmt->fetch();
    if (!$live_request) {
        nv_jsonOutput([
            'status' => 'ERROR',
            'message' => 'Không tìm thấy yêu cầu bảo hành.'
        ]);
    }

    $live_status = (int) $live_request['status'];
    $live_ready = $live_status !== 0;
    nv_jsonOutput([
        'status' => 'OK',
        'ready' => $live_ready,
        'status_label' => baohanh_status_label($live_status),
        'branch_address' => (string) $live_request['branch_address'],
        'estimate_cost' => (int) $live_request['estimate_cost']
    ]);
}

if ($action === 'submit') {
    foreach ($form as $key => $unused) {
        $form[$key] = trim($nv_Request->get_string($key, 'post', ''));
    }
    $form['machine_code'] = strtoupper($form['machine_code']);
    $form['email'] = trim($nv_Request->get_string('email', 'post', ''));
    $lookup_code = $form['machine_code'];
    $lookup_requested = true;

    $submit_warranty = false;
    if (hash_equals(NV_CHECK_SESSION, $checkss) and baohanh_valid_code($form['machine_code'])) {
        $stmt = $db->prepare('SELECT purchase_date, warranty_months FROM ' . $warranties_table . '
            WHERE machine_code = :machine_code LIMIT 1');
        $stmt->bindValue(':machine_code', $form['machine_code'], PDO::PARAM_STR);
        $stmt->execute();
        $submit_warranty = $stmt->fetch();
    }

    if (!hash_equals(NV_CHECK_SESSION, $checkss)) {
        $message = 'Phiên gửi biểu mẫu không hợp lệ. Vui lòng tải lại trang và thử lại.';
        $message_type = 'danger';
    } elseif ($form['customer_name'] === '' or mb_strlen($form['customer_name']) > 120) {
        $message = 'Vui lòng nhập họ tên (tối đa 120 ký tự).';
        $message_type = 'danger';
    } elseif (!preg_match('/^[0-9+().\-\s]{8,20}$/D', $form['phone'])) {
        $message = 'Số điện thoại chưa đúng định dạng.';
        $message_type = 'danger';
    } elseif ($form['email'] !== '' and (mb_strlen($form['email']) > 120 or !filter_var($form['email'], FILTER_VALIDATE_EMAIL))) {
        $message = 'Email chưa đúng định dạng.';
        $message_type = 'danger';
    } elseif (!baohanh_valid_code($form['machine_code'])) {
        $message = 'Mã máy cần có từ 2 đến 80 ký tự gồm chữ, số hoặc dấu . _ / -.';
        $message_type = 'danger';
    } elseif (empty($submit_warranty)) {
        $message = 'Không tìm thấy hồ sơ bảo hành cho mã máy này nên chưa thể gửi yêu cầu.';
        $message_type = 'danger';
    } elseif (!baohanh_is_warranty_active($submit_warranty['purchase_date'], (int) $submit_warranty['warranty_months'])) {
        $message = 'Máy đã hết hạn bảo hành, không thể gửi yêu cầu bảo hành.';
        $message_type = 'danger';
    } elseif ($form['product_name'] === '' or mb_strlen($form['product_name']) > 255) {
        $message = 'Vui lòng nhập tên máy (tối đa 255 ký tự).';
        $message_type = 'danger';
    } elseif ($form['preferred_location'] === '' or mb_strlen($form['preferred_location']) > 255) {
        $message = 'Vui lòng cho biết khu vực hoặc cửa hàng thuận tiện.';
        $message_type = 'danger';
    } elseif (!isset($issue_categories[$form['issue_category']])) {
        $message = 'Vui lòng chọn loại lỗi của máy.';
        $message_type = 'danger';
    } elseif ($form['issue'] === '' or mb_strlen($form['issue']) > 2000) {
        $message = 'Vui lòng mô tả tình trạng máy (tối đa 2000 ký tự).';
        $message_type = 'danger';
    } else {
        $issue_description = '[' . $issue_categories[$form['issue_category']] . '] ' . $form['issue'];
        $stmt = $db->prepare('INSERT INTO ' . $requests_table . ' (
            customer_name, phone, email, product_name, serial_number, purchase_date, issue, created_at, updated_at
        ) VALUES (
            :customer_name, :phone, :email, :product_name, :serial_number, NULL, :issue, :created_at, :updated_at
        )');
        $stmt->bindValue(':customer_name', $form['customer_name'], PDO::PARAM_STR);
        $stmt->bindValue(':phone', $form['phone'], PDO::PARAM_STR);
        $stmt->bindValue(':email', $form['email'], PDO::PARAM_STR);
        $stmt->bindValue(':product_name', $form['product_name'], PDO::PARAM_STR);
        $stmt->bindValue(':serial_number', $form['machine_code'], PDO::PARAM_STR);
        $stmt->bindValue(':issue', $issue_description, PDO::PARAM_STR);
        $stmt->bindValue(':created_at', NV_CURRENTTIME, PDO::PARAM_INT);
        $stmt->bindValue(':updated_at', NV_CURRENTTIME, PDO::PARAM_INT);
        $stmt->execute();

        $request_id = (int) $db->lastInsertId();
        $meta_stmt = $db->prepare('INSERT INTO ' . $request_meta_table . ' (request_id, preferred_location, updated_at)
            VALUES (:request_id, :preferred_location, :updated_at)');
        $meta_stmt->bindValue(':request_id', $request_id, PDO::PARAM_INT);
        $meta_stmt->bindValue(':preferred_location', $form['preferred_location'], PDO::PARAM_STR);
        $meta_stmt->bindValue(':updated_at', NV_CURRENTTIME, PDO::PARAM_INT);
        $meta_stmt->execute();

        $live_request_id = $request_id;
        $live_access_token = bin2hex(random_bytes(32));
        $nv_Request->set_Session('baohanh_live_token_hash_' . $live_request_id, hash('sha256', $live_access_token));
        $message = 'Đã gửi yêu cầu. Mã hồ sơ BH' . date('ym') . str_pad((string) $request_id, 6, '0', STR_PAD_LEFT)
            . '. Phản hồi sẽ tự hiển thị trên trang này nếu bạn vẫn đang mở; bạn cũng có thể tra cứu lại bằng mã máy.';
        $message_type = 'success';
    }
} elseif ($action === 'lookup') {
    $lookup_code = strtoupper(trim($nv_Request->get_string('machine_code', 'post', '')));
    $lookup_requested = true;

    if (!hash_equals(NV_CHECK_SESSION, $checkss)) {
        $message = 'Phiên tra cứu không hợp lệ. Vui lòng tải lại trang và thử lại.';
        $message_type = 'danger';
    } elseif (!baohanh_valid_code($lookup_code)) {
        $message = 'Vui lòng nhập mã máy hợp lệ.';
        $message_type = 'danger';
    }
}

if ($lookup_requested and baohanh_valid_code($lookup_code)) {
    $stmt = $db->prepare('SELECT id, machine_code, brand, model, details, image_url, purchase_date, warranty_months
        FROM ' . $warranties_table . ' WHERE machine_code = :machine_code LIMIT 1');
    $stmt->bindValue(':machine_code', $lookup_code, PDO::PARAM_STR);
    $stmt->execute();
    $warranty = $stmt->fetch();

    if (!empty($warranty)) {
        $warranty_expiry_date = baohanh_expiry_date($warranty['purchase_date'], (int) $warranty['warranty_months']);
        $warranty_active = baohanh_is_warranty_active($warranty['purchase_date'], (int) $warranty['warranty_months']);
        $stmt = $db->prepare('SELECT service_date, service_center, issue, resolution, cost
            FROM ' . $history_table . ' WHERE warranty_id = :warranty_id ORDER BY service_date DESC, id DESC');
        $stmt->bindValue(':warranty_id', (int) $warranty['id'], PDO::PARAM_INT);
        $stmt->execute();
        $history = $stmt->fetchAll();
    }

    $stmt = $db->prepare('SELECT r.id, r.product_name, r.status, r.created_at,
            m.preferred_location, m.branch_address, m.estimate_cost
        FROM ' . $requests_table . ' r
        LEFT JOIN ' . $request_meta_table . ' m ON m.request_id = r.id
        WHERE r.serial_number = :machine_code
        ORDER BY r.id DESC LIMIT 20');
    $stmt->bindValue(':machine_code', $lookup_code, PDO::PARAM_STR);
    $stmt->execute();
    $requests = $stmt->fetchAll();

    if (empty($warranty) and empty($requests) and $message === '') {
        $message = 'Chưa tìm thấy hồ sơ bảo hành cho mã máy này. Vui lòng kiểm tra lại mã hoặc liên hệ cửa hàng.';
        $message_type = 'warning';
    }
}

$base_url = NV_BASE_SITEURL . 'index.php?' . NV_LANG_VARIABLE . '=' . NV_LANG_DATA . '&amp;' . NV_NAME_VARIABLE . '=' . $module_name;
$contents = '<div class="warranty-module"><style>
.warranty-module{max-width:1000px;margin:0 auto}
.warranty-module .warranty-search{padding:24px;border-radius:10px;background:#f4f8fc;border:1px solid #dce7f1}
.warranty-module .warranty-search form{display:flex;gap:10px}
.warranty-module .warranty-search input{flex:1;min-width:0;height:46px}
.warranty-module .policy-grid{display:grid;grid-template-columns:repeat(auto-fit,minmax(190px,1fr));gap:14px;margin:18px 0 26px}
.warranty-module .policy-card,.warranty-module .warranty-panel{border:1px solid #e2e5e9;border-radius:8px;padding:16px;background:#fff}
.warranty-module .policy-card .policy-icon{font-size:27px;color:#1769aa;margin-bottom:8px}
.warranty-module .policy-card h3{font-size:16px;margin:4px 0 8px}
.warranty-module .warranty-panel{margin:18px 0}
.warranty-module .warranty-panel h2{margin-top:0}
.warranty-module .machine-summary{display:flex;gap:20px;align-items:flex-start}
.warranty-module .machine-summary img{max-width:200px;max-height:180px;object-fit:contain}
.warranty-module .history-row,.warranty-module .request-row{border-top:1px solid #eee;padding:13px 0}
.warranty-module .warranty-help{color:#666;font-size:13px}
.warranty-module .warranty-state{font-weight:bold}
@media(max-width:600px){.warranty-module .warranty-search form,.warranty-module .machine-summary{display:block}.warranty-module .warranty-search button{margin-top:8px}}
</style>';

$contents .= '<h1>Bảo Hành</h1>'
    . '<div class="warranty-search"><h2>Tra cứu bảo hành</h2>'
    . '<p>Nhập mã máy/serial trên tem sản phẩm hoặc phiếu mua hàng.</p>'
    . '<form method="post" action="' . $base_url . '">'
    . '<input type="hidden" name="checkss" value="' . $escape(NV_CHECK_SESSION) . '">'
    . '<input type="hidden" name="action" value="lookup">'
    . '<input class="form-control" name="machine_code" maxlength="80" aria-label="Mã máy" placeholder="Ví dụ: LAPTOP-ABC123" required value="' . $escape($lookup_code) . '">'
    . '<button class="btn btn-primary" type="submit">Tra cứu</button></form></div>';

$contents .= '<div class="policy-grid">'
    . '<div class="policy-card"><div class="policy-icon fa fa-shield" aria-hidden="true"></div><h3>Kiểm tra bảo hành</h3><p>Tra cứu thời hạn theo mã máy đã được cửa hàng đăng ký.</p></div>'
    . '<div class="policy-card"><div class="policy-icon fa fa-file-text-o" aria-hidden="true"></div><h3>Tiếp nhận yêu cầu</h3><p>Gửi mô tả lỗi và khu vực thuận tiện để cửa hàng hỗ trợ.</p></div>'
    . '<div class="policy-card"><div class="policy-icon fa fa-wrench" aria-hidden="true"></div><h3>Minh bạch xử lý</h3><p>Xem lịch sử sửa chữa, trạng thái và chi phí dự kiến sau khi xác nhận.</p></div>'
    . '<div class="policy-card"><div class="policy-icon fa fa-map-marker" aria-hidden="true"></div><h3>Hỗ trợ tại cửa hàng</h3><p>Nhân viên sẽ hướng dẫn địa chỉ tiếp nhận phù hợp với khu vực của bạn.</p></div>'
    . '</div>';

if ($message !== '') {
    $contents .= '<div class="alert alert-' . $escape($message_type) . '">' . $escape($message) . '</div>';
}

if ($live_request_id > 0) {
    $contents .= '<div id="warranty-live-response" class="alert alert-info" role="status" aria-live="polite">'
        . '<strong>Đang chờ admin xác nhận...</strong><div data-live-address></div>'
        . '<div data-live-cost></div><div data-live-error></div></div>';
}

if ($lookup_requested and baohanh_valid_code($lookup_code)) {
    $contents .= '<div class="warranty-panel"><h2>Kết quả tra cứu: ' . $escape($lookup_code) . '</h2>';
    if (!empty($warranty)) {
        $expiry_date = $warranty_expiry_date;
        $is_active = $warranty_active;
        $image_url = (string) $warranty['image_url'];
        $image_allowed = preg_match('#^https://#i', $image_url) === 1
            || (isset($image_url[0]) and $image_url[0] === '/' and strpos($image_url, '//') !== 0 and strpos($image_url, '..') === false);

        $contents .= '<div class="machine-summary">';
        if ($image_allowed and $image_url !== '') {
            $contents .= '<img src="' . $escape($image_url) . '" alt="' . $escape($warranty['model']) . '">';
        }
        $contents .= '<div><h3>' . $escape(trim($warranty['brand'] . ' ' . $warranty['model'])) . '</h3>'
            . '<div>Mã máy: <strong>' . $escape($warranty['machine_code']) . '</strong></div>'
            . '<div>Ngày mua: ' . $escape(nv_date('d/m/Y', strtotime($warranty['purchase_date']))) . '</div>'
            . '<div>Thời hạn: ' . (int) $warranty['warranty_months'] . ' tháng</div>'
            . '<div>Hạn bảo hành đến: <strong>' . $escape($expiry_date ? nv_date('d/m/Y', strtotime($expiry_date)) : 'Chưa xác định') . '</strong></div>'
            . '<div class="warranty-state">Tình trạng: <span class="label label-' . ($is_active ? 'success' : 'danger') . '">'
            . ($is_active ? 'Còn bảo hành' : 'Đã hết hạn') . '</span></div>';
        if ($warranty['details'] !== '') {
            $contents .= '<p>' . nl2br($escape($warranty['details'])) . '</p>';
        }
        $contents .= '</div></div>';

        $contents .= '<h3>Lịch sử bảo hành</h3>';
        if (empty($history)) {
            $contents .= '<p>Chưa có lịch sử sửa chữa/bảo hành được ghi nhận.</p>';
        } else {
            foreach ($history as $item) {
                $contents .= '<div class="history-row"><strong>' . $escape(nv_date('d/m/Y', strtotime($item['service_date']))) . ' — ' . $escape($item['service_center']) . '</strong>'
                    . '<div>Tình trạng: ' . $escape($item['issue']) . '</div>'
                    . '<div>Đã xử lý: ' . $escape($item['resolution']) . '</div>'
                    . '<div>Chi phí: ' . number_format((int) $item['cost'], 0, ',', '.') . ' đ</div></div>';
            }
        }
    } else {
        $contents .= '<p>Chưa tìm thấy hồ sơ bảo hành cho mã máy này. Vui lòng kiểm tra lại mã hoặc liên hệ cửa hàng.</p>';
    }

    if (!empty($requests)) {
        $contents .= '<h3>Yêu cầu gần đây</h3>';
        foreach ($requests as $request) {
            $status_id = (int) $request['id'] === $live_request_id ? ' id="baohanh-request-status-' . $live_request_id . '"' : '';
            $contents .= '<div class="request-row"><strong' . $status_id . '>' . $escape(baohanh_status_label($request['status'])) . '</strong>'
                . '<div>Mã hồ sơ: BH' . date('ym', (int) $request['created_at']) . str_pad((string) $request['id'], 6, '0', STR_PAD_LEFT) . '</div>'
                . '<div>Gửi ngày: ' . $escape(nv_date('d/m/Y', (int) $request['created_at'])) . '</div>';
            if (!empty($request['branch_address'])) {
                $contents .= '<div>Địa chỉ cửa hàng gần nhất: ' . $escape($request['branch_address']) . '</div>';
            }
            if ((int) $request['status'] === 1) {
                $cost_text = (int) $request['estimate_cost'] > 0
                    ? number_format((int) $request['estimate_cost'], 0, ',', '.') . ' đ'
                    : '0 đ (miễn phí theo xác nhận của cửa hàng)';
                $contents .= '<div>Chi phí dự kiến: <strong>' . $escape($cost_text) . '</strong></div>';
            } elseif ((int) $request['estimate_cost'] > 0) {
                $contents .= '<div>Chi phí dự kiến: <strong>' . number_format((int) $request['estimate_cost'], 0, ',', '.') . ' đ</strong></div>';
            }
            $contents .= '</div>';
        }
    }
    $contents .= '</div>';
}

if ($lookup_requested and !empty($warranty) and $warranty_active) {
    $contents .= '<div class="warranty-panel"><h2>Gửi yêu cầu bảo hành/sửa chữa</h2>'
        . '<p class="warranty-help">Sau khi gửi, cửa hàng sẽ kiểm tra và cập nhật trạng thái, địa chỉ tiếp nhận cùng chi phí dự kiến tại kết quả tra cứu.</p>'
        . '<form method="post" action="' . $base_url . '">'
        . '<input type="hidden" name="checkss" value="' . $escape(NV_CHECK_SESSION) . '">'
        . '<input type="hidden" name="action" value="submit">'
        . '<div class="form-group"><label for="customer_name">Họ tên</label><input class="form-control" id="customer_name" name="customer_name" maxlength="120" required value="' . $escape($form['customer_name']) . '"></div>'
        . '<div class="form-group"><label for="phone">Số điện thoại liên hệ</label><input class="form-control" id="phone" name="phone" maxlength="20" required value="' . $escape($form['phone']) . '"></div>'
        . '<div class="form-group"><label for="email">Email (không bắt buộc)</label><input class="form-control" id="email" name="email" type="email" maxlength="120" value="' . $escape($form['email']) . '"></div>'
        . '<div class="form-group"><label for="machine_code">Mã máy/serial</label><input class="form-control" id="machine_code" name="machine_code" maxlength="80" required value="' . $escape($form['machine_code'] ?: $lookup_code) . '"></div>'
        . '<div class="form-group"><label for="product_name">Tên máy</label><input class="form-control" id="product_name" name="product_name" maxlength="255" required value="' . $escape($form['product_name'] ?: trim($warranty['brand'] . ' ' . $warranty['model'])) . '"></div>'
        . '<div class="form-group"><label for="preferred_location">Khu vực/cửa hàng thuận tiện (nơi bạn ở hoặc muốn mang máy tới)</label><input class="form-control" id="preferred_location" name="preferred_location" maxlength="255" placeholder="Quận/huyện, tỉnh/thành hoặc cửa hàng mong muốn" required value="' . $escape($form['preferred_location']) . '"></div>'
        . '<div class="form-group"><label for="issue_category">Loại lỗi thường gặp</label><select class="form-control" id="issue_category" name="issue_category" required>'
        . '<option value="">-- Chọn loại lỗi --</option>';
    foreach ($issue_categories as $category_value => $category_label) {
        $contents .= '<option value="' . $escape($category_value) . '"' . ($form['issue_category'] === $category_value ? ' selected' : '') . '>'
            . $escape($category_label) . '</option>';
    }
    $contents .= '</select></div>'
        . '<div class="form-group"><label for="issue">Mô tả chi tiết tình trạng máy và yêu cầu</label><textarea class="form-control" id="issue" name="issue" maxlength="2000" rows="4" required>' . $escape($form['issue']) . '</textarea></div>'
        . '<button class="btn btn-success" type="submit">Gửi yêu cầu</button></form></div>';
}
$contents .= '</div>';

if ($live_request_id > 0) {
    $live_config = json_encode([
        'endpoint' => NV_BASE_SITEURL . 'index.php',
        'languageVariable' => NV_LANG_VARIABLE,
        'language' => NV_LANG_DATA,
        'moduleVariable' => NV_NAME_VARIABLE,
        'module' => $module_name,
        'requestId' => $live_request_id,
        'accessToken' => $live_access_token,
        'checkss' => NV_CHECK_SESSION
    ], JSON_HEX_TAG | JSON_HEX_AMP | JSON_HEX_APOS | JSON_HEX_QUOT);
    $contents .= '<script>(function(){var config=' . $live_config . ';var panel=document.getElementById("warranty-live-response");'
        . 'if(!panel){return;}var timer;var form=new URLSearchParams();'
        . 'form.append(config.languageVariable,config.language);form.append(config.moduleVariable,config.module);'
        . 'form.append("action","live_status");form.append("request_id",config.requestId);'
        . 'form.append("access_token",config.accessToken);form.append("checkss",config.checkss);'
        . 'function poll(){fetch(config.endpoint,{method:"POST",credentials:"same-origin",'
        . 'headers:{"Content-Type":"application/x-www-form-urlencoded; charset=UTF-8"},body:form.toString()})'
        . '.then(function(response){if(!response.ok){throw new Error("HTTP "+response.status);}return response.json();})'
        . '.then(function(data){if(data.status!=="OK"){throw new Error(data.message||"Không lấy được phản hồi.");}'
        . 'var statusNode=document.getElementById("baohanh-request-status-"+config.requestId);'
        . 'if(statusNode){statusNode.textContent=data.status_label;}'
        . 'panel.querySelector("strong").textContent=data.ready?data.status_label:"Yêu cầu đã được tiếp nhận, đang chờ admin xác nhận.";'
        . 'panel.querySelector("[data-live-address]").textContent=data.branch_address?"Địa chỉ cửa hàng gần nhất: "+data.branch_address:"";'
        . 'panel.querySelector("[data-live-cost]").textContent=data.ready?"Chi phí dự kiến: "+new Intl.NumberFormat("vi-VN").format(data.estimate_cost)+" đ":"";'
        . 'panel.querySelector("[data-live-error]").textContent="";'
        . 'panel.className=data.ready?"alert alert-success":"alert alert-info";'
        . 'if(data.ready){window.clearInterval(timer);}})'
        . '.catch(function(error){panel.querySelector("[data-live-error]").textContent="Chưa cập nhật được phản hồi; trang sẽ tự thử lại. "+error.message;});}'
        . 'timer=window.setInterval(poll,5000);poll();})();</script>';
}

include NV_ROOTDIR . '/includes/header.php';
echo nv_site_theme($contents);
include NV_ROOTDIR . '/includes/footer.php';
