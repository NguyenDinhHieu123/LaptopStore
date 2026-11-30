<?php

/**
 * Module Tu van mua hang (tuvan) - khai bao module
 */
if (!defined('NV_MAINFILE')) {
    die('Stop!!!');
}

$module_version = [
    'name' => 'Tuvan',
    'modfuncs' => 'main',
    'change_alias' => 'main',
    'submenu' => 'main',
    'is_sysmod' => 0,
    'virtual' => 0,
    'version' => '1.0.0',
    'date' => 'Mon, 30 Nov 2026 00:00:00 GMT',
    'author' => 'Nhom bai tap lon - Phan mem ma nguon mo',
    'note' => 'Tu van mua laptop: phan tich cau khach nhap, de xuat may phu hop theo muc dich va ngan sach',
    'uploads_dir' => [
        $module_upload
    ]
];
