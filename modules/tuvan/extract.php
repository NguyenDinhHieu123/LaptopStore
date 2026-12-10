<?php

/**
 * Module Tu van mua hang - Bo chuan hoa va trich xuat tieu chi tu cau khach nhap.
 *
 * Cach A trong ke hoach: luat + tu dien bang PHP, chay offline, khong can API.
 * File nay KHONG goi ham nao cua NukeViet, nen co the chay thu bang dong lenh (tests/run_tests.php).
 */
if (!defined('NV_MAINFILE') and !defined('TUVAN_CLI')) {
    die('Stop!!!');
}

/**
 * Bo dau, viet thuong, don dep ky tu.
 * Giu lai chu so, dau cham, dau phay, dau gach (de doc "1,3kg", "25-30", "15.000.000").
 */
function tuvan_normalize($text)
{
    $text = mb_strtolower((string) $text, 'UTF-8');

    static $map = null;
    if ($map === null) {
        $groups = [
            'a' => 'àáảãạăằắẳẵặâầấẩẫậ',
            'e' => 'èéẻẽẹêềếểễệ',
            'i' => 'ìíỉĩị',
            'o' => 'òóỏõọôồốổỗộơờớởỡợ',
            'u' => 'ùúủũụưừứửữự',
            'y' => 'ỳýỷỹỵ',
            'd' => 'đ'
        ];
        $map = [];
        foreach ($groups as $base => $chars) {
            foreach (preg_split('//u', $chars, -1, PREG_SPLIT_NO_EMPTY) as $ch) {
                $map[$ch] = $base;
            }
        }
    }
    $text = strtr($text, $map);
    // Neu chuoi nhap o dang to hop (a + dau rieng), bo cac dau roi
    $text = preg_replace('/\p{Mn}+/u', '', $text);

    // Viet tat thuong gap
    $abbr = [
        '/\bdc\b/' => 'duoc',
        '/\bko\b/' => 'khong',
        '/\bk\b/' => 'khong',
        '/\bhok\b/' => 'khong',
        '/\bsv\b/' => 'sinh vien',
        '/\bhs\b/' => 'hoc sinh',
        '/\bvp\b/' => 'van phong',
        '/\blaptp\b/' => 'laptop',
        '/\bmtinh\b/' => 'may tinh',
        '/\bdt\b/' => 'dien thoai',
        '/\bcty\b/' => 'cong ty'
    ];
    $text = preg_replace(array_keys($abbr), array_values($abbr), $text);

    $text = preg_replace('/[^a-z0-9.,\-~"\s]/u', ' ', $text);
    $text = preg_replace('/\s+/', ' ', $text);

    return trim($text);
}

/**
 * Tim tat ca vi tri khop cua mot mau trong chuoi da chuan hoa.
 * Tra ve mang [[chuoi khop, vi tri], ...]
 */
function tuvan_match_all($pattern, $text)
{
    if (!preg_match_all('/' . $pattern . '/', $text, $m, PREG_OFFSET_CAPTURE)) {
        return [];
    }
    $out = [];
    foreach ($m[0] as $item) {
        $out[] = [$item[0], $item[1]];
    }
    return $out;
}

/**
 * Doan chu truoc vi tri $pos co tu phu dinh (khong, ko, chang) trong vong vai tu khong
 */
function tuvan_is_negated($text, $pos)
{
    $before = substr($text, max(0, $pos - 30), min($pos, 30));
    return (bool) preg_match('/\b(khong|chang|khoi)\s+(?:\w+\s+){0,2}$/', $before);
}

/**
 * Doi so tien: tra ve so dong (VND) hoac null
 */
function tuvan_to_vnd($numberText, $unit = 'trieu')
{
    $n = (float) str_replace(',', '.', $numberText);
    return (int) round($n * 1000000);
}

/**
 * Trich xuat ngan sach.
 * Tra ve ['mode' => none|max|max_hard|approx|range|min|unlimited, 'min' => int|null, 'max' => int|null]
 *   max_hard : "duoi 20 trieu" (khong vuot)
 *   max      : "ngan sach 15 trieu"
 *   approx   : "tam/khoang 12 trieu"
 *   range    : "25-30 trieu"
 *   min      : "tren 30 trieu"
 */
function tuvan_extract_budget($t)
{
    $res = ['mode' => 'none', 'min' => null, 'max' => null];

    // Khong gioi han ngan sach
    if (preg_match('/(tien khong quan trong|khong gioi han|khong can quan tam gia|bao nhieu cung duoc|gia khong thanh van de|tien khong thanh van de|khong ngai gia|khong lo gia)/', $t)) {
        $res['mode'] = 'unlimited';
        return $res;
    }

    // Bo cac so khong phai tien (can nang, inch, dung luong, nam, tan so)
    $c = preg_replace('/\d+(?:[.,]\d+)?\s*(?:kg|inch|in|gb|tb|hz|nam|tuoi|gio|ngay|thang|k)\b/', ' ', $t);
    $c = preg_replace('/\d+(?:[.,]\d+)?\s*"/', ' ', $c);
    $c = preg_replace('/\b\d+\s+trong\s+\d+\b/', ' ', $c); // "2 trong 1"
    $c = preg_replace('/\blop\s+\d+\b/', ' ', $c); // "lop 10"

    // "12 cu ruoi" -> 12.5 cu ; "12tr5" -> 12.5tr
    $c = preg_replace('/(\d+)\s*(trieu|tr|cu)\s+ruoi\b/', '$1.5$2', $c);
    $c = preg_replace('/\b(\d+)(trieu|tr|cu)(\d)\b/', '$1.$3$2', $c);

    $N = '\d+(?:[.,]\d+)?';
    $U = '(?:trieu|tr|cu)';

    // 1) Khoang gia: "25-30 trieu", "tu 30 den 40 trieu", "15-20tr"
    if (preg_match('/(' . $N . ')\s*' . $U . '?\s*(?:-|~|den|toi)\s*(' . $N . ')\s*' . $U . '\b/', $c, $m)) {
        $a = tuvan_to_vnd($m[1]);
        $b = tuvan_to_vnd($m[2]);
        if ($a > $b) {
            list($a, $b) = [$b, $a];
        }
        return ['mode' => 'range', 'min' => $a, 'max' => $b];
    }

    // 2) Mot muc gia co don vi
    if (preg_match('/(' . $N . ')\s*(?:' . $U . ')\b/', $c, $m, PREG_OFFSET_CAPTURE)) {
        $value = tuvan_to_vnd($m[1][0]);
        $pos = $m[0][1];
        $before = substr($c, max(0, $pos - 16), min($pos, 16));
        $after = substr($c, $pos + strlen($m[0][0]), 16);

        if (preg_match('/\b(tren|hon|toi thieu|it nhat|tu)\s*$/', $before) or preg_match('/^\s*(tro len|do len|tro nen)/', $after)) {
            return ['mode' => 'min', 'min' => $value, 'max' => null];
        }
        if (preg_match('/\b(duoi|toi da|khong qua|nhieu nhat|max)\s*$/', $before) or preg_match('/^\s*(tro xuong|do xuong)/', $after)) {
            return ['mode' => 'max_hard', 'min' => null, 'max' => $value];
        }
        if (preg_match('/\b(tam|khoang|xap xi|chung|co)\s*$/', $before)) {
            return ['mode' => 'approx', 'min' => null, 'max' => $value];
        }
        return ['mode' => 'max', 'min' => null, 'max' => $value];
    }

    // 3) So day du: 15.000.000 hoac 15000000
    if (preg_match('/\b(\d{1,3}(?:\.\d{3}){2,})\b/', $c, $m)) {
        $value = (int) str_replace('.', '', $m[1]);
        return ['mode' => 'max', 'min' => null, 'max' => $value];
    }
    if (preg_match('/\b(\d{7,9})\b/', $c, $m)) {
        return ['mode' => 'max', 'min' => null, 'max' => (int) $m[1]];
    }

    // 4) So tran sau chu "ngan sach/gia/tam/khoang/duoi/tren": coi la trieu dong
    if (preg_match('/\b(ngan sach|gia|tam|khoang|duoi|tren)\s+(\d{1,3})\b/', $c, $m)) {
        $n = (int) $m[2];
        if ($n >= 5 and $n <= 200) {
            $value = $n * 1000000;
            $mode = ($m[1] === 'tren') ? 'min' : (($m[1] === 'duoi') ? 'max_hard' : (($m[1] === 'tam' or $m[1] === 'khoang') ? 'approx' : 'max'));
            return ['mode' => $mode, 'min' => $mode === 'min' ? $value : null, 'max' => $mode === 'min' ? null : $value];
        }
    }

    return $res;
}

/**
 * Trich xuat toan bo tieu chi tu cau khach nhap
 */
function tuvan_extract($text)
{
    $t = tuvan_normalize($text);

    $crit = [
        'raw' => (string) $text,
        'norm' => $t,
        'purposes' => [],
        'budget' => ['mode' => 'none', 'min' => null, 'max' => null],
        'priorities' => [],
        'max_weight' => null,
        'screen_inch' => null,
        'prefer_brands' => [],
        'exclude_brands' => [],
        'prefer_lines' => [],
        'require_2in1' => false,
        'gaming_light' => false,
        'vague' => false
    ];

    // ---- Muc dich su dung ----
    $purposeRules = [
        'gaming' => '(choi game|game|gaming|lien minh|valorant|pubg|fps|\blol\b|genshin|csgo|cs2|fifa|esport)',
        'do_hoa' => '(do hoa|photoshop|premiere|illustrator|thiet ke|render|dung video|dung phim|dung clip|edit video|after effects|blender|\b3d\b|autocad|lightroom)',
        'lap_trinh' => '(lap trinh|\bcode\b|coding|docker|may ao|backend|frontend|developer|\bdev\b|cntt|cong nghe thong tin|devops|android studio|intellij|pycharm|visual studio|vscode|\bunity\b|\bpython\b|\bjava\b|\bsql\b|\breact\b|\bnode\s?js\b)',
        'hoc_tap' => '(\bhoc\b(?!\s+(?:thiet ke|do hoa|lap trinh))|sinh vien|hoc sinh|\blop\b|dai hoc|bai tap|giang vien)',
        'van_phong' => '(van phong|nhan vien|kinh doanh|hanh chinh|thu ky|nhan su|marketing|lam viec|\bword\b|\bexcel\b|powerpoint|ke toan|luot web|xem youtube|xem phim|ban hang|cong so|chrome|livestream|nhap lieu|\bemail\b)',
        'di_chuyen' => '(di cong tac|cong tac|di lai nhieu|hay di|mang di|di chuyen|doanh nhan|sang trong|di du lich)'
    ];
    foreach ($purposeRules as $key => $pattern) {
        foreach (tuvan_match_all($pattern, $t) as $hit) {
            list($word, $pos) = $hit;
            if (tuvan_is_negated($t, $pos)) {
                continue; // "khong choi game"
            }
            $before = substr($t, max(0, $pos - 26), min($pos, 26));
            $after = substr($t, $pos + strlen($word), 14);
            $secondary = preg_match('/\b(thinh thoang|doi khi|co khi|them|ngoai ra|phu)\b/', $before) || preg_match('/^\s*(nhe|nhe nhang)\b/', $after);
            $w = $secondary ? 0.4 : 1.0;
            if (!isset($crit['purposes'][$key]) or $crit['purposes'][$key] < $w) {
                $crit['purposes'][$key] = $w;
            }
        }
    }
    // Choi game "nhe" hoac "khong can qua manh" => game muc nhe
    if (isset($crit['purposes']['gaming']) and (preg_match('/game\s+nhe/', $t) or preg_match('/khong can qua manh|khong can manh|khong can cau hinh cao/', $t))) {
        $crit['gaming_light'] = true;
    }

    // ---- Ngan sach ----
    $crit['budget'] = tuvan_extract_budget($t);

    // ---- Can nang, kich thuoc man hinh ----
    if (preg_match('/(\d+(?:[.,]\d+)?)\s*kg\b/', $t, $m)) {
        $crit['max_weight'] = (float) str_replace(',', '.', $m[1]);
    }
    if (preg_match('/\b(\d{2}(?:[.,]\d)?)\s*(?:inch|in\b|")/', $t, $m)) {
        $crit['screen_inch'] = (float) str_replace(',', '.', $m[1]);
    }

    // ---- Uu tien ----
    $tNoGame = preg_replace('/game\s+nhe(\s+nhang)?/', 'game', $t);
    $prio = [
        'nhe' => '(\bnhe\b|mong nhe|gon nhe|sieu nhe|di chuyen nhieu)',
        'pin' => '(\bpin\b|ca ngay|thoi luong pin)',
        'man_hinh_dep' => '(man hinh (?:dep|sac net|chuan mau|oled|2k|4k)|\boled\b|chuan mau|man dep)',
        'ram' => '(ram (?:nhieu|lon|cao)|nhieu ram|da nhiem|nhieu tab|nhieu cua so|may ao|docker|multitask)',
        'ban_phim' => '(go phim|ban phim)',
        'ben' => '(dung ben|\bben\s+\d+\s*nam|\d+\s*nam\b|lau dai|dung lau)',
        'top' => '(xin nhat|manh nhat|cao cap nhat|dinh nhat|khung nhat)',
        'cheap' => '(gia re|re thoi|re nhat|tiet kiem|binh dan|gia mem)'
    ];
    foreach ($prio as $key => $pattern) {
        foreach (tuvan_match_all($pattern, $tNoGame) as $hit) {
            if (!tuvan_is_negated($tNoGame, $hit[1])) {
                $crit['priorities'][$key] = true;
                break;
            }
        }
    }
    // Ngan sach khong gioi han + "gaming xin nhat" => uu tien hang dau
    if ($crit['budget']['mode'] === 'unlimited') {
        $crit['priorities']['top'] = true;
    }
    $crit['priorities'] = array_keys($crit['priorities']);

    if ($crit['max_weight'] !== null and !in_array('nhe', $crit['priorities'], true)) {
        $crit['priorities'][] = 'nhe';
    }

    // ---- Hang va dong may ----
    $brands = [
        'ASUS' => '\basus\b',
        'Acer' => '\bacer\b',
        'Dell' => '\bdell\b',
        'HP' => '\bhp\b',
        'Lenovo' => '\blenovo\b|\bthinkpad\b',
        'MSI' => '\bmsi\b',
        'Apple' => '\bapple\b|\bmacbook\b|\bmac\b',
        'LG' => '\blg\b'
    ];
    foreach ($brands as $brand => $pattern) {
        foreach (tuvan_match_all($pattern, $t) as $hit) {
            $before = substr($t, max(0, $hit[1] - 28), min($hit[1], 28));
            if (preg_match('/\b(khong|chang|tranh|ngoai tru|bo qua)\s+(?:\w+\s+){0,2}$/', $before)) {
                $crit['exclude_brands'][$brand] = $brand;
            } else {
                $crit['prefer_brands'][$brand] = $brand;
            }
        }
    }
    $crit['exclude_brands'] = array_values($crit['exclude_brands']);
    $crit['prefer_brands'] = array_values(array_diff($crit['prefer_brands'], $crit['exclude_brands']));

    $lines = ['thinkpad', 'macbook', 'zenbook', 'xps', 'vivobook', 'legion', 'rog', 'tuf', 'nitro', 'loq', 'katana', 'omen', 'inspiron', 'pavilion', 'ideapad', 'swift', 'gram', 'aspire'];
    foreach ($lines as $line) {
        if (preg_match('/\b' . $line . '\b/', $t)) {
            $crit['prefer_lines'][] = $line;
        }
    }

    // ---- May 2 trong 1 / cam ung ----
    if (preg_match('/(2 trong 1|2in1|xoay 360|gap 360|cam ung)/', $t)) {
        $crit['require_2in1'] = true;
    }

    // ---- Cau qua mo ho: khong co thong tin nao dung duoc ----
    if (empty($crit['purposes']) and $crit['budget']['mode'] === 'none' and empty($crit['priorities']) and $crit['max_weight'] === null and $crit['screen_inch'] === null and empty($crit['prefer_brands']) and empty($crit['exclude_brands']) and !$crit['require_2in1']) {
        $crit['vague'] = true;
    }

    return $crit;
}
