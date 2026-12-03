SET NAMES utf8mb4;

-- Run this once if Bao Hanh was already installed before adding manual warranty records.
-- Replace the nv4_vi prefix if the site's database prefix or language differs.
CREATE TABLE IF NOT EXISTS nv4_vi_baohanh_warranties (
  id int(11) unsigned NOT NULL AUTO_INCREMENT,
  machine_code varchar(80) NOT NULL,
  brand varchar(80) NOT NULL DEFAULT '',
  model varchar(255) NOT NULL,
  details text NOT NULL,
  image_url varchar(500) NOT NULL DEFAULT '',
  customer_name varchar(120) NOT NULL DEFAULT '',
  phone varchar(20) NOT NULL DEFAULT '',
  purchase_date date NOT NULL,
  warranty_months smallint(5) unsigned NOT NULL DEFAULT 12,
  created_at int(11) unsigned NOT NULL DEFAULT 0,
  PRIMARY KEY (id),
  UNIQUE KEY machine_code (machine_code)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS nv4_vi_baohanh_request_meta (
  request_id int(11) unsigned NOT NULL,
  preferred_location varchar(255) NOT NULL DEFAULT '',
  branch_name varchar(255) NOT NULL DEFAULT '',
  branch_address varchar(500) NOT NULL DEFAULT '',
  estimate_cost bigint(20) unsigned NOT NULL DEFAULT 0,
  updated_at int(11) unsigned NOT NULL DEFAULT 0,
  PRIMARY KEY (request_id)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS nv4_vi_baohanh_history (
  id int(11) unsigned NOT NULL AUTO_INCREMENT,
  warranty_id int(11) unsigned NOT NULL,
  service_date date NOT NULL,
  service_center varchar(255) NOT NULL DEFAULT '',
  issue text NOT NULL,
  resolution text NOT NULL,
  cost bigint(20) unsigned NOT NULL DEFAULT 0,
  created_at int(11) unsigned NOT NULL DEFAULT 0,
  PRIMARY KEY (id),
  KEY warranty_id (warranty_id, service_date)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
