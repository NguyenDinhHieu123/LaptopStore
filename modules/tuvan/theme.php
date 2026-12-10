<?php

/**
 * Module Tu van mua hang (tuvan) - giao dien phia khach
 *
 * Giao dien duoc dung truc tiep bang PHP (khong qua file .tpl) de khong phu thuoc may xu ly mau cua phien ban NukeViet.
 * Co the chep file nay sang themes/<ten giao dien>/modules/tuvan/theme.php de tuy bien rieng cho giao dien do.
 */
if (!defined('NV_IS_MOD_TUVAN')) {
    die('Stop!!!');
}

function tuvan_h($s)
{
    return htmlspecialchars((string) $s, ENT_QUOTES, 'UTF-8');
}

/**
 * Cau tom tat "he thong hieu" tu cau khach nhap
 */
function tuvan_understood($crit)
{
    $profiles = tuvan_profiles();
    $prioLabel = [
        'nhe' => 'máy nhẹ', 'pin' => 'pin lâu', 'man_hinh_dep' => 'màn hình đẹp', 'ram' => 'RAM nhiều / đa nhiệm',
        'ban_phim' => 'bàn phím tốt', 'ben' => 'dùng bền nhiều năm', 'top' => 'cấu hình cao nhất', 'cheap' => 'giá rẻ'
    ];
    $parts = [];

    if (!empty($crit['purposes'])) {
        $list = [];
        foreach ($crit['purposes'] as $k => $w) {
            $list[] = $profiles[$k]['label'] . ($w < 1 ? ' (phụ)' : '');
        }
        $parts[] = ['Mục đích', implode(', ', $list)];
    }

    $b = $crit['budget'];
    switch ($b['mode']) {
        case 'range':
            $parts[] = ['Ngân sách', tuvan_fmt_money($b['min']) . ' đến ' . tuvan_fmt_money($b['max'])];
            break;
        case 'min':
            $parts[] = ['Ngân sách', 'từ ' . tuvan_fmt_money($b['min']) . ' trở lên'];
            break;
        case 'unlimited':
            $parts[] = ['Ngân sách', 'không giới hạn'];
            break;
        case 'max_hard':
            $parts[] = ['Ngân sách', 'tối đa ' . tuvan_fmt_money($b['max'])];
            break;
        case 'approx':
            $parts[] = ['Ngân sách', 'khoảng ' . tuvan_fmt_money($b['max'])];
            break;
        case 'max':
            $parts[] = ['Ngân sách', tuvan_fmt_money($b['max'])];
            break;
    }

    if (!empty($crit['priorities'])) {
        $list = [];
        foreach ($crit['priorities'] as $k) {
            $list[] = $prioLabel[$k];
        }
        $parts[] = ['Ưu tiên', implode(', ', $list)];
    }
    if ($crit['max_weight'] !== null) {
        $parts[] = ['Cân nặng', 'dưới ' . tuvan_fmt_kg($crit['max_weight'])];
    }
    if ($crit['screen_inch'] !== null) {
        $parts[] = ['Màn hình', $crit['screen_inch'] . ' inch'];
    }
    if ($crit['require_2in1']) {
        $parts[] = ['Kiểu máy', '2 trong 1, cảm ứng'];
    }
    if (!empty($crit['prefer_brands']) or !empty($crit['prefer_lines'])) {
        $parts[] = ['Thích', implode(', ', array_merge($crit['prefer_brands'], $crit['prefer_lines']))];
    }
    if (!empty($crit['exclude_brands'])) {
        $parts[] = ['Không lấy hãng', implode(', ', $crit['exclude_brands'])];
    }
    return $parts;
}

/**
 * Trang tu van
 *
 * @param string     $q           cau khach nhap
 * @param array|null $crit        tieu chi da trich xuat (null neu chua nhap)
 * @param array|null $result      ket qua ['items' => [...], 'notes' => [...]]
 * @param string     $form_action dia chi gui form
 */
function nv_theme_tuvan_main($q, $crit, $result, $form_action)
{
    $examples = [
        'Mình là sinh viên, cần máy nhẹ pin trâu đi học cả ngày, dưới 20 triệu',
        'can laptop choi game dc, ngan sach khoang 20tr',
        'Mình làm thiết kế đồ hoạ, dùng Photoshop với Premiere, ngân sách 35 củ',
        'Tui là lập trình viên backend, cần gõ phím sướng, tầm 20tr, ưu tiên ThinkPad'
    ];

    $html = '<div class="tuvan-box">';
    $html .= '<style>
        .tuvan-box .tuvan-form textarea{width:100%;min-height:90px;resize:vertical}
        .tuvan-box .tuvan-ex a{display:inline-block;margin:4px 6px 0 0;padding:3px 10px;border:1px solid #ccc;border-radius:14px;font-size:12px;color:#333;text-decoration:none;cursor:pointer}
        .tuvan-box .tuvan-ex a:hover{background:#f2f2f2}
        .tuvan-box .tuvan-know{background:#f6f8fa;border:1px solid #e1e4e8;border-radius:4px;padding:8px 12px;margin:12px 0}
        .tuvan-box .tuvan-card{display:flex;gap:14px;border:1px solid #ddd;border-radius:4px;padding:12px;margin-bottom:12px;background:#fff}
        .tuvan-box .tuvan-img{flex:0 0 120px;text-align:center}
        .tuvan-box .tuvan-img img{max-width:120px;max-height:100px}
        .tuvan-box .tuvan-noimg{display:block;width:120px;height:90px;line-height:90px;background:#f0f0f0;color:#999;font-size:12px}
        .tuvan-box .tuvan-body{flex:1;min-width:0}
        .tuvan-box .tuvan-rank{font-weight:bold;color:#c00}
        .tuvan-box .tuvan-bar{height:10px;background:#eee;border-radius:5px;overflow:hidden;max-width:280px;display:inline-block;width:200px;vertical-align:middle}
        .tuvan-box .tuvan-bar span{display:block;height:100%;background:#2e9e5b}
        .tuvan-box .tuvan-price{color:#c00;font-weight:bold}
        .tuvan-box ul.tuvan-why{margin:6px 0 0;padding-left:18px}
        .tuvan-box ul.tuvan-why li.warn{color:#b26a00}
        @media (max-width:600px){.tuvan-box .tuvan-card{flex-direction:column}}
    </style>';

    $html .= '<form id="tuvan-form" class="tuvan-form" method="post" action="' . $form_action . '">';
$html .= '<label for="tuvan-q"><strong>Bạn có nhu cầu mua máy như thế nào?</strong><br>(Bạn cần laptop để làm gì? Ngân sách bao nhiêu? Thông số như thế nào?)</label>';
    $html .= '<textarea id="tuvan-q" name="q" maxlength="500" class="form-control" placeholder="Ví dụ: mình là sinh viên, hay học online, cần máy nhẹ pin trâu tầm 15 triệu, thỉnh thoảng chơi game nhẹ">' . tuvan_h($q) . '</textarea>';
    $html .= '<p style="margin-top:8px"><button type="submit" class="btn btn-primary">Tư vấn cho tôi</button></p>';
    $html .= '<div class="tuvan-ex">Câu hỏi gợi ý: ';
    foreach ($examples as $ex) {
        $html .= '<a onclick="document.getElementById(\'tuvan-q\').value=this.getAttribute(\'data-q\');document.getElementById(\'tuvan-q\').focus()" data-q="' . tuvan_h($ex) . '">' . tuvan_h($ex) . '</a>';
    }
    $html .= '</div></form>';

    $html .= '<div id="tuvan-result">';
    if ($crit !== null and $result !== null) {
        $html .= nv_theme_tuvan_results($crit, $result);
    }
    $html .= '</div>';
    $html .= tuvan_js($form_action);
    $html .= '</div>';
    return $html;
}

/**
 * Phan ket qua (dung chung cho tai trang thuong va tai bang AJAX)
 */
function nv_theme_tuvan_results($crit, $result)
{
    $html = '';
    // Phan "he thong hieu"
    $know = tuvan_understood($crit);
    $html .= '<div class="tuvan-know"><strong>Mình hiểu nhu cầu của bạn như sau:</strong>';
    if (empty($know)) {
        $html .= ' chưa tìm thấy thông tin cụ thể (mục đích, ngân sách...).';
    } else {
        $html .= '<ul style="margin:6px 0 0;padding-left:18px">';
        foreach ($know as $row) {
            $html .= '<li>' . tuvan_h($row[0]) . ': <strong>' . tuvan_h($row[1]) . '</strong></li>';
        }
        $html .= '</ul>';
    }
    $html .= '</div>';

    foreach ($result['notes'] as $note) {
        $html .= '<div class="alert alert-info" role="alert">' . tuvan_h($note) . '</div>';
    }

    if (empty($result['items'])) {
        $html .= '<p>Hiện chưa có máy phù hợp trong cửa hàng.</p>';
    } else {
        $html .= '<h3>Máy phù hợp nhất với bạn</h3>';
        foreach ($result['items'] as $i => $it) {
            $p = $it['product'];
            $img = tuvan_product_image($p);
            $html .= '<div class="tuvan-card">';
            $html .= '<div class="tuvan-img">' . ($img !== '' ? '<img src="' . tuvan_h($img) . '" alt="' . tuvan_h($p['title']) . '">' : '<span class="tuvan-noimg">Chưa có ảnh</span>') . '</div>';
            $html .= '<div class="tuvan-body">';
            $html .= '<div><span class="tuvan-rank">#' . ($i + 1) . '</span> <a href="' . tuvan_h(tuvan_product_url($p)) . '"><strong>' . tuvan_h($p['title']) . '</strong></a></div>';
            $html .= '<div class="tuvan-price">' . tuvan_h(tuvan_fmt_money($p['price'])) . '</div>';
            if (!$crit['vague']) {
                $html .= '<div>Độ phù hợp: <span class="tuvan-bar"><span style="width:' . (int) $it['score'] . '%"></span></span> <strong>' . (int) $it['score'] . '%</strong></div>';
            }
            $html .= '<div style="font-size:12px;color:#666;margin-top:4px">' . tuvan_h($p['cpu_name']) . ' · RAM ' . (int) $p['ram_gb'] . 'GB · SSD ' . (int) $p['ssd_gb'] . 'GB · ' . tuvan_h($p['gpu_name']) . ' · ' . tuvan_h($p['screen_inch']) . ' inch · ' . tuvan_h(tuvan_fmt_kg($p['weight_kg'])) . '</div>';
            if (!empty($it['reasons']) or !empty($it['warnings'])) {
                $html .= '<ul class="tuvan-why">';
                foreach ($it['reasons'] as $r) {
                    $html .= '<li>' . tuvan_h($r) . '</li>';
                }
                foreach ($it['warnings'] as $w) {
                    $html .= '<li class="warn">' . tuvan_h($w) . '</li>';
                }
                $html .= '</ul>';
            }
            $html .= '<div class="tuvan-act">'
                . '<button type="button" class="btn btn-default btn-sm" data-act="view" data-href="' . tuvan_h(tuvan_product_url($p)) . '">Xem chi tiết</button> '
                . '<button type="button" class="btn btn-danger btn-sm" data-act="cart" data-id="' . (int) $p['id'] . '">Thêm vào giỏ hàng</button> '
               
                . '<span class="tuvan-msg" id="tuvan-msg-' . (int) $p['id'] . '"></span></div>';
            $html .= '</div></div>';
        }
        $html .= '<p style="font-size:12px;color:#777">Độ phù hợp là điểm tham khảo tính theo thông số máy, mục đích và ngân sách bạn nêu. Trọng số do cửa hàng đặt ra.</p>';
    }
    return $html;
}

/**
 * Ma JS: gui form bang AJAX, nut Dat hang / So sanh goi sang module Shops
 */
function tuvan_js($form_action)
{
    // Tach "index.php" va phan tham so de bo loc viet lai URL (rewrite) cua NukeViet khong tu doi chuoi nay thanh /vi/shops/
    $cfg = json_encode([
        'idx' => NV_BASE_SITEURL . 'index.php',
        'q' => NV_LANG_VARIABLE . '=' . NV_LANG_DATA . '&' . NV_NAME_VARIABLE . '=' . TUVAN_SHOPS_MODULE
    ], JSON_UNESCAPED_SLASHES);
    return '<style>
        .tuvan-box .tuvan-act{margin-top:8px}
        .tuvan-box .tuvan-msg{margin-left:8px;font-size:13px}
        .tuvan-box .tuvan-msg.ok{color:#2e9e5b}.tuvan-box .tuvan-msg.err{color:#c00}
        .tuvan-box .tuvan-loading{padding:14px;color:#666}
    </style><script>
    (function(){
        var C = ' . $cfg . ';
        var f = document.getElementById("tuvan-form"), box = document.getElementById("tuvan-result");
        if (!f || !box || !window.fetch) { return; }
        function U(op, extra) { return C.idx + "?" + C.q + "&op=" + op + (extra || ""); }

        f.addEventListener("submit", function(e){
            var q = document.getElementById("tuvan-q").value.trim();
            if (q === "") { return; }
            e.preventDefault();
            var btn = f.querySelector("button[type=submit]");
            btn.disabled = true;
            box.innerHTML = "<div class=\"tuvan-loading\">Đang phân tích nhu cầu của bạn...</div>";
            var body = new URLSearchParams();
            body.set("q", q); body.set("ajax", "1");
            fetch(f.getAttribute("action"), {method: "POST", body: body, credentials: "same-origin"})
                .then(function(r){ if (!r.ok) { throw new Error("http"); } return r.text(); })
                .then(function(h){ box.innerHTML = h; box.scrollIntoView({behavior: "smooth", block: "start"}); })
                .catch(function(){ f.submit(); })
                .then(function(){ btn.disabled = false; });
        });

        function say(id, text, ok) {
            var m = document.getElementById("tuvan-msg-" + id);
            if (m) { m.className = "tuvan-msg " + (ok ? "ok" : "err"); m.innerHTML = text; }
        }

        box.addEventListener("click", function(e){
            var t = e.target.closest("[data-act]");
            if (!t) { return; }
            var id = t.getAttribute("data-id"), act = t.getAttribute("data-act"), nc = "&nocache=" + Date.now();
            if (act === "view") { window.location.href = t.getAttribute("data-href"); return; }
            if (act === "cart") {
                t.disabled = true;
                var curl = U("setcart", "&id=" + id + nc);
                fetch(curl, {credentials: "same-origin"})
                    .then(function(r){ if (!r.ok) { throw new Error("HTTP " + r.status); } return r.text(); })
                    .then(function(txt){
                        var ok = txt.indexOf("OK_") === 0;
                        var msg = txt.replace(/^(OK|ERR)_/, "").replace(/#@#/g, "_").replace(/<[^>]*>/g, "");
                        say(id, (ok ? "✓ " : "") + msg + (ok ? " <a href=\"" + U("cart") + "\">Xem giỏ hàng</a>" : ""), ok);
                    })
                    .catch(function(err){ say(id, "Không thêm được vào giỏ (" + err.message + "). <a href=\\"" + curl + "\\" target=\\"_blank\\">Mở thử đường dẫn</a>", false); })
                    .then(function(){ t.disabled = false; });
            }
        });
    })();
    </script>';
}
