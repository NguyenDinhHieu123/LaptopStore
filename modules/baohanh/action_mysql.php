<?php

if (!defined('NV_IS_FILE_MODULES')) {
    die('Stop!!!');
}

$prefix = $db_config['prefix'] . '_' . $lang . '_' . $module_data;
$requests_table = $prefix . '_requests';
$warranties_table = $prefix . '_warranties';
$request_meta_table = $prefix . '_request_meta';
$history_table = $prefix . '_history';

$sql_drop_module = [
    'DROP TABLE IF EXISTS ' . $history_table,
    'DROP TABLE IF EXISTS ' . $request_meta_table,
    'DROP TABLE IF EXISTS ' . $warranties_table,
    'DROP TABLE IF EXISTS ' . $requests_table
];

$sql_create_module = [
    'CREATE TABLE IF NOT EXISTS ' . $requests_table . ' (
  id int(11) unsigned NOT NULL AUTO_INCREMENT,
  customer_name varchar(120) NOT NULL,
  phone varchar(20) NOT NULL,
  email varchar(120) NOT NULL DEFAULT \'\',
  product_name varchar(255) NOT NULL,
  serial_number varchar(80) NOT NULL,
  purchase_date date DEFAULT NULL,
  issue text NOT NULL,
  status tinyint(1) unsigned NOT NULL DEFAULT 0,
  admin_note text NOT NULL,
  created_at int(11) unsigned NOT NULL DEFAULT 0,
  updated_at int(11) unsigned NOT NULL DEFAULT 0,
  PRIMARY KEY (id),
  KEY serial_phone (serial_number, phone),
  KEY status_created (status, created_at)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci',
    'CREATE TABLE IF NOT EXISTS ' . $warranties_table . ' (
  id int(11) unsigned NOT NULL AUTO_INCREMENT,
  machine_code varchar(80) NOT NULL,
  brand varchar(80) NOT NULL DEFAULT \'\',
  model varchar(255) NOT NULL,
  details text NOT NULL,
  image_url varchar(500) NOT NULL DEFAULT \'\',
  customer_name varchar(120) NOT NULL DEFAULT \'\',
  phone varchar(20) NOT NULL DEFAULT \'\',
  purchase_date date NOT NULL,
  warranty_months smallint(5) unsigned NOT NULL DEFAULT 12,
  created_at int(11) unsigned NOT NULL DEFAULT 0,
  PRIMARY KEY (id),
  UNIQUE KEY machine_code (machine_code)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci',
    'CREATE TABLE IF NOT EXISTS ' . $request_meta_table . ' (
  request_id int(11) unsigned NOT NULL,
  preferred_location varchar(255) NOT NULL DEFAULT \'\',
  branch_name varchar(255) NOT NULL DEFAULT \'\',
  branch_address varchar(500) NOT NULL DEFAULT \'\',
  estimate_cost bigint(20) unsigned NOT NULL DEFAULT 0,
  updated_at int(11) unsigned NOT NULL DEFAULT 0,
  PRIMARY KEY (request_id)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci',
    'CREATE TABLE IF NOT EXISTS ' . $history_table . ' (
  id int(11) unsigned NOT NULL AUTO_INCREMENT,
  warranty_id int(11) unsigned NOT NULL,
  service_date date NOT NULL,
  service_center varchar(255) NOT NULL DEFAULT \'\',
  issue text NOT NULL,
  resolution text NOT NULL,
  cost bigint(20) unsigned NOT NULL DEFAULT 0,
  created_at int(11) unsigned NOT NULL DEFAULT 0,
  PRIMARY KEY (id),
  KEY warranty_id (warranty_id, service_date)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci'
];
