<?php

/**
 * Module Tu van mua hang (tuvan) - tao bang khi cai module
 *
 * - nv4_tuvan_specs: thong so dang SO cua tung san pham (dung chung moi ngon ngu, KHONG bi xoa khi go module,
 *   vi du lieu duoc nhap tu file tuvan_specs.sql).
 * - nv4_<lang>_tuvan_log: nhat ky cau khach nhap (tao moi theo ngon ngu).
 */
if (!defined('NV_IS_FILE_MODULES')) {
    die('Stop!!!');
}

$sql_drop_module = [];
$sql_drop_module[] = 'DROP TABLE IF EXISTS ' . $db_config['prefix'] . '_' . $lang . '_' . $module_data . '_log';

$sql_create_module = $sql_drop_module;

$sql_create_module[] = 'CREATE TABLE IF NOT EXISTS ' . $db_config['prefix'] . '_' . $module_data . '_specs (
  product_id int(11) unsigned NOT NULL,
  brand varchar(50) NOT NULL DEFAULT \'\',
  cpu_name varchar(100) NOT NULL DEFAULT \'\',
  cpu_score tinyint(3) unsigned NOT NULL DEFAULT 0,
  ram_gb smallint(5) unsigned NOT NULL DEFAULT 0,
  ssd_gb smallint(5) unsigned NOT NULL DEFAULT 0,
  gpu_name varchar(100) NOT NULL DEFAULT \'\',
  gpu_score tinyint(3) unsigned NOT NULL DEFAULT 0,
  has_dgpu tinyint(1) unsigned NOT NULL DEFAULT 0,
  screen_inch decimal(3,1) NOT NULL DEFAULT 0.0,
  screen_note varchar(100) NOT NULL DEFAULT \'\',
  weight_kg decimal(4,3) NOT NULL DEFAULT 0.000,
  battery_hours decimal(4,1) NOT NULL DEFAULT 0.0,
  tags varchar(255) NOT NULL DEFAULT \'\',
  PRIMARY KEY (product_id)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci';

$sql_create_module[] = 'CREATE TABLE ' . $db_config['prefix'] . '_' . $lang . '_' . $module_data . '_log (
  id int(11) unsigned NOT NULL AUTO_INCREMENT,
  userid int(11) unsigned NOT NULL DEFAULT 0,
  query varchar(500) NOT NULL DEFAULT \'\',
  parsed text NOT NULL,
  top_ids varchar(100) NOT NULL DEFAULT \'\',
  addtime int(11) unsigned NOT NULL DEFAULT 0,
  PRIMARY KEY (id),
  KEY addtime (addtime)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci';
