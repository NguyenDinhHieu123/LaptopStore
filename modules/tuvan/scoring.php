<?php

/**
 * Module Tu van mua hang - Cham diem va xep hang san pham.
 *
 * Cong thuc (da thong nhat voi nhom):
 *  - Moi muc dich co bang [muc tieu, trong so] cho CPU, RAM, SSD, card, can nang, pin (cot trong so cong du 100).
 *  - Diem thong so = min(1, gia tri may / muc tieu); can nang: 1 neu <= muc tieu, moi 1kg nang hon tru 1 diem.
 *  - Diem cau hinh = tong (diem thong so x trong so).
 *  - Gaming khong co card roi => toi da 40. Do hoa khong co card roi => toi da 65 (xem ghi chu ben duoi).
 *  - He so ngan sach: 1 neu gia <= ngan sach, vuot thi 1 - (P - B) / (0.2 x B), vuot 20% thi bang 0.
 *  Day la mo hinh don gian do nhom de xuat, khong phai chuan cong nghiep; trong so chinh duoc.
 *
 * File nay khong goi ham NukeViet, chay thu duoc bang dong lenh.
 */
if (!defined('NV_MAINFILE') and !defined('TUVAN_CLI')) {
    die('Stop!!!');
}

/**
 * Bang trong so: 'khoa' => [muc tieu, trong so]; muc tieu null = khong xet
 */
function tuvan_profiles()
{
    return [
        'van_phong' => ['label' => 'Văn phòng', 'cpu' => [5, 25], 'ram' => [8, 20], 'ssd' => [256, 15], 'gpu' => [0, 0], 'weight' => [1.8, 20], 'battery' => [8, 20], 'cap_no_dgpu' => null],
        'hoc_tap' => ['label' => 'Học tập', 'cpu' => [5, 20], 'ram' => [8, 20], 'ssd' => [256, 15], 'gpu' => [0, 0], 'weight' => [1.7, 20], 'battery' => [8, 25], 'cap_no_dgpu' => null],
        'lap_trinh' => ['label' => 'Lập trình', 'cpu' => [7, 30], 'ram' => [16, 30], 'ssd' => [512, 20], 'gpu' => [0, 0], 'weight' => [1.8, 10], 'battery' => [6, 10], 'cap_no_dgpu' => null],
        'do_hoa' => ['label' => 'Đồ hoạ', 'cpu' => [8, 25], 'ram' => [16, 25], 'ssd' => [512, 10], 'gpu' => [6, 35], 'weight' => [null, 0], 'battery' => [5, 5], 'cap_no_dgpu' => 65],
        'gaming' => ['label' => 'Gaming', 'cpu' => [7, 25], 'ram' => [16, 15], 'ssd' => [512, 10], 'gpu' => [8, 50], 'weight' => [null, 0], 'battery' => [null, 0], 'cap_no_dgpu' => 40],
        'di_chuyen' => ['label' => 'Di chuyển nhiều', 'cpu' => [5, 20], 'ram' => [8, 10], 'ssd' => [256, 10], 'gpu' => [0, 0], 'weight' => [1.3, 35], 'battery' => [12, 25], 'cap_no_dgpu' => null]
    ];
}

function tuvan_clamp($v, $min = 0.0, $max = 1.0)
{
    return max($min, min($max, $v));
}

/**
 * Diem cau hinh (0-100) cua mot may voi mot muc dich
 */
function tuvan_config_score($p, $profile, $gamingLight = false)
{
    $sum = 0.0;
    $items = [
        'cpu' => (float) $p['cpu_score'],
        'ram' => (float) $p['ram_gb'],
        'ssd' => (float) $p['ssd_gb'],
        'gpu' => (float) $p['gpu_score'],
        'battery' => (float) $p['battery_hours']
    ];
    foreach ($items as $k => $value) {
        list($target, $weight) = $profile[$k];
        if ($target === null or $weight <= 0) {
            continue;
        }
        if ($gamingLight and $k === 'gpu') {
            $target = max(1, $target - 3); // game nhe: card yeu hon van dat
        }
        if ($gamingLight and $k === 'cpu') {
            $target = max(1, $target - 2);
        }
        $sum += tuvan_clamp($value / $target) * $weight;
    }
    // Can nang
    list($target, $weight) = $profile['weight'];
    if ($target !== null and $weight > 0) {
        $w = (float) $p['weight_kg'];
        $s = ($w <= $target) ? 1.0 : tuvan_clamp(1 - ($w - $target));
        $sum += $s * $weight;
    }
    $score = $sum;
    if ($profile['cap_no_dgpu'] !== null and empty($p['has_dgpu'])) {
        // May Apple silicon co GPU tich hop manh van duoc coi la du cho do hoa
        $strongIntegrated = ((int) $p['gpu_score'] >= 4);
        if (!($profile['cap_no_dgpu'] > 40 and $strongIntegrated)) {
            $score = min($score, $profile['cap_no_dgpu']);
        }
    }
    return $score;
}

/**
 * Diem (0-1) cho tung "uu tien" khach neu
 */
function tuvan_priority_score($key, $p, $crit, $maxPrice)
{
    $screen = strtolower($p['screen_note']);
    switch ($key) {
        case 'nhe':
            return tuvan_clamp(1 - ((float) $p['weight_kg'] - 1.0) / 1.5);
        case 'pin':
            return tuvan_clamp((float) $p['battery_hours'] / 12);
        case 'man_hinh_dep':
            if (preg_match('/oled|xdr/', $screen)) {
                return 1.0;
            }
            if (preg_match('/2\.8k|3\.5k|qhd|wqxga|retina/', $screen)) {
                return 0.85;
            }
            if (preg_match('/2\.2k|wuxga/', $screen)) {
                return 0.6;
            }
            return 0.35;
        case 'ram':
            return tuvan_clamp((float) $p['ram_gb'] / 16);
        case 'ban_phim':
            return preg_match('/thinkpad|macbook|zenbook|xps/i', $p['title']) ? 1.0 : 0.5;
        case 'ben':
            return (tuvan_clamp($p['ram_gb'] / 16) + tuvan_clamp($p['cpu_score'] / 8) + tuvan_clamp($p['ssd_gb'] / 512)) / 3;
        case 'top':
            return (tuvan_clamp($p['cpu_score'] / 10) + tuvan_clamp($p['gpu_score'] / 10) + tuvan_clamp($p['ssd_gb'] / 1024)) / 3;
        case 'cheap':
            return $maxPrice > 0 ? tuvan_clamp(1 - $p['price'] / $maxPrice) : 0.5;
    }
    return 0.5;
}

/**
 * He so ngan sach va nhan canh bao
 * Tra ve [he so, nhan hoac null, trang thai: ok|over|under]
 */
function tuvan_budget_factor($price, $budget)
{
    $mode = $budget['mode'];
    if ($mode === 'none' or $mode === 'unlimited') {
        return [1.0, null, 'ok'];
    }

    if ($mode === 'min') {
        if ($price >= $budget['min']) {
            return [1.0, null, 'ok'];
        }
        return [0.6 + 0.4 * ($price / $budget['min']), null, 'under'];
    }

    $B = (float) $budget['max'];
    if ($mode === 'approx') {
        $B *= 1.08; // "tam/khoang": cho phep lech nhe
    }
    $factor = 1.0;
    $label = null;
    $state = 'ok';
    if ($price > $B) {
        $factor = tuvan_clamp(1 - ($price - $B) / (0.2 * $B));
        $over = round(($price - $budget['max']) / $budget['max'] * 100);
        $label = 'Vượt ngân sách ' . $over . '%';
        $state = 'over';
    } else {
        if ($mode === 'range' and $price < $budget['min']) {
            $factor = 0.95;
        } elseif (($mode === 'approx' or $mode === 'max') and $price < 0.55 * $B) {
            $factor = 0.92; // re hon han ngan sach: van tot nhung it sat nhu cau
            $state = 'under';
        }
    }
    return [$factor, $label, $state];
}

function tuvan_fmt_kg($kg)
{
    return rtrim(rtrim(number_format((float) $kg, 3, ',', ''), '0'), ',') . 'kg';
}

function tuvan_fmt_money($vnd)
{
    return number_format((float) $vnd, 0, ',', '.') . ' đ';
}

/**
 * Cham diem mot san pham theo tieu chi da trich xuat
 * Tra ve ['score' => 0-100, 'reasons' => [...], 'warnings' => [...], 'config' => ..]
 */
function tuvan_score_product($p, $crit, $maxPrice = 0)
{
    $profiles = tuvan_profiles();
    $purposes = $crit['purposes'];
    if (empty($purposes)) {
        // Khach khong noi muc dich: dung muc "pho thong" (van phong + hoc tap)
        $purposes = ['van_phong' => 1.0, 'hoc_tap' => 1.0];
    }

    $tags = array_filter(explode(',', $p['tags']));
    $totalW = array_sum($purposes);
    $config = 0.0;
    $tagBonus = 0.0;
    foreach ($purposes as $key => $w) {
        $config += $w * tuvan_config_score($p, $profiles[$key], ($key === 'gaming' && $crit['gaming_light']));
        if (in_array($key, $tags, true)) {
            $tagBonus += $w;
        }
    }
    $config /= $totalW;
    $config = min(100, $config + 8 * ($tagBonus / $totalW)); // nhan "phu hop" do admin gan

    // Uu tien
    if (!empty($crit['priorities'])) {
        $sum = 0.0;
        foreach ($crit['priorities'] as $key) {
            $sum += tuvan_priority_score($key, $p, $crit, $maxPrice);
        }
        $config = 0.65 * $config + 0.35 * 100 * ($sum / count($crit['priorities']));
    }

    $final = $config;

    // Man hinh
    if ($crit['screen_inch'] !== null) {
        $diff = abs($p['screen_inch'] - $crit['screen_inch']);
        if ($diff > 0.6) {
            $final *= max(0.6, 1 - ($diff - 0.6) * 0.15);
        }
    }

    // Can nang toi da
    $warnings = [];
    if ($crit['max_weight'] !== null and $p['weight_kg'] > $crit['max_weight']) {
        $final *= tuvan_clamp(1 - ($p['weight_kg'] - $crit['max_weight']) / 0.3);
        $warnings[] = 'Nặng ' . tuvan_fmt_kg($p['weight_kg']) . ', hơi quá mức ' . tuvan_fmt_kg($crit['max_weight']) . ' bạn muốn';
    }

    // Uu tien hang / dong may
    $title = strtolower($p['title']);
    $bonus = 0;
    foreach ($crit['prefer_lines'] as $line) {
        if (strpos($title, $line) !== false) {
            $bonus = 12;
        }
    }
    if ($bonus === 0 and in_array($p['brand'], $crit['prefer_brands'], true)) {
        $bonus = 8;
    }
    $final = min(100, $final + $bonus);

    // Ngan sach
    list($bf, $budgetLabel, $budgetState) = tuvan_budget_factor($p['price'], $crit['budget']);
    $final *= $bf;
    if ($budgetLabel !== null) {
        $warnings[] = $budgetLabel;
    }

    // ---- Ly do (cau ngan, doc duoc) ----
    $reasons = [];
    if ($budgetState === 'ok' and in_array($crit['budget']['mode'], ['max', 'max_hard', 'approx', 'range'], true)) {
        $reasons[] = 'Trong ngân sách';
    }
    foreach (array_keys($purposes) as $key) {
        if ($key === 'gaming') {
            if ($p['has_dgpu']) {
                $reasons[] = 'Card rời ' . $p['gpu_name'] . ($crit['gaming_light'] ? ', chơi game phổ biến thoải mái' : ', chơi game tốt');
            } else {
                $warnings[] = 'Không có card đồ hoạ rời';
            }
        } elseif ($key === 'do_hoa') {
            if ($p['has_dgpu']) {
                $reasons[] = 'Card ' . $p['gpu_name'] . ' + RAM ' . $p['ram_gb'] . 'GB hợp đồ hoạ';
            } elseif ($p['gpu_score'] >= 4) {
                $reasons[] = 'GPU tích hợp mạnh, RAM ' . $p['ram_gb'] . 'GB, hợp đồ hoạ nhẹ';
            } else {
                $warnings[] = 'Không có card rời, chỉ hợp thiết kế nhẹ';
            }
            if (preg_match('/oled|xdr|retina|2\.8k|3\.5k/i', $p['screen_note'])) {
                $reasons[] = 'Màn hình ' . $p['screen_note'];
            }
        } elseif ($key === 'lap_trinh') {
            $reasons[] = 'RAM ' . $p['ram_gb'] . 'GB, SSD ' . ($p['ssd_gb'] >= 1024 ? ($p['ssd_gb'] / 1024) . 'TB' : $p['ssd_gb'] . 'GB');
            if ($p['ram_gb'] < 16) {
                $warnings[] = 'RAM ' . $p['ram_gb'] . 'GB hơi ít cho lập trình nặng';
            }
        } else {
            if ($p['weight_kg'] <= 1.5) {
                $reasons[] = 'Nhẹ ' . tuvan_fmt_kg($p['weight_kg']);
            }
            if ($p['battery_hours'] >= 9) {
                $reasons[] = 'Pin khoảng ' . rtrim(rtrim(number_format($p['battery_hours'], 1, ',', ''), '0'), ',') . ' giờ';
            }
        }
    }
    foreach ($crit['priorities'] as $key) {
        if ($key === 'man_hinh_dep' and preg_match('/oled|xdr|retina|2\.8k|3\.5k|qhd/i', $p['screen_note'])) {
            $reasons[] = 'Màn hình đẹp: ' . $p['screen_note'];
        } elseif ($key === 'pin' and $p['battery_hours'] >= 9) {
            $reasons[] = 'Pin khoảng ' . rtrim(rtrim(number_format($p['battery_hours'], 1, ',', ''), '0'), ',') . ' giờ';
        } elseif ($key === 'nhe' and $p['weight_kg'] <= 1.5) {
            $reasons[] = 'Nhẹ ' . tuvan_fmt_kg($p['weight_kg']);
        } elseif ($key === 'ban_phim' and preg_match('/thinkpad/i', $p['title'])) {
            $reasons[] = 'ThinkPad nổi tiếng bàn phím gõ êm';
        } elseif ($key === 'ram' and $p['ram_gb'] >= 16) {
            $reasons[] = 'RAM ' . $p['ram_gb'] . 'GB đa nhiệm tốt';
        }
    }
    if ($crit['require_2in1'] and in_array('2in1', $tags, true)) {
        $reasons[] = 'Laptop 2 trong 1, màn hình cảm ứng';
    }
    if ($crit['screen_inch'] !== null and abs($p['screen_inch'] - $crit['screen_inch']) <= 0.6) {
        $reasons[] = 'Màn hình ' . $p['screen_inch'] . ' inch';
    }
    $reasons = array_values(array_unique($reasons));
    $warnings = array_values(array_unique($warnings));

    return [
        'score' => (int) round(max(0, min(100, $final))),
        'config' => (int) round($config),
        'reasons' => array_slice($reasons, 0, 4),
        'warnings' => array_slice($warnings, 0, 2)
    ];
}

/**
 * Loc va xep hang. $products: mang cac dong da noi san pham + thong so
 * (id, title, price, brand, cpu_score, ram_gb, ssd_gb, gpu_name, gpu_score, has_dgpu, screen_inch, screen_note, weight_kg, battery_hours, tags)
 * Tra ve ['items' => [...], 'notes' => [...]]
 */
function tuvan_recommend($crit, $products, $limit = 5)
{
    $notes = [];
    $pool = [];
    foreach ($products as $p) {
        if (in_array($p['brand'], $crit['exclude_brands'], true)) {
            continue;
        }
        $pool[] = $p;
    }
    if (!empty($crit['exclude_brands'])) {
        $notes[] = 'Đã bỏ các máy hãng ' . implode(', ', $crit['exclude_brands']) . ' theo yêu cầu của bạn.';
    }

    if ($crit['require_2in1']) {
        $two = array_values(array_filter($pool, function ($p) {
            return in_array('2in1', explode(',', $p['tags']), true);
        }));
        if (!empty($two)) {
            $pool = $two;
        } else {
            $notes[] = 'Hiện cửa hàng chưa có máy 2 trong 1 phù hợp, dưới đây là các máy gần nhất.';
        }
    }

    if (empty($pool)) {
        return ['items' => [], 'notes' => $notes];
    }

    // Cau mo ho: khong biet ngan sach, chi goi y trong nua re hon cua danh muc
    if ($crit['vague']) {
        $prices = array_map(function ($p) {
            return $p['price'];
        }, $pool);
        sort($prices);
        $median = $prices[(int) floor((count($prices) - 1) / 2)];
        $pool = array_values(array_filter($pool, function ($p) use ($median) {
            return $p['price'] <= $median;
        }));
    }

    $maxPrice = 0;
    $minPrice = PHP_INT_MAX;
    foreach ($pool as $p) {
        $maxPrice = max($maxPrice, $p['price']);
        $minPrice = min($minPrice, $p['price']);
    }

    // Ngan sach thap hon may re nhat
    $b = $crit['budget'];
    if (in_array($b['mode'], ['max', 'max_hard', 'approx', 'range'], true) and $b['max'] !== null and $minPrice > $b['max'] * 1.08) {
        $notes[] = 'Hiện chưa có máy nào trong ngân sách ' . tuvan_fmt_money($b['max']) . '. Máy rẻ nhất của cửa hàng là ' . tuvan_fmt_money($minPrice) . '; dưới đây là các máy gần mức bạn muốn nhất.';
    }

    $items = [];
    foreach ($pool as $p) {
        $r = tuvan_score_product($p, $crit, $maxPrice);
        $items[] = ['product' => $p] + $r;
    }
    // Khi nhieu may cung cham 100%, uu tien may "du cau hinh" hon (CPU, RAM, SSD, GPU), roi moi den gia thap
    $cheapFirst = in_array('cheap', $crit['priorities'], true);
    $headroom = function ($p) {
        return $p['cpu_score'] + 0.5 * $p['gpu_score'] + $p['ram_gb'] / 8 + $p['ssd_gb'] / 512;
    };
    usort($items, function ($a, $b) use ($cheapFirst, $headroom) {
        if ($a['score'] !== $b['score']) {
            return $b['score'] - $a['score'];
        }
        if (!$cheapFirst) {
            $ha = $headroom($a['product']);
            $hb = $headroom($b['product']);
            if ($ha !== $hb) {
                return $hb <=> $ha;
            }
        }
        return $a['product']['price'] <=> $b['product']['price'];
    });

    if ($crit['vague']) {
        $notes[] = 'Bạn chưa nói rõ nhu cầu nên đây chỉ là gợi ý chung. Hãy cho biết bạn dùng máy làm gì (học, văn phòng, đồ hoạ, chơi game, lập trình) và ngân sách khoảng bao nhiêu để mình tư vấn chính xác hơn.';
    } elseif (empty($crit['purposes'])) {
        $notes[] = 'Bạn chưa nói mục đích sử dụng nên hệ thống tạm tính theo nhu cầu phổ thông (văn phòng, học tập).';
    }
    if ($crit['gaming_light']) {
        $notes[] = 'Bạn chỉ cần chơi game ở mức nhẹ nên hệ thống hạ yêu cầu về card đồ hoạ.';
    }

    return ['items' => array_slice($items, 0, $limit), 'notes' => $notes];
}
