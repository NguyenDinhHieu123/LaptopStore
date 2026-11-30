<?php

if (!defined('NV_ADMIN') or !defined('NV_MAINFILE') or !defined('NV_IS_MODADMIN')) {
    die('Stop!!!');
}

if (!defined('NV_IS_FILE_ADMIN')) {
    define('NV_IS_FILE_ADMIN', true);
}

$submenu['main'] = 'Danh sách hồ sơ trả góp';
$allow_func = ['main'];
