<?php

if (!defined('NV_SYSTEM') and !defined('NV_ADMIN')) {
    die('Stop!!!');
}

function baohanh_valid_code($code)
{
    return preg_match('/^[A-Z0-9][A-Z0-9._\/-]{1,79}$/D', strtoupper(trim($code))) === 1;
}

function baohanh_valid_date($value)
{
    if (!preg_match('/^(\d{4})-(\d{2})-(\d{2})$/D', $value, $parts)) {
        return false;
    }

    return checkdate((int) $parts[2], (int) $parts[3], (int) $parts[1]);
}

function baohanh_expiry_date($purchase_date, $months)
{
    if (!baohanh_valid_date($purchase_date) or $months < 1) {
        return null;
    }

    $start = new DateTimeImmutable($purchase_date);
    $target_month = $start->modify('first day of this month')->modify('+' . (int) $months . ' months');
    $last_day = (int) $target_month->modify('last day of this month')->format('j');
    $start_day = (int) $start->format('j');
    $anniversary = $target_month->setDate(
        (int) $target_month->format('Y'),
        (int) $target_month->format('n'),
        min($start_day, $last_day)
    );

    return ($start_day > $last_day ? $anniversary : $anniversary->modify('-1 day'))->format('Y-m-d');
}

function baohanh_is_warranty_active($purchase_date, $months)
{
    $expiry_date = baohanh_expiry_date($purchase_date, $months);

    return $expiry_date !== null && date('Y-m-d') <= $expiry_date;
}

function baohanh_status_label($status)
{
    $labels = [
        0 => 'Mới tiếp nhận',
        1 => 'Đã xác nhận - có thể mang máy đến cửa hàng',
        2 => 'Đã hoàn tất',
        3 => 'Không thuộc phạm vi bảo hành'
    ];

    return isset($labels[(int) $status]) ? $labels[(int) $status] : 'Đang được kiểm tra';
}
