-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Máy chủ: 127.0.0.1
-- Thời gian đã tạo: Th12 19, 2026 lúc 04:37 PM
-- Phiên bản máy phục vụ: 10.11.19-MariaDB
-- Phiên bản PHP: 8.3.37

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Cơ sở dữ liệu: `laptopstore`
--

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_authors`
--

CREATE TABLE `nv4_authors` (
  `admin_id` int(11) UNSIGNED NOT NULL,
  `editor` varchar(100) DEFAULT '',
  `lev` tinyint(1) UNSIGNED NOT NULL DEFAULT 0,
  `files_level` varchar(255) DEFAULT '',
  `position` varchar(255) NOT NULL,
  `main_module` varchar(50) NOT NULL DEFAULT 'siteinfo',
  `admin_theme` varchar(100) NOT NULL DEFAULT '',
  `addtime` int(11) NOT NULL DEFAULT 0,
  `edittime` int(11) NOT NULL DEFAULT 0,
  `is_suspend` tinyint(1) UNSIGNED NOT NULL DEFAULT 0,
  `susp_reason` text DEFAULT NULL,
  `pre_check_num` varchar(40) NOT NULL DEFAULT '',
  `pre_last_login` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `pre_last_ip` varchar(45) DEFAULT '',
  `pre_last_agent` varchar(255) DEFAULT '',
  `check_num` varchar(40) NOT NULL DEFAULT '',
  `last_login` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `last_ip` varchar(45) DEFAULT '',
  `last_agent` varchar(255) DEFAULT ''
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `nv4_authors`
--

INSERT INTO `nv4_authors` (`admin_id`, `editor`, `lev`, `files_level`, `position`, `main_module`, `admin_theme`, `addtime`, `edittime`, `is_suspend`, `susp_reason`, `pre_check_num`, `pre_last_login`, `pre_last_ip`, `pre_last_agent`, `check_num`, `last_login`, `last_ip`, `last_agent`) VALUES
(1, 'ckeditor5-classic', 1, 'adobe,archives,audio,documents,flash,images,real,video|1|1|1', 'Administrator', 'siteinfo', '', 0, 0, 0, '', '', 0, '', '', 'a6817e4b9bbcf29c372f048a478fb4be', 1797691279, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_authors_api_credential`
--

CREATE TABLE `nv4_authors_api_credential` (
  `admin_id` int(11) UNSIGNED NOT NULL,
  `credential_title` varchar(255) NOT NULL DEFAULT '',
  `credential_ident` varchar(50) NOT NULL DEFAULT '',
  `credential_secret` varchar(250) NOT NULL DEFAULT '',
  `credential_ips` varchar(255) NOT NULL DEFAULT '',
  `auth_method` enum('none','password_verify') NOT NULL DEFAULT 'password_verify' COMMENT 'Phương thức xác thực',
  `api_roles` varchar(255) NOT NULL DEFAULT '',
  `addtime` int(11) NOT NULL DEFAULT 0,
  `edittime` int(11) NOT NULL DEFAULT 0,
  `last_access` int(11) NOT NULL DEFAULT 0
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Bảng lưu key API của quản trị';

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_authors_api_role`
--

CREATE TABLE `nv4_authors_api_role` (
  `role_id` smallint(4) NOT NULL,
  `role_title` varchar(250) NOT NULL DEFAULT '',
  `role_description` text NOT NULL,
  `role_data` text NOT NULL,
  `addtime` int(11) NOT NULL DEFAULT 0,
  `edittime` int(11) NOT NULL DEFAULT 0
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Bảng lưu quyền truy cập API';

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_authors_config`
--

CREATE TABLE `nv4_authors_config` (
  `id` mediumint(8) UNSIGNED NOT NULL,
  `keyname` varchar(39) NOT NULL DEFAULT '',
  `mask` tinyint(4) NOT NULL DEFAULT 0,
  `begintime` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `endtime` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `notice` varchar(255) NOT NULL DEFAULT ''
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_authors_module`
--

CREATE TABLE `nv4_authors_module` (
  `mid` mediumint(8) NOT NULL,
  `module` varchar(50) NOT NULL,
  `lang_key` varchar(50) NOT NULL DEFAULT '',
  `weight` mediumint(8) NOT NULL DEFAULT 0,
  `act_1` tinyint(4) NOT NULL DEFAULT 0,
  `act_2` tinyint(4) NOT NULL DEFAULT 1,
  `act_3` tinyint(4) NOT NULL DEFAULT 1,
  `checksum` varchar(32) DEFAULT ''
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `nv4_authors_module`
--

INSERT INTO `nv4_authors_module` (`mid`, `module`, `lang_key`, `weight`, `act_1`, `act_2`, `act_3`, `checksum`) VALUES
(1, 'siteinfo', 'mod_siteinfo', 1, 1, 1, 1, '0f7a60453157d5e743ce2819366d5cf1'),
(2, 'authors', 'mod_authors', 2, 1, 1, 1, '2784d04d2d96d84da02dbb1bfebd6b0a'),
(3, 'settings', 'mod_settings', 3, 1, 1, 0, '73784346a9e4c2831ce84493d4c44756'),
(4, 'database', 'mod_database', 4, 1, 0, 0, '5c4ac9c1b4176a65e41cdb07160c3b51'),
(5, 'webtools', 'mod_webtools', 5, 1, 1, 0, 'fd3cd48965edf2a86b070d0c1448963e'),
(6, 'seotools', 'mod_seotools', 6, 1, 1, 0, 'c117496172e7930db39803e5a1f0afb9'),
(7, 'language', 'mod_language', 7, 1, 1, 0, 'b87eb5473e90bcbf7c093d180c81686b'),
(8, 'modules', 'mod_modules', 8, 1, 1, 0, 'c429d7b067508addb4be29ed77b699a7'),
(9, 'themes', 'mod_themes', 9, 1, 1, 0, '35927366c3a6bd7f8a0aa7575aa791f2'),
(10, 'extensions', 'mod_extensions', 10, 1, 0, 0, 'fb67f16d22b5c0c7d2bcc1eeccfd411e'),
(11, 'upload', 'mod_upload', 11, 1, 1, 1, 'a9a49e8fd449beafab04fb34b2a55932'),
(12, 'zalo', 'mod_zalo', 12, 1, 1, 0, '4ca62e618191260f2e02bf09de646a69');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_authors_oauth`
--

CREATE TABLE `nv4_authors_oauth` (
  `id` mediumint(8) UNSIGNED NOT NULL,
  `admin_id` int(11) UNSIGNED NOT NULL COMMENT 'ID của quản trị',
  `oauth_server` varchar(50) NOT NULL COMMENT 'Eg: facebook, google...',
  `oauth_uid` varchar(50) NOT NULL COMMENT 'ID duy nhất ứng với server',
  `oauth_email` varchar(50) NOT NULL COMMENT 'Email',
  `oauth_id` varchar(50) NOT NULL DEFAULT '',
  `addtime` int(11) UNSIGNED NOT NULL DEFAULT 0
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Bảng lưu xác thực 2 bước từ oauth của admin';

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_banners_click`
--

CREATE TABLE `nv4_banners_click` (
  `id` int(11) UNSIGNED NOT NULL,
  `bid` mediumint(8) NOT NULL DEFAULT 0,
  `click_time` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `click_day` int(2) NOT NULL,
  `click_ip` varchar(46) NOT NULL,
  `click_country` varchar(10) NOT NULL,
  `click_browse_key` varchar(100) NOT NULL,
  `click_browse_name` varchar(100) NOT NULL,
  `click_os_key` varchar(100) NOT NULL,
  `click_os_name` varchar(100) NOT NULL,
  `click_ref` varchar(255) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `nv4_banners_click`
--

INSERT INTO `nv4_banners_click` (`id`, `bid`, `click_time`, `click_day`, `click_ip`, `click_country`, `click_browse_key`, `click_browse_name`, `click_os_key`, `click_os_name`, `click_ref`) VALUES
(1, 2, 1795018001, 0, '::1', 'ZZ', '', 'chrome', '', 'Windows 10', 'http://localhost/nukeviet/NukeViet/nukeviet/vi/users/login/');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_banners_plans`
--

CREATE TABLE `nv4_banners_plans` (
  `id` smallint(5) UNSIGNED NOT NULL,
  `blang` char(2) DEFAULT '',
  `title` varchar(250) NOT NULL,
  `description` text DEFAULT NULL,
  `form` varchar(100) NOT NULL,
  `width` smallint(4) UNSIGNED NOT NULL DEFAULT 0,
  `height` smallint(4) UNSIGNED NOT NULL DEFAULT 0,
  `act` tinyint(1) UNSIGNED NOT NULL DEFAULT 0,
  `require_image` tinyint(1) UNSIGNED NOT NULL DEFAULT 1,
  `uploadtype` varchar(255) NOT NULL DEFAULT '',
  `uploadgroup` varchar(255) NOT NULL DEFAULT '',
  `exp_time` int(11) UNSIGNED NOT NULL DEFAULT 0
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `nv4_banners_plans`
--

INSERT INTO `nv4_banners_plans` (`id`, `blang`, `title`, `description`, `form`, `width`, `height`, `act`, `require_image`, `uploadtype`, `uploadgroup`, `exp_time`) VALUES
(1, '', 'Mid-page ad block', '', 'sequential', 575, 72, 1, 1, 'images', '', 0),
(2, '', 'Left-column ad block', '', 'sequential', 212, 800, 1, 1, 'images', '', 0),
(3, '', 'Right-column ad block', '', 'random', 250, 500, 1, 1, 'images', '', 0);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_banners_rows`
--

CREATE TABLE `nv4_banners_rows` (
  `id` mediumint(8) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `pid` smallint(5) UNSIGNED NOT NULL DEFAULT 0,
  `clid` mediumint(8) UNSIGNED NOT NULL DEFAULT 0,
  `file_name` varchar(255) NOT NULL,
  `file_ext` varchar(100) NOT NULL,
  `file_mime` varchar(100) NOT NULL,
  `width` int(4) UNSIGNED NOT NULL DEFAULT 0,
  `height` int(4) UNSIGNED NOT NULL DEFAULT 0,
  `file_alt` varchar(255) DEFAULT '',
  `imageforswf` varchar(255) DEFAULT '',
  `click_url` varchar(255) DEFAULT '',
  `target` varchar(10) NOT NULL DEFAULT '_blank',
  `bannerhtml` mediumtext NOT NULL,
  `add_time` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `publ_time` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `exp_time` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `hits_total` mediumint(8) UNSIGNED NOT NULL DEFAULT 0,
  `act` tinyint(1) UNSIGNED NOT NULL DEFAULT 0,
  `weight` int(11) NOT NULL DEFAULT 0
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `nv4_banners_rows`
--

INSERT INTO `nv4_banners_rows` (`id`, `title`, `pid`, `clid`, `file_name`, `file_ext`, `file_mime`, `width`, `height`, `file_alt`, `imageforswf`, `click_url`, `target`, `bannerhtml`, `add_time`, `publ_time`, `exp_time`, `hits_total`, `act`, `weight`) VALUES
(1, 'LaptopStore - Laptop Chính Hãng Giá Tốt', 1, 1, 'laptopstore-banner.png', 'png', 'image/png', 728, 90, 'LaptopStore', '', 'index.php?language=vi&nv=shops', '_blank', '', 1795017340, 1795017340, 0, 0, 1, 1),
(2, 'LaptopStore - Trả Góp 0%', 2, 1, 'laptopstore-side.png', 'png', 'image/png', 250, 250, 'LaptopStore Trả Góp 0%', '', 'index.php?language=vi&nv=tragop', '_blank', '', 1795017340, 1795017340, 0, 1, 1, 2);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_config`
--

CREATE TABLE `nv4_config` (
  `lang` varchar(3) NOT NULL DEFAULT 'sys',
  `module` varchar(50) NOT NULL DEFAULT 'global',
  `config_name` varchar(30) NOT NULL DEFAULT '',
  `config_value` text DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `nv4_config`
--

INSERT INTO `nv4_config` (`lang`, `module`, `config_name`, `config_value`) VALUES
('sys', 'site', 'admin_theme', 'admin_default'),
('sys', 'site', 'date_pattern', 'l, d/m/Y'),
('sys', 'site', 'time_pattern', 'H:i'),
('sys', 'site', 'online_upd', '1'),
('sys', 'site', 'statistic', '1'),
('sys', 'site', 'site_phone', ''),
('sys', 'site', 'mailer_mode', 'mail'),
('sys', 'site', 'smtp_host', 'smtp.gmail.com'),
('sys', 'site', 'smtp_ssl', '1'),
('sys', 'site', 'smtp_port', '465'),
('sys', 'site', 'verify_peer_ssl', '1'),
('sys', 'site', 'verify_peer_name_ssl', '1'),
('sys', 'site', 'smtp_username', 'user@gmail.com'),
('sys', 'site', 'smtp_password', ''),
('sys', 'site', 'sender_name', ''),
('sys', 'site', 'sender_email', ''),
('sys', 'site', 'reply_name', ''),
('sys', 'site', 'reply_email', ''),
('sys', 'site', 'force_sender', '0'),
('sys', 'site', 'force_reply', '0'),
('sys', 'site', 'notify_email_error', '0'),
('sys', 'site', 'googleAnalyticsID', ''),
('sys', 'site', 'googleAnalyticsSetDomainName', '0'),
('sys', 'site', 'googleAnalyticsMethod', 'classic'),
('sys', 'site', 'googleAnalytics4ID', ''),
('sys', 'site', 'searchEngineUniqueID', ''),
('sys', 'site', 'zaloOfficialAccountID', ''),
('sys', 'site', 'zaloAppID', ''),
('sys', 'site', 'zaloAppSecretKey', ''),
('sys', 'site', 'zaloOAAccessToken', ''),
('sys', 'site', 'zaloOARefreshToken', ''),
('sys', 'site', 'zaloOAAccessTokenTime', '0'),
('sys', 'site', 'metaTagsOgp', '1'),
('sys', 'site', 'pageTitleMode', 'pagetitle'),
('sys', 'site', 'description_length', '170'),
('sys', 'site', 'nv_unickmin', '4'),
('sys', 'site', 'nv_unickmax', '20'),
('sys', 'site', 'nv_upassmin', '8'),
('sys', 'site', 'nv_upassmax', '32'),
('sys', 'site', 'dir_forum', ''),
('sys', 'site', 'nv_unick_type', '4'),
('sys', 'site', 'nv_upass_type', '3'),
('sys', 'site', 'allowmailchange', '1'),
('sys', 'site', 'allowuserpublic', '1'),
('sys', 'site', 'allowquestion', '0'),
('sys', 'site', 'allowloginchange', '0'),
('sys', 'site', 'allowuserlogin', '1'),
('sys', 'site', 'allowuserloginmulti', '0'),
('sys', 'site', 'allowuserreg', '2'),
('sys', 'site', 'is_user_forum', '0'),
('sys', 'site', 'openid_servers', ''),
('sys', 'site', 'openid_processing', 'connect,create,auto'),
('sys', 'site', 'user_check_pass_time', '1800'),
('sys', 'site', 'auto_login_after_reg', '1'),
('sys', 'site', 'whoviewuser', '2'),
('sys', 'site', 'ssl_https', '0'),
('sys', 'site', 'facebook_client_id', ''),
('sys', 'site', 'facebook_client_secret', ''),
('sys', 'site', 'google_client_id', ''),
('sys', 'site', 'google_client_secret', ''),
('sys', 'site', 'referer_blocker', '1'),
('sys', 'site', 'private_site', '1'),
('sys', 'site', 'max_user_admin', '0'),
('sys', 'site', 'max_user_number', '0'),
('sys', 'site', 'captcha_area', 'r,m,p'),
('sys', 'site', 'captcha_type', 'captcha'),
('sys', 'site', 'dkim_included', 'sendmail,mail'),
('sys', 'site', 'smime_included', 'sendmail,mail'),
('sys', 'site', 'nv_csp', 'script-src &#039;self&#039; *.google.com *.google-analytics.com *.googletagmanager.com *.gstatic.com *.facebook.com *.facebook.net *.twitter.com *.zalo.me *.zaloapp.com *.tawk.to *.cloudflareinsights.com &#039;unsafe-inline&#039; &#039;unsafe-hashes&#039; &#039;unsafe-eval&#039;;object-src &#039;self&#039;;style-src &#039;self&#039; *.google.com *.googleapis.com *.tawk.to &#039;unsafe-inline&#039;;img-src &#039;self&#039; data: *.twitter.com *.google.com *.googleapis.com *.gstatic.com *.facebook.com tawk.link *.tawk.to nukeviet.vn *.nukeviet.vn;media-src &#039;self&#039; *.tawk.to;frame-src &#039;self&#039; *.google.com *.youtube.com *.facebook.com *.facebook.net *.twitter.com *.zalo.me *.live.com;font-src &#039;self&#039; *.googleapis.com *.gstatic.com *.tawk.to;connect-src &#039;self&#039; *.zalo.me *.tawk.to wss://*.tawk.to *.ckeditor.com cdn.plyr.io;form-action &#039;self&#039; *.google.com;base-uri &#039;self&#039;;'),
('sys', 'site', 'nv_csp_act', '1'),
('sys', 'site', 'nv_rp', 'no-referrer-when-downgrade, strict-origin-when-cross-origin'),
('sys', 'site', 'nv_rp_act', '1'),
('sys', 'site', 'nv_pp', 'accelerometer=(self), autoplay=(self \"https://youtube.com\" \"https://www.youtube.com\" \"https://*.youtube.com\"), camera=(self), display-capture=(self), encrypted-media=(self), fullscreen=(self \"https://youtube.com\" \"https://www.youtube.com\" \"https://*.youtube.com\"), gamepad=(self), geolocation=(self), gyroscope=(self), hid=(self), identity-credentials-get=(self), idle-detection=(self), local-fonts=(self), magnetometer=(self), microphone=(self), midi=(self), otp-credentials=(self), payment=(self), picture-in-picture=(self \"https://youtube.com\" \"https://www.youtube.com\" \"https://*.youtube.com\"), publickey-credentials-get=(self), screen-wake-lock=(self), serial=(self), storage-access=(self), usb=(self), web-share=(self), window-management=(self), xr-spatial-tracking=(self)'),
('sys', 'site', 'nv_pp_act', '1'),
('sys', 'site', 'nv_fp', 'accelerometer \'self\'; autoplay \'self\' https://youtube.com https://www.youtube.com; camera \'self\'; display-capture \'self\'; encrypted-media \'self\'; fullscreen \'self\' https://youtube.com https://www.youtube.com; gamepad \'self\'; geolocation \'self\'; gyroscope \'self\'; hid \'self\'; identity-credentials-get \'self\'; idle-detection \'self\'; local-fonts \'self\'; magnetometer \'self\'; microphone \'self\'; midi \'self\'; otp-credentials \'self\'; payment \'self\'; picture-in-picture \'self\' https://youtube.com https://www.youtube.com; publickey-credentials-get \'self\'; screen-wake-lock \'self\'; serial \'self\'; storage-access \'self\'; usb \'self\'; web-share \'self\'; window-management \'self\'; xr-spatial-tracking \'self\''),
('sys', 'site', 'nv_fp_act', '1'),
('sys', 'site', 'ogp_image', ''),
('sys', 'site', 'over_capacity', '0'),
('sys', 'site', 'show_folder_size', '0'),
('sys', 'define', 'nv_gfx_num', '6'),
('sys', 'global', 'closed_site', '0'),
('sys', 'global', 'site_reopening_time', '0'),
('sys', 'global', 'notification_active', '1'),
('sys', 'global', 'notification_autodel', '15'),
('sys', 'global', 'site_keywords', 'LaptopStore, laptop gaming, laptop văn phòng, macbook, trả góp 0%, bảo hành chính hãng'),
('sys', 'global', 'block_admin_ip', '0'),
('sys', 'global', 'admfirewall', '0'),
('sys', 'global', 'dump_autobackup', '0'),
('sys', 'global', 'dump_backup_ext', 'gz'),
('sys', 'global', 'dump_backup_day', '30'),
('sys', 'global', 'file_allowed_ext', 'adobe,archives,audio,documents,flash,images,real,video'),
('sys', 'global', 'forbid_extensions', 'htm,html,htmls,js,php,php3,php4,php5,phtml,inc'),
('sys', 'global', 'forbid_mimes', 'application/ecmascript,application/javascript,application/x-javascript,text/ecmascript,text/html,text/javascript,application/x-httpd-php,application/x-httpd-php-source,application/php,application/x-php,text/php,text/x-php'),
('sys', 'global', 'nv_max_size', '41943040'),
('sys', 'global', 'nv_overflow_size', '0'),
('sys', 'global', 'upload_checking_mode', 'strong'),
('sys', 'global', 'upload_alt_require', '1'),
('sys', 'global', 'upload_auto_alt', '1'),
('sys', 'global', 'upload_chunk_size', '0'),
('sys', 'global', 'useactivate', '2'),
('sys', 'global', 'allow_sitelangs', 'vi'),
('sys', 'global', 'read_type', '0'),
('sys', 'global', 'rewrite_enable', '1'),
('sys', 'global', 'rewrite_optional', '0'),
('sys', 'global', 'rewrite_endurl', '/'),
('sys', 'global', 'rewrite_exturl', '.html'),
('sys', 'global', 'rewrite_op_mod', ''),
('sys', 'global', 'autocheckupdate', '1'),
('sys', 'global', 'autoupdatetime', '24'),
('sys', 'global', 'gzip_method', '1'),
('sys', 'global', 'authors_detail_main', '0'),
('sys', 'global', 'spadmin_add_admin', '1'),
('sys', 'global', 'timestamp', '1797694042'),
('sys', 'global', 'version', '4.6.01'),
('sys', 'global', 'cookie_httponly', '1'),
('sys', 'global', 'admin_check_pass_time', '1800'),
('sys', 'global', 'cookie_secure', '0'),
('sys', 'global', 'cookie_SameSite', 'Lax'),
('sys', 'global', 'cookie_share', '0'),
('sys', 'global', 'is_flood_blocker', '1'),
('sys', 'global', 'max_requests_60', '40'),
('sys', 'global', 'max_requests_300', '150'),
('sys', 'global', 'is_login_blocker', '1'),
('sys', 'global', 'login_number_tracking', '5'),
('sys', 'global', 'login_time_tracking', '5'),
('sys', 'global', 'login_time_ban', '30'),
('sys', 'global', 'nv_display_errors_list', '1'),
('sys', 'global', 'display_errors_list', '1'),
('sys', 'global', 'nv_auto_resize', '1'),
('sys', 'global', 'dump_interval', '1'),
('sys', 'global', 'nv_static_url', ''),
('sys', 'global', 'cdn_url', ''),
('sys', 'global', 'two_step_verification', '0'),
('sys', 'global', 'admin_2step_opt', 'code'),
('sys', 'global', 'admin_2step_default', 'code'),
('sys', 'global', 'recaptcha_sitekey', ''),
('sys', 'global', 'recaptcha_secretkey', ''),
('sys', 'global', 'recaptcha_type', 'image'),
('sys', 'global', 'recaptcha_ver', '2'),
('sys', 'global', 'users_special', '0'),
('sys', 'global', 'crosssite_restrict', '1'),
('sys', 'global', 'crosssite_valid_domains', ''),
('sys', 'global', 'crosssite_valid_ips', ''),
('sys', 'global', 'crossadmin_restrict', '1'),
('sys', 'global', 'crossadmin_valid_domains', ''),
('sys', 'global', 'crossadmin_valid_ips', ''),
('sys', 'global', 'domains_whitelist', '[\"youtube.com\",\"www.youtube.com\",\"google.com\",\"www.google.com\",\"drive.google.com\",\"docs.google.com\",\"view.officeapps.live.com\"]'),
('sys', 'global', 'domains_restrict', '1'),
('sys', 'global', 'remote_api_access', '0'),
('sys', 'global', 'remote_api_log', '1'),
('sys', 'global', 'api_check_time', '5'),
('sys', 'global', 'allow_null_origin', '0'),
('sys', 'global', 'ip_allow_null_origin', ''),
('sys', 'global', 'cookie_notice_popup', '0'),
('sys', 'global', 'XSSsanitize', '1'),
('sys', 'global', 'admin_XSSsanitize', '1'),
('sys', 'define', 'nv_gfx_width', '150'),
('sys', 'define', 'nv_gfx_height', '40'),
('sys', 'define', 'nv_max_width', '1500'),
('sys', 'define', 'nv_max_height', '1500'),
('sys', 'define', 'nv_mobile_mode_img', '480'),
('sys', 'define', 'nv_live_cookie_time', '31104000'),
('sys', 'define', 'nv_live_session_time', '0'),
('sys', 'define', 'nv_anti_iframe', '1'),
('sys', 'define', 'nv_anti_agent', '0'),
('sys', 'define', 'nv_allowed_html_tags', 'embed, object, param, a, b, blockquote, br, caption, col, colgroup, div, em, h1, h2, h3, h4, h5, h6, hr, i, img, li, p, span, strong, s, sub, sup, table, tbody, td, th, tr, u, ul, ol, iframe, figure, figcaption, video, audio, source, track, code, pre, mark'),
('sys', 'define', 'nv_debug', '1'),
('vi', 'global', 'site_domain', ''),
('vi', 'global', 'site_name', 'LaptopStore'),
('vi', 'global', 'site_logo', 'uploads/about/logo-laptopstore.png'),
('vi', 'global', 'site_banner', ''),
('vi', 'global', 'site_favicon', ''),
('vi', 'global', 'site_description', 'Chuyên Laptop Gaming, Văn phòng chính hãng giá tốt'),
('vi', 'global', 'site_keywords', 'LaptopStore, laptop gaming, laptop văn phòng, macbook, trả góp 0%, bảo hành chính hãng'),
('vi', 'global', 'theme_type', 'r,d,m'),
('vi', 'global', 'site_theme', 'default'),
('vi', 'global', 'preview_theme', ''),
('vi', 'global', 'user_allowed_theme', ''),
('vi', 'global', 'mobile_theme', 'mobile_default'),
('vi', 'global', 'site_home_module', 'shops'),
('vi', 'global', 'switch_mobi_des', '1'),
('vi', 'global', 'upload_logo', ''),
('vi', 'global', 'upload_logo_pos', 'bottomRight'),
('vi', 'global', 'autologosize1', '50'),
('vi', 'global', 'autologosize2', '40'),
('vi', 'global', 'autologosize3', '30'),
('vi', 'global', 'autologomod', ''),
('vi', 'global', 'name_show', '0'),
('vi', 'global', 'cronjobs_next_time', '1795542175'),
('vi', 'global', 'disable_site_content', '<p>Vì lý do kỹ thuật website tạm ngưng hoạt động. Thành thật xin lỗi các bạn vì sự bất tiện này!</p>'),
('vi', 'seotools', 'prcservice', ''),
('vi', 'about', 'auto_postcomm', '1'),
('vi', 'about', 'allowed_comm', '-1'),
('vi', 'about', 'view_comm', '6'),
('vi', 'about', 'setcomm', '4'),
('vi', 'about', 'activecomm', '0'),
('vi', 'about', 'emailcomm', '0'),
('vi', 'about', 'adminscomm', ''),
('vi', 'about', 'sortcomm', '0'),
('vi', 'about', 'captcha_area_comm', '1'),
('vi', 'about', 'perpagecomm', '5'),
('vi', 'about', 'timeoutcomm', '360'),
('vi', 'about', 'allowattachcomm', '0'),
('vi', 'about', 'alloweditorcomm', '0'),
('vi', 'news', 'indexfile', 'viewcat_main_right'),
('vi', 'news', 'mobile_indexfile', 'viewcat_page_new'),
('vi', 'news', 'per_page', '20'),
('vi', 'news', 'st_links', '10'),
('vi', 'news', 'homewidth', '100'),
('vi', 'news', 'homeheight', '150'),
('vi', 'news', 'blockwidth', '70'),
('vi', 'news', 'blockheight', '75'),
('vi', 'news', 'imagefull', '460'),
('vi', 'news', 'copyright', 'Chú ý: Việc đăng lại bài viết trên website LaptopStore hoặc các phương tiện truyền thông khác mà không ghi rõ nguồn LaptopStore là vi phạm bản quyền.'),
('vi', 'news', 'showtooltip', '1'),
('vi', 'news', 'tooltip_position', 'bottom'),
('vi', 'news', 'tooltip_length', '150'),
('vi', 'news', 'showhometext', '1'),
('vi', 'news', 'timecheckstatus', '0'),
('vi', 'news', 'config_source', '0'),
('vi', 'news', 'show_no_image', ''),
('vi', 'news', 'allowed_rating', '1'),
('vi', 'news', 'allowed_rating_point', '1'),
('vi', 'news', 'facebookappid', ''),
('vi', 'news', 'socialbutton', 'facebook,twitter'),
('vi', 'news', 'alias_lower', '1'),
('vi', 'news', 'tags_alias', '0'),
('vi', 'news', 'auto_tags', '0'),
('vi', 'news', 'tags_remind', '1'),
('vi', 'news', 'keywords_tag', '1'),
('vi', 'news', 'copy_news', '0'),
('vi', 'news', 'structure_upload', 'Ym'),
('vi', 'news', 'imgposition', '2'),
('vi', 'news', 'htmlhometext', '0'),
('vi', 'news', 'order_articles', '0'),
('vi', 'news', 'identify_cat_change', '0'),
('vi', 'news', 'active_history', '0'),
('vi', 'news', 'hide_author', '0'),
('vi', 'news', 'hide_inauthor', '0'),
('vi', 'news', 'elas_use', '0'),
('vi', 'news', 'elas_host', ''),
('vi', 'news', 'elas_port', '9200'),
('vi', 'news', 'elas_index', ''),
('vi', 'news', 'auto_postcomm', '1'),
('vi', 'news', 'allowed_comm', '-1'),
('vi', 'news', 'view_comm', '6'),
('vi', 'news', 'setcomm', '4'),
('vi', 'news', 'activecomm', '1'),
('vi', 'news', 'emailcomm', '0'),
('vi', 'news', 'adminscomm', ''),
('vi', 'news', 'sortcomm', '0'),
('vi', 'news', 'captcha_area_comm', '1'),
('vi', 'news', 'perpagecomm', '5'),
('vi', 'news', 'timeoutcomm', '360'),
('vi', 'news', 'allowattachcomm', '0'),
('vi', 'news', 'alloweditorcomm', '0'),
('vi', 'news', 'frontend_edit_alias', '0'),
('vi', 'news', 'frontend_edit_layout', '1'),
('vi', 'news', 'captcha_type', 'captcha'),
('vi', 'contact', 'bodytext', 'Để không ngừng nâng cao chất lượng dịch vụ và đáp ứng tốt hơn nữa các yêu cầu của Quý khách, chúng tôi mong muốn nhận được các thông tin phản hồi. Nếu Quý khách có bất kỳ thắc mắc hoặc đóng góp nào, xin vui lòng liên hệ với chúng tôi theo thông tin dưới đây. Chúng tôi sẽ phản hồi lại Quý khách trong thời gian sớm nhất.'),
('vi', 'contact', 'sendcopymode', '0'),
('vi', 'contact', 'captcha_type', 'captcha'),
('vi', 'voting', 'difftimeout', '3600'),
('vi', 'voting', 'captcha_type', 'captcha'),
('sys', 'banners', 'captcha_type', 'captcha'),
('vi', 'page', 'auto_postcomm', '1'),
('vi', 'page', 'allowed_comm', '-1'),
('vi', 'page', 'view_comm', '6'),
('vi', 'page', 'setcomm', '4'),
('vi', 'page', 'activecomm', '0'),
('vi', 'page', 'emailcomm', '0'),
('vi', 'page', 'adminscomm', ''),
('vi', 'page', 'sortcomm', '0'),
('vi', 'page', 'captcha_area_comm', '1'),
('vi', 'page', 'perpagecomm', '5'),
('vi', 'page', 'timeoutcomm', '360'),
('vi', 'page', 'allowattachcomm', '0'),
('vi', 'page', 'alloweditorcomm', '0'),
('vi', 'comment', 'captcha_type', 'captcha'),
('vi', 'siteterms', 'auto_postcomm', '1'),
('vi', 'siteterms', 'allowed_comm', '-1'),
('vi', 'siteterms', 'view_comm', '6'),
('vi', 'siteterms', 'setcomm', '4'),
('vi', 'siteterms', 'activecomm', '0'),
('vi', 'siteterms', 'emailcomm', '0'),
('vi', 'siteterms', 'adminscomm', ''),
('vi', 'siteterms', 'sortcomm', '0'),
('vi', 'siteterms', 'captcha_area_comm', '1'),
('vi', 'siteterms', 'perpagecomm', '5'),
('vi', 'siteterms', 'timeoutcomm', '360'),
('vi', 'siteterms', 'allowattachcomm', '0'),
('vi', 'siteterms', 'alloweditorcomm', '0'),
('vi', 'freecontent', 'next_execute', '0'),
('sys', 'site', 'statistics_timezone', 'Asia/Bangkok'),
('sys', 'site', 'site_email', 'webmaster@localhost'),
('sys', 'global', 'error_set_logs', '1'),
('sys', 'global', 'error_send_email', 'webmaster@localhost'),
('sys', 'global', 'site_lang', 'vi'),
('sys', 'global', 'my_domains', 'localhost'),
('sys', 'global', 'cookie_prefix', 'nv4c_f1g1N'),
('sys', 'global', 'session_prefix', 'nv4s_h08DB8'),
('sys', 'global', 'site_timezone', 'byCountry'),
('sys', 'global', 'str_referer_blocker', '0'),
('sys', 'global', 'lang_multi', '1'),
('sys', 'global', 'lang_geo', '0'),
('sys', 'global', 'ftp_server', 'localhost'),
('sys', 'global', 'ftp_port', '21'),
('sys', 'global', 'ftp_user_name', ''),
('sys', 'global', 'trusted_proxies', '[\"127.0.0.0/8\",\"::1\",\"10.0.0.0/8\",\"172.16.0.0/12\",\"192.168.0.0/16\",\"fc00::/7\",\"173.245.48.0/20\",\"103.21.244.0/22\",\"103.22.200.0/22\",\"103.31.4.0/22\",\"141.101.64.0/18\",\"108.162.192.0/18\",\"190.93.240.0/20\",\"188.114.96.0/20\",\"197.234.240.0/22\",\"198.41.128.0/17\",\"162.158.0.0/15\",\"104.16.0.0/13\",\"104.24.0.0/14\",\"172.64.0.0/13\",\"131.0.72.0/22\",\"2400:cb00::/32\",\"2606:4700::/32\",\"2803:f800::/32\",\"2405:b500::/32\",\"2405:8100::/32\",\"2a06:98c0::/29\",\"2c0f:f248::/32\"]'),
('sys', 'global', 'trusted_proxy_enable', '1'),
('sys', 'global', 'ftp_user_pass', 'T26IZb8bY36CX5OKLAxpug,,'),
('sys', 'global', 'ftp_path', '/'),
('sys', 'global', 'ftp_check_login', '0'),
('vi', 'shops', 'image_size', '100x100'),
('vi', 'shops', 'home_data', 'all'),
('vi', 'shops', 'home_view', 'viewgrid'),
('vi', 'shops', 'per_page', '20'),
('vi', 'shops', 'per_row', '3'),
('vi', 'shops', 'money_unit', 'VND'),
('vi', 'shops', 'weight_unit', 'g'),
('vi', 'shops', 'post_auto_member', '0'),
('vi', 'shops', 'auto_check_order', '1'),
('vi', 'shops', 'format_order_id', 'S%06s'),
('vi', 'shops', 'format_code_id', 'S%06s'),
('vi', 'shops', 'facebookappid', ''),
('vi', 'shops', 'active_guest_order', '1'),
('vi', 'shops', 'active_showhomtext', '1'),
('vi', 'shops', 'active_order', '1'),
('vi', 'shops', 'active_order_popup', '1'),
('vi', 'shops', 'active_order_non_detail', '1'),
('vi', 'shops', 'active_price', '1'),
('vi', 'shops', 'active_order_number', '0'),
('vi', 'shops', 'order_day', '0'),
('vi', 'shops', 'order_nexttime', '0'),
('vi', 'shops', 'active_payment', '1'),
('vi', 'shops', 'groups_price', '3'),
('vi', 'shops', 'active_tooltip', '1'),
('vi', 'shops', 'timecheckstatus', '0'),
('vi', 'shops', 'show_product_code', '1'),
('vi', 'shops', 'show_compare', '0'),
('vi', 'shops', 'show_displays', '0'),
('vi', 'shops', 'use_shipping', '0'),
('vi', 'shops', 'use_coupons', '0'),
('vi', 'shops', 'active_wishlist', '1'),
('vi', 'shops', 'active_gift', '1'),
('vi', 'shops', 'active_warehouse', '0'),
('vi', 'shops', 'tags_alias', '0'),
('vi', 'shops', 'auto_tags', '1'),
('vi', 'shops', 'tags_remind', '0'),
('vi', 'shops', 'point_active', '0'),
('vi', 'shops', 'point_conversion', '0'),
('vi', 'shops', 'point_new_order', '0'),
('vi', 'shops', 'money_to_point', '0'),
('vi', 'shops', 'review_active', '1'),
('vi', 'shops', 'review_check', '1'),
('vi', 'shops', 'review_captcha', '1'),
('vi', 'shops', 'group_price', ''),
('vi', 'shops', 'groups_notify', '3'),
('vi', 'shops', 'template_active', '0'),
('vi', 'shops', 'download_active', '0'),
('vi', 'shops', 'download_groups', '6'),
('vi', 'shops', 'saleprice_active', '0'),
('vi', 'shops', 'sortdefault', '0'),
('vi', 'shops', 'alias_lower', '1'),
('vi', 'shops', 'auto_postcomm', '1'),
('vi', 'shops', 'allowed_comm', '-1'),
('vi', 'shops', 'view_comm', '6'),
('vi', 'shops', 'setcomm', '4'),
('vi', 'shops', 'activecomm', '1'),
('vi', 'shops', 'emailcomm', '0'),
('vi', 'shops', 'adminscomm', ''),
('vi', 'shops', 'sortcomm', '0'),
('vi', 'shops', 'captcha', '1'),
('vi', 'shops', 'allowattachcomm', '0'),
('vi', 'shops', 'alloweditorcomm', '0'),
('vi', 'shops', 'captcha_area_comm', '1'),
('vi', 'shops', 'captcha_type_comm', 'captcha'),
('vi', 'shops', 'captcha_type', 'captcha');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_cookies`
--

CREATE TABLE `nv4_cookies` (
  `name` varchar(50) NOT NULL DEFAULT '',
  `value` mediumtext NOT NULL,
  `domain` varchar(100) NOT NULL DEFAULT '',
  `path` varchar(100) NOT NULL DEFAULT '',
  `expires` int(11) NOT NULL DEFAULT 0,
  `secure` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `nv4_cookies`
--

INSERT INTO `nv4_cookies` (`name`, `value`, `domain`, `path`, `expires`, `secure`) VALUES
('nv4c_b1Sp_u_lang', 'v6GAZNcCIBKJ0VUgo1gO8hZRBAc_1PbtneF5UmfgphKUrAOEPan0vSmMarRhnGz00EpU5Fauhv5PV8cunXyCBQ,,', '.api.nukeviet.vn', '/', 1826121522, 0),
('nv4c_b1Sp_statistic_vi', 'MU5u4pQznA4bo1_c-kJ4IEmc1PqnoOXqPNMAU-qD0NhPfrEY2bTTA7O6OyJfTuGehSBIbtY4HhtbJjwJo84_Gg,,', '.api.nukeviet.vn', '/', 1795019322, 0),
('nv4c_b1Sp_nvvithemever', 'YO7UjXIxeXggB_-NTfNqn7hncCgTiNt9eqfUrL0oBY7WllFDJz055FihdPWlo7kkQ2A2a3uFXRpR9dONOD2_aQ,,', '.api.nukeviet.vn', '/', 1826122125, 0);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_counter`
--

CREATE TABLE `nv4_counter` (
  `c_type` varchar(100) NOT NULL,
  `c_val` varchar(100) NOT NULL,
  `last_update` int(11) NOT NULL DEFAULT 0,
  `c_count` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `vi_count` int(11) UNSIGNED NOT NULL DEFAULT 0
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `nv4_counter`
--

INSERT INTO `nv4_counter` (`c_type`, `c_val`, `last_update`, `c_count`, `vi_count`) VALUES
('c_time', 'start', 0, 0, 0),
('c_time', 'last', 0, 1797692878, 0),
('total', 'hits', 1797692878, 80, 80),
('year', '2026', 1797692878, 80, 80),
('year', '2027', 0, 0, 0),
('year', '2028', 0, 0, 0),
('year', '2029', 0, 0, 0),
('year', '2030', 0, 0, 0),
('year', '2031', 0, 0, 0),
('year', '2032', 0, 0, 0),
('year', '2033', 0, 0, 0),
('year', '2034', 0, 0, 0),
('month', 'Jan', 0, 0, 0),
('month', 'Feb', 0, 0, 0),
('month', 'Mar', 0, 0, 0),
('month', 'Apr', 0, 0, 0),
('month', 'May', 0, 0, 0),
('month', 'Jun', 0, 0, 0),
('month', 'Jul', 0, 0, 0),
('month', 'Aug', 0, 0, 0),
('month', 'Sep', 0, 0, 0),
('month', 'Oct', 0, 0, 0),
('month', 'Nov', 1796053965, 37, 37),
('month', 'Dec', 1797692878, 43, 43),
('day', '01', 0, 0, 0),
('day', '02', 0, 0, 0),
('day', '03', 0, 0, 0),
('day', '04', 0, 0, 0),
('day', '05', 0, 0, 0),
('day', '06', 1796538939, 2, 2),
('day', '07', 0, 0, 0),
('day', '08', 0, 0, 0),
('day', '09', 0, 0, 0),
('day', '10', 1796875602, 39, 39),
('day', '11', 0, 0, 0),
('day', '12', 0, 0, 0),
('day', '13', 0, 0, 0),
('day', '14', 0, 0, 0),
('day', '15', 0, 0, 0),
('day', '16', 0, 0, 0),
('day', '17', 0, 0, 0),
('day', '18', 1795021092, 0, 0),
('day', '19', 1797692878, 2, 2),
('day', '20', 0, 0, 0),
('day', '21', 0, 0, 0),
('day', '22', 0, 0, 0),
('day', '23', 0, 0, 0),
('day', '24', 1795539552, 0, 0),
('day', '25', 1795541875, 0, 0),
('day', '26', 0, 0, 0),
('day', '27', 0, 0, 0),
('day', '28', 0, 0, 0),
('day', '29', 1795969824, 0, 0),
('day', '30', 1796053965, 0, 0),
('day', '31', 0, 0, 0),
('dayofweek', 'Sunday', 1796538939, 10, 10),
('dayofweek', 'Monday', 1796053965, 15, 15),
('dayofweek', 'Tuesday', 1795539552, 4, 4),
('dayofweek', 'Wednesday', 1795541875, 6, 6),
('dayofweek', 'Thursday', 1796875602, 43, 43),
('dayofweek', 'Friday', 0, 0, 0),
('dayofweek', 'Saturday', 1797692878, 2, 2),
('hour', '00', 1795541875, 0, 0),
('hour', '01', 1795024922, 0, 0),
('hour', '02', 0, 0, 0),
('hour', '03', 0, 0, 0),
('hour', '04', 0, 0, 0),
('hour', '05', 0, 0, 0),
('hour', '06', 0, 0, 0),
('hour', '07', 0, 0, 0),
('hour', '08', 0, 0, 0),
('hour', '09', 1796871326, 0, 0),
('hour', '10', 1796874864, 0, 0),
('hour', '11', 1796875602, 0, 0),
('hour', '12', 0, 0, 0),
('hour', '13', 1796538939, 0, 0),
('hour', '14', 1796023946, 0, 0),
('hour', '15', 1796025766, 0, 0),
('hour', '16', 1796032558, 0, 0),
('hour', '17', 1796034701, 0, 0),
('hour', '18', 1796039852, 0, 0),
('hour', '19', 1796041922, 0, 0),
('hour', '20', 0, 0, 0),
('hour', '21', 1797690793, 1, 1),
('hour', '22', 1797692878, 1, 1),
('hour', '23', 1795969824, 0, 0),
('bot', 'googlebot', 0, 0, 0),
('bot', 'msnbot', 0, 0, 0),
('bot', 'bingbot', 0, 0, 0),
('bot', 'yahooslurp', 0, 0, 0),
('bot', 'w3cvalidator', 0, 0, 0),
('browser', 'opera', 0, 0, 0),
('browser', 'operamini', 0, 0, 0),
('browser', 'webtv', 0, 0, 0),
('browser', 'explorer', 0, 0, 0),
('browser', 'edge', 1796872591, 11, 11),
('browser', 'pocket', 0, 0, 0),
('browser', 'konqueror', 0, 0, 0),
('browser', 'icab', 0, 0, 0),
('browser', 'omniweb', 0, 0, 0),
('browser', 'firebird', 0, 0, 0),
('browser', 'firefox', 0, 0, 0),
('browser', 'iceweasel', 0, 0, 0),
('browser', 'shiretoko', 0, 0, 0),
('browser', 'mozilla', 1796874639, 36, 36),
('browser', 'amaya', 0, 0, 0),
('browser', 'lynx', 0, 0, 0),
('browser', 'safari', 0, 0, 0),
('browser', 'iphone', 0, 0, 0),
('browser', 'ipod', 0, 0, 0),
('browser', 'ipad', 0, 0, 0),
('browser', 'chrome', 1797692878, 33, 33),
('browser', 'cococ', 0, 0, 0),
('browser', 'android', 0, 0, 0),
('browser', 'googlebot', 0, 0, 0),
('browser', 'yahooslurp', 0, 0, 0),
('browser', 'w3cvalidator', 0, 0, 0),
('browser', 'blackberry', 0, 0, 0),
('browser', 'icecat', 0, 0, 0),
('browser', 'nokias60', 0, 0, 0),
('browser', 'nokia', 0, 0, 0),
('browser', 'msn', 0, 0, 0),
('browser', 'msnbot', 0, 0, 0),
('browser', 'bingbot', 0, 0, 0),
('browser', 'netscape', 0, 0, 0),
('browser', 'galeon', 0, 0, 0),
('browser', 'netpositive', 0, 0, 0),
('browser', 'phoenix', 0, 0, 0),
('browser', 'Mobile', 0, 0, 0),
('browser', 'bots', 0, 0, 0),
('browser', 'Unknown', 0, 0, 0),
('os', 'unknown', 0, 0, 0),
('os', 'win', 0, 0, 0),
('os', 'win10', 1797692878, 80, 80),
('os', 'win8', 0, 0, 0),
('os', 'win7', 0, 0, 0),
('os', 'win2003', 0, 0, 0),
('os', 'winvista', 0, 0, 0),
('os', 'wince', 0, 0, 0),
('os', 'winxp', 0, 0, 0),
('os', 'win2000', 0, 0, 0),
('os', 'apple', 0, 0, 0),
('os', 'linux', 0, 0, 0),
('os', 'os2', 0, 0, 0),
('os', 'beos', 0, 0, 0),
('os', 'iphone', 0, 0, 0),
('os', 'ipod', 0, 0, 0),
('os', 'ipad', 0, 0, 0),
('os', 'blackberry', 0, 0, 0),
('os', 'nokia', 0, 0, 0),
('os', 'freebsd', 0, 0, 0),
('os', 'openbsd', 0, 0, 0),
('os', 'netbsd', 0, 0, 0),
('os', 'sunos', 0, 0, 0),
('os', 'opensolaris', 0, 0, 0),
('os', 'android', 0, 0, 0),
('os', 'irix', 0, 0, 0),
('os', 'palm', 0, 0, 0),
('country', 'AD', 0, 0, 0),
('country', 'AE', 0, 0, 0),
('country', 'AF', 0, 0, 0),
('country', 'AG', 0, 0, 0),
('country', 'AI', 0, 0, 0),
('country', 'AL', 0, 0, 0),
('country', 'AM', 0, 0, 0),
('country', 'AN', 0, 0, 0),
('country', 'AO', 0, 0, 0),
('country', 'AQ', 0, 0, 0),
('country', 'AR', 0, 0, 0),
('country', 'AS', 0, 0, 0),
('country', 'AT', 0, 0, 0),
('country', 'AU', 0, 0, 0),
('country', 'AW', 0, 0, 0),
('country', 'AZ', 0, 0, 0),
('country', 'BA', 0, 0, 0),
('country', 'BB', 0, 0, 0),
('country', 'BD', 0, 0, 0),
('country', 'BE', 0, 0, 0),
('country', 'BF', 0, 0, 0),
('country', 'BG', 0, 0, 0),
('country', 'BH', 0, 0, 0),
('country', 'BI', 0, 0, 0),
('country', 'BJ', 0, 0, 0),
('country', 'BM', 0, 0, 0),
('country', 'BN', 0, 0, 0),
('country', 'BO', 0, 0, 0),
('country', 'BR', 0, 0, 0),
('country', 'BS', 0, 0, 0),
('country', 'BT', 0, 0, 0),
('country', 'BW', 0, 0, 0),
('country', 'BY', 0, 0, 0),
('country', 'BZ', 0, 0, 0),
('country', 'CA', 0, 0, 0),
('country', 'CD', 0, 0, 0),
('country', 'CF', 0, 0, 0),
('country', 'CG', 0, 0, 0),
('country', 'CH', 0, 0, 0),
('country', 'CI', 0, 0, 0),
('country', 'CK', 0, 0, 0),
('country', 'CL', 0, 0, 0),
('country', 'CM', 0, 0, 0),
('country', 'CN', 0, 0, 0),
('country', 'CO', 0, 0, 0),
('country', 'CR', 0, 0, 0),
('country', 'CS', 0, 0, 0),
('country', 'CU', 0, 0, 0),
('country', 'CV', 0, 0, 0),
('country', 'CY', 0, 0, 0),
('country', 'CZ', 0, 0, 0),
('country', 'DE', 0, 0, 0),
('country', 'DJ', 0, 0, 0),
('country', 'DK', 0, 0, 0),
('country', 'DM', 0, 0, 0),
('country', 'DO', 0, 0, 0),
('country', 'DZ', 0, 0, 0),
('country', 'EC', 0, 0, 0),
('country', 'EE', 0, 0, 0),
('country', 'EG', 0, 0, 0),
('country', 'ER', 0, 0, 0),
('country', 'ES', 0, 0, 0),
('country', 'ET', 0, 0, 0),
('country', 'EU', 0, 0, 0),
('country', 'FI', 0, 0, 0),
('country', 'FJ', 0, 0, 0),
('country', 'FK', 0, 0, 0),
('country', 'FM', 0, 0, 0),
('country', 'FO', 0, 0, 0),
('country', 'FR', 0, 0, 0),
('country', 'GA', 0, 0, 0),
('country', 'GB', 0, 0, 0),
('country', 'GD', 0, 0, 0),
('country', 'GE', 0, 0, 0),
('country', 'GF', 0, 0, 0),
('country', 'GH', 0, 0, 0),
('country', 'GI', 0, 0, 0),
('country', 'GL', 0, 0, 0),
('country', 'GM', 0, 0, 0),
('country', 'GN', 0, 0, 0),
('country', 'GP', 0, 0, 0),
('country', 'GQ', 0, 0, 0),
('country', 'GR', 0, 0, 0),
('country', 'GS', 0, 0, 0),
('country', 'GT', 0, 0, 0),
('country', 'GU', 0, 0, 0),
('country', 'GW', 0, 0, 0),
('country', 'GY', 0, 0, 0),
('country', 'HK', 0, 0, 0),
('country', 'HN', 0, 0, 0),
('country', 'HR', 0, 0, 0),
('country', 'HT', 0, 0, 0),
('country', 'HU', 0, 0, 0),
('country', 'ID', 0, 0, 0),
('country', 'IE', 0, 0, 0),
('country', 'IL', 0, 0, 0),
('country', 'IN', 0, 0, 0),
('country', 'IO', 0, 0, 0),
('country', 'IQ', 0, 0, 0),
('country', 'IR', 0, 0, 0),
('country', 'IS', 0, 0, 0),
('country', 'IT', 0, 0, 0),
('country', 'JM', 0, 0, 0),
('country', 'JO', 0, 0, 0),
('country', 'JP', 0, 0, 0),
('country', 'KE', 0, 0, 0),
('country', 'KG', 0, 0, 0),
('country', 'KH', 0, 0, 0),
('country', 'KI', 0, 0, 0),
('country', 'KM', 0, 0, 0),
('country', 'KN', 0, 0, 0),
('country', 'KR', 0, 0, 0),
('country', 'KW', 0, 0, 0),
('country', 'KY', 0, 0, 0),
('country', 'KZ', 0, 0, 0),
('country', 'LA', 0, 0, 0),
('country', 'LB', 0, 0, 0),
('country', 'LC', 0, 0, 0),
('country', 'LI', 0, 0, 0),
('country', 'LK', 0, 0, 0),
('country', 'LR', 0, 0, 0),
('country', 'LS', 0, 0, 0),
('country', 'LT', 0, 0, 0),
('country', 'LU', 0, 0, 0),
('country', 'LV', 0, 0, 0),
('country', 'LY', 0, 0, 0),
('country', 'MA', 0, 0, 0),
('country', 'MC', 0, 0, 0),
('country', 'MD', 0, 0, 0),
('country', 'MG', 0, 0, 0),
('country', 'MH', 0, 0, 0),
('country', 'MK', 0, 0, 0),
('country', 'ML', 0, 0, 0),
('country', 'MM', 0, 0, 0),
('country', 'MN', 0, 0, 0),
('country', 'MO', 0, 0, 0),
('country', 'MP', 0, 0, 0),
('country', 'MQ', 0, 0, 0),
('country', 'MR', 0, 0, 0),
('country', 'MT', 0, 0, 0),
('country', 'MU', 0, 0, 0),
('country', 'MV', 0, 0, 0),
('country', 'MW', 0, 0, 0),
('country', 'MX', 0, 0, 0),
('country', 'MY', 0, 0, 0),
('country', 'MZ', 0, 0, 0),
('country', 'NA', 0, 0, 0),
('country', 'NC', 0, 0, 0),
('country', 'NE', 0, 0, 0),
('country', 'NF', 0, 0, 0),
('country', 'NG', 0, 0, 0),
('country', 'NI', 0, 0, 0),
('country', 'NL', 0, 0, 0),
('country', 'NO', 0, 0, 0),
('country', 'NP', 0, 0, 0),
('country', 'NR', 0, 0, 0),
('country', 'NU', 0, 0, 0),
('country', 'NZ', 0, 0, 0),
('country', 'OM', 0, 0, 0),
('country', 'PA', 0, 0, 0),
('country', 'PE', 0, 0, 0),
('country', 'PF', 0, 0, 0),
('country', 'PG', 0, 0, 0),
('country', 'PH', 0, 0, 0),
('country', 'PK', 0, 0, 0),
('country', 'PL', 0, 0, 0),
('country', 'PR', 0, 0, 0),
('country', 'PS', 0, 0, 0),
('country', 'PT', 0, 0, 0),
('country', 'PW', 0, 0, 0),
('country', 'PY', 0, 0, 0),
('country', 'QA', 0, 0, 0),
('country', 'RE', 0, 0, 0),
('country', 'RO', 0, 0, 0),
('country', 'RU', 0, 0, 0),
('country', 'RW', 0, 0, 0),
('country', 'SA', 0, 0, 0),
('country', 'SB', 0, 0, 0),
('country', 'SC', 0, 0, 0),
('country', 'SD', 0, 0, 0),
('country', 'SE', 0, 0, 0),
('country', 'SG', 0, 0, 0),
('country', 'SI', 0, 0, 0),
('country', 'SK', 0, 0, 0),
('country', 'SL', 0, 0, 0),
('country', 'SM', 0, 0, 0),
('country', 'SN', 0, 0, 0),
('country', 'SO', 0, 0, 0),
('country', 'SR', 0, 0, 0),
('country', 'ST', 0, 0, 0),
('country', 'SV', 0, 0, 0),
('country', 'SY', 0, 0, 0),
('country', 'SZ', 0, 0, 0),
('country', 'TD', 0, 0, 0),
('country', 'TF', 0, 0, 0),
('country', 'TG', 0, 0, 0),
('country', 'TH', 0, 0, 0),
('country', 'TJ', 0, 0, 0),
('country', 'TK', 0, 0, 0),
('country', 'TL', 0, 0, 0),
('country', 'TM', 0, 0, 0),
('country', 'TN', 0, 0, 0),
('country', 'TO', 0, 0, 0),
('country', 'TR', 0, 0, 0),
('country', 'TT', 0, 0, 0),
('country', 'TV', 0, 0, 0),
('country', 'TW', 0, 0, 0),
('country', 'TZ', 0, 0, 0),
('country', 'UA', 0, 0, 0),
('country', 'UG', 0, 0, 0),
('country', 'US', 0, 0, 0),
('country', 'UY', 0, 0, 0),
('country', 'UZ', 0, 0, 0),
('country', 'VA', 0, 0, 0),
('country', 'VC', 0, 0, 0),
('country', 'VE', 0, 0, 0),
('country', 'VG', 0, 0, 0),
('country', 'VI', 0, 0, 0),
('country', 'VN', 0, 0, 0),
('country', 'VU', 0, 0, 0),
('country', 'WS', 0, 0, 0),
('country', 'YE', 0, 0, 0),
('country', 'YT', 0, 0, 0),
('country', 'YU', 0, 0, 0),
('country', 'ZA', 0, 0, 0),
('country', 'ZM', 0, 0, 0),
('country', 'ZW', 0, 0, 0),
('country', 'ZZ', 1797692878, 80, 80),
('country', 'unkown', 0, 0, 0);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_cronjobs`
--

CREATE TABLE `nv4_cronjobs` (
  `id` mediumint(8) UNSIGNED NOT NULL,
  `start_time` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `inter_val` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `inter_val_type` tinyint(1) UNSIGNED NOT NULL DEFAULT 0 COMMENT '0: Lặp lại sau thời điểm bắt đầu thực tế, 1:lặp lại sau thời điểm bắt đầu trong CSDL',
  `run_file` varchar(255) NOT NULL,
  `run_func` varchar(255) NOT NULL,
  `params` varchar(255) DEFAULT NULL,
  `del` tinyint(1) UNSIGNED NOT NULL DEFAULT 0,
  `is_sys` tinyint(1) UNSIGNED NOT NULL DEFAULT 0,
  `act` tinyint(1) UNSIGNED NOT NULL DEFAULT 0,
  `last_time` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `last_result` tinyint(1) UNSIGNED NOT NULL DEFAULT 0,
  `vi_cron_name` varchar(255) NOT NULL DEFAULT ''
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `nv4_cronjobs`
--

INSERT INTO `nv4_cronjobs` (`id`, `start_time`, `inter_val`, `inter_val_type`, `run_file`, `run_func`, `params`, `del`, `is_sys`, `act`, `last_time`, `last_result`, `vi_cron_name`) VALUES
(1, 1795017340, 5, 0, 'online_expired_del.php', 'cron_online_expired_del', '', 0, 1, 1, 1795541875, 1, 'Xóa các dòng ghi trạng thái online đã cũ trong CSDL'),
(2, 1795017340, 1440, 0, 'dump_autobackup.php', 'cron_dump_autobackup', '', 0, 1, 1, 1795531098, 1, 'Tự động lưu CSDL'),
(3, 1795017340, 60, 0, 'temp_download_destroy.php', 'cron_auto_del_temp_download', '', 0, 1, 1, 1795539507, 1, 'Xóa các file tạm trong thư mục tmp'),
(4, 1795017340, 30, 0, 'ip_logs_destroy.php', 'cron_del_ip_logs', '', 0, 1, 1, 1795541875, 1, 'Xóa IP log files, Xóa các file nhật ký truy cập'),
(5, 1795017340, 1440, 0, 'error_log_destroy.php', 'cron_auto_del_error_log', '', 0, 1, 1, 1795531098, 1, 'Xóa các file error_log quá hạn'),
(6, 1795017340, 360, 0, 'error_log_sendmail.php', 'cron_auto_sendmail_error_log', '', 0, 1, 0, 0, 0, 'Gửi email các thông báo lỗi cho admin'),
(7, 1795017340, 60, 0, 'ref_expired_del.php', 'cron_ref_expired_del', '', 0, 1, 1, 1795539507, 1, 'Xóa các referer quá hạn'),
(8, 1795017340, 60, 0, 'check_version.php', 'cron_auto_check_version', '', 0, 1, 1, 1795539507, 1, 'Kiểm tra phiên bản NukeViet'),
(9, 1795017340, 1440, 0, 'notification_autodel.php', 'cron_notification_autodel', '', 0, 1, 1, 1795531098, 1, 'Xóa thông báo cũ');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_extension_files`
--

CREATE TABLE `nv4_extension_files` (
  `idfile` mediumint(8) UNSIGNED NOT NULL,
  `type` varchar(10) NOT NULL DEFAULT 'other',
  `title` varchar(55) NOT NULL DEFAULT '',
  `path` varchar(255) NOT NULL DEFAULT '',
  `lastmodified` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `duplicate` smallint(4) UNSIGNED NOT NULL DEFAULT 0
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `nv4_extension_files`
--

INSERT INTO `nv4_extension_files` (`idfile`, `type`, `title`, `path`, `lastmodified`, `duplicate`) VALUES
(1, 'module', 'shops', 'modules/shops/action_mysql.php', 1795018123, 0),
(2, 'module', 'shops', 'modules/shops/admin/active_pay.php', 1795018123, 0),
(3, 'module', 'shops', 'modules/shops/admin/alias.php', 1795018123, 0),
(4, 'module', 'shops', 'modules/shops/admin/block.php', 1795018123, 0),
(5, 'module', 'shops', 'modules/shops/admin/blockcat.php', 1795018123, 0),
(6, 'module', 'shops', 'modules/shops/admin/carrier.php', 1795018123, 0),
(7, 'module', 'shops', 'modules/shops/admin/carrier_config.php', 1795018123, 0),
(8, 'module', 'shops', 'modules/shops/admin/carrier_config_items.php', 1795018123, 0),
(9, 'module', 'shops', 'modules/shops/admin/cat.php', 1795018123, 0),
(10, 'module', 'shops', 'modules/shops/admin/change_block.php', 1795018123, 0),
(11, 'module', 'shops', 'modules/shops/admin/change_cat.php', 1795018123, 0),
(12, 'module', 'shops', 'modules/shops/admin/change_group.php', 1795018123, 0),
(13, 'module', 'shops', 'modules/shops/admin/change_location.php', 1795018123, 0),
(14, 'module', 'shops', 'modules/shops/admin/change_source.php', 1795018123, 0),
(15, 'module', 'shops', 'modules/shops/admin/chang_block_cat.php', 1795018123, 0),
(16, 'module', 'shops', 'modules/shops/admin/content.php', 1795018123, 0),
(17, 'module', 'shops', 'modules/shops/admin/coupons.php', 1795018123, 0),
(18, 'module', 'shops', 'modules/shops/admin/coupons_view.php', 1795018123, 0),
(19, 'module', 'shops', 'modules/shops/admin/custom_form.php', 1795018123, 0),
(20, 'module', 'shops', 'modules/shops/admin/delmoney.php', 1795018123, 0),
(21, 'module', 'shops', 'modules/shops/admin/delunit.php', 1795018123, 0),
(22, 'module', 'shops', 'modules/shops/admin/delweight.php', 1795018123, 0),
(23, 'module', 'shops', 'modules/shops/admin/del_block_cat.php', 1795018123, 0),
(24, 'module', 'shops', 'modules/shops/admin/del_cat.php', 1795018123, 0),
(25, 'module', 'shops', 'modules/shops/admin/del_content.php', 1795018123, 0),
(26, 'module', 'shops', 'modules/shops/admin/del_group.php', 1795018123, 0),
(27, 'module', 'shops', 'modules/shops/admin/del_location.php', 1795018123, 0),
(28, 'module', 'shops', 'modules/shops/admin/del_source.php', 1795018123, 0),
(29, 'module', 'shops', 'modules/shops/admin/detemplate.php', 1795018123, 0),
(30, 'module', 'shops', 'modules/shops/admin/discounts.php', 1795018123, 0),
(31, 'module', 'shops', 'modules/shops/admin/docpay.php', 1795018123, 0),
(32, 'module', 'shops', 'modules/shops/admin/download.php', 1795018123, 0),
(33, 'module', 'shops', 'modules/shops/admin/exptime.php', 1795018123, 0),
(34, 'module', 'shops', 'modules/shops/admin/fields.php', 1795018123, 0),
(35, 'module', 'shops', 'modules/shops/admin/field_tab.php', 1795018123, 0),
(36, 'module', 'shops', 'modules/shops/admin/getcatalog.php', 1795018123, 0),
(37, 'module', 'shops', 'modules/shops/admin/getgroup.php', 1795018123, 0),
(38, 'module', 'shops', 'modules/shops/admin/getprice.php', 1795018123, 0),
(39, 'module', 'shops', 'modules/shops/admin/group.php', 1795018123, 0),
(40, 'module', 'shops', 'modules/shops/admin/index.html', 1795018123, 0),
(41, 'module', 'shops', 'modules/shops/admin/items.php', 1795018123, 0),
(42, 'module', 'shops', 'modules/shops/admin/keywords.php', 1795018123, 0),
(43, 'module', 'shops', 'modules/shops/admin/list_block.php', 1795018123, 0),
(44, 'module', 'shops', 'modules/shops/admin/list_block_cat.php', 1795018123, 0),
(45, 'module', 'shops', 'modules/shops/admin/list_cat.php', 1795018123, 0),
(46, 'module', 'shops', 'modules/shops/admin/list_group.php', 1795018123, 0),
(47, 'module', 'shops', 'modules/shops/admin/list_location.php', 1795018123, 0),
(48, 'module', 'shops', 'modules/shops/admin/location.php', 1795018123, 0),
(49, 'module', 'shops', 'modules/shops/admin/main.php', 1795018123, 0),
(50, 'module', 'shops', 'modules/shops/admin/money.php', 1795018123, 0),
(51, 'module', 'shops', 'modules/shops/admin/order.php', 1795018123, 0),
(52, 'module', 'shops', 'modules/shops/admin/order_seller.php', 1795018123, 0),
(53, 'module', 'shops', 'modules/shops/admin/or_del.php', 1795018123, 0),
(54, 'module', 'shops', 'modules/shops/admin/or_view.php', 1795018123, 0),
(55, 'module', 'shops', 'modules/shops/admin/point.php', 1795018123, 0),
(56, 'module', 'shops', 'modules/shops/admin/print.php', 1795018123, 0),
(57, 'module', 'shops', 'modules/shops/admin/prounit.php', 1795018123, 0),
(58, 'module', 'shops', 'modules/shops/admin/publtime.php', 1795018123, 0),
(59, 'module', 'shops', 'modules/shops/admin/review.php', 1795018123, 0),
(60, 'module', 'shops', 'modules/shops/admin/seller.php', 1795018123, 0),
(61, 'module', 'shops', 'modules/shops/admin/setting.php', 1795018123, 0),
(62, 'module', 'shops', 'modules/shops/admin/shipping.php', 1795018123, 0),
(63, 'module', 'shops', 'modules/shops/admin/shops.php', 1795018123, 0),
(64, 'module', 'shops', 'modules/shops/admin/tabs.php', 1795018123, 0),
(65, 'module', 'shops', 'modules/shops/admin/tags.php', 1795018123, 0),
(66, 'module', 'shops', 'modules/shops/admin/tagsajax.php', 1795018123, 0),
(67, 'module', 'shops', 'modules/shops/admin/template.php', 1795018123, 0),
(68, 'module', 'shops', 'modules/shops/admin/updateprice.php', 1795018123, 0),
(69, 'module', 'shops', 'modules/shops/admin/view.php', 1795018123, 0),
(70, 'module', 'shops', 'modules/shops/admin/warehouse.php', 1795018123, 0),
(71, 'module', 'shops', 'modules/shops/admin/warehouse_logs.php', 1795018123, 0),
(72, 'module', 'shops', 'modules/shops/admin/weight.php', 1795018123, 0),
(73, 'module', 'shops', 'modules/shops/admin.functions.php', 1795018123, 0),
(74, 'module', 'shops', 'modules/shops/admin.menu.php', 1795018123, 0),
(75, 'module', 'shops', 'modules/shops/blocks/global.block_bxproduct_center.ini', 1795018123, 0),
(76, 'module', 'shops', 'modules/shops/blocks/global.block_bxproduct_center.php', 1795018123, 0),
(77, 'module', 'shops', 'modules/shops/blocks/global.block_cart.php', 1795018123, 0),
(78, 'module', 'shops', 'modules/shops/blocks/global.block_catalogs.ini', 1795018123, 0),
(79, 'module', 'shops', 'modules/shops/blocks/global.block_catalogs.php', 1795018123, 0),
(80, 'module', 'shops', 'modules/shops/blocks/global.block_price_view.ini', 1795018123, 0),
(81, 'module', 'shops', 'modules/shops/blocks/global.block_price_view.php', 1795018123, 0),
(82, 'module', 'shops', 'modules/shops/blocks/global.block_product_center.ini', 1795018123, 0),
(83, 'module', 'shops', 'modules/shops/blocks/global.block_product_center.php', 1795018123, 0),
(84, 'module', 'shops', 'modules/shops/blocks/global.block_relates_product.ini', 1795018123, 0),
(85, 'module', 'shops', 'modules/shops/blocks/global.block_relates_product.php', 1795018123, 0),
(86, 'module', 'shops', 'modules/shops/blocks/global.block_search.php', 1795018123, 0),
(87, 'module', 'shops', 'modules/shops/blocks/index.html', 1795018123, 0),
(88, 'module', 'shops', 'modules/shops/blocks/module.block_filter_product.ini', 1795018123, 0),
(89, 'module', 'shops', 'modules/shops/blocks/module.block_filter_product.php', 1795018123, 0),
(90, 'module', 'shops', 'modules/shops/blocks/module.block_filter_product_cat.ini', 1795018123, 0),
(91, 'module', 'shops', 'modules/shops/blocks/module.block_filter_product_cat.php', 1795018123, 0),
(92, 'module', 'shops', 'modules/shops/blocks/module.block_others_product.php', 1795018123, 0),
(93, 'module', 'shops', 'modules/shops/blocks/module.block_product_center.php', 1795018123, 0),
(94, 'module', 'shops', 'modules/shops/comment.php', 1795018123, 0),
(95, 'module', 'shops', 'modules/shops/fields.check.php', 1795018123, 0),
(96, 'module', 'shops', 'modules/shops/funcs/ajax.php', 1795018123, 0),
(97, 'module', 'shops', 'modules/shops/funcs/blockcat.php', 1795018123, 0),
(98, 'module', 'shops', 'modules/shops/funcs/cart.php', 1795018123, 0),
(99, 'module', 'shops', 'modules/shops/funcs/checkorder.php', 1795018123, 0),
(100, 'module', 'shops', 'modules/shops/funcs/compare.php', 1795018123, 0),
(101, 'module', 'shops', 'modules/shops/funcs/delhis.php', 1795018123, 0),
(102, 'module', 'shops', 'modules/shops/funcs/detail.php', 1795018123, 0),
(103, 'module', 'shops', 'modules/shops/funcs/download.php', 1795018123, 0),
(104, 'module', 'shops', 'modules/shops/funcs/group.php', 1795018123, 0),
(105, 'module', 'shops', 'modules/shops/funcs/history.php', 1795018123, 0),
(106, 'module', 'shops', 'modules/shops/funcs/index.html', 1795018123, 0),
(107, 'module', 'shops', 'modules/shops/funcs/loadcart.php', 1795018123, 0),
(108, 'module', 'shops', 'modules/shops/funcs/main.php', 1795018123, 0),
(109, 'module', 'shops', 'modules/shops/funcs/order.php', 1795018123, 0),
(110, 'module', 'shops', 'modules/shops/funcs/payment.php', 1795018123, 0),
(111, 'module', 'shops', 'modules/shops/funcs/point.php', 1795018123, 0),
(112, 'module', 'shops', 'modules/shops/funcs/print.php', 1795018123, 0),
(113, 'module', 'shops', 'modules/shops/funcs/print_pro.php', 1795018123, 0),
(114, 'module', 'shops', 'modules/shops/funcs/remove.php', 1795018123, 0),
(115, 'module', 'shops', 'modules/shops/funcs/review.php', 1795018123, 0),
(116, 'module', 'shops', 'modules/shops/funcs/rss.php', 1795018123, 0),
(117, 'module', 'shops', 'modules/shops/funcs/search.php', 1795018123, 0),
(118, 'module', 'shops', 'modules/shops/funcs/sendmail.php', 1795018123, 0),
(119, 'module', 'shops', 'modules/shops/funcs/setcart.php', 1795018123, 0),
(120, 'module', 'shops', 'modules/shops/funcs/shippingajax.php', 1795018123, 0),
(121, 'module', 'shops', 'modules/shops/funcs/sitemap.php', 1795018123, 0),
(122, 'module', 'shops', 'modules/shops/funcs/tag.php', 1795018123, 0),
(123, 'module', 'shops', 'modules/shops/funcs/viewcat.php', 1795018123, 0),
(124, 'module', 'shops', 'modules/shops/funcs/wishlist.php', 1795018123, 0),
(125, 'module', 'shops', 'modules/shops/funcs/wishlist_update.php', 1795018123, 0),
(126, 'module', 'shops', 'modules/shops/functions.php', 1795018123, 0),
(127, 'module', 'shops', 'modules/shops/global.functions.php', 1795018123, 0),
(128, 'module', 'shops', 'modules/shops/index.html', 1795018123, 0),
(129, 'module', 'shops', 'modules/shops/language/admin_en.php', 1795018123, 0),
(130, 'module', 'shops', 'modules/shops/language/admin_vi.php', 1795018123, 0),
(131, 'module', 'shops', 'modules/shops/language/data_vi.php', 1795018123, 0),
(132, 'module', 'shops', 'modules/shops/language/en.php', 1795018123, 0),
(133, 'module', 'shops', 'modules/shops/language/index.html', 1795018123, 0),
(134, 'module', 'shops', 'modules/shops/language/vi.php', 1795018123, 0),
(135, 'module', 'shops', 'modules/shops/menu.php', 1795018123, 0),
(136, 'module', 'shops', 'modules/shops/notification.php', 1795018123, 0),
(137, 'module', 'shops', 'modules/shops/rssdata.php', 1795018123, 0),
(138, 'module', 'shops', 'modules/shops/search.php', 1795018123, 0),
(139, 'module', 'shops', 'modules/shops/site.functions.php', 1795018123, 0),
(140, 'module', 'shops', 'modules/shops/siteinfo.php', 1795018123, 0),
(141, 'module', 'shops', 'modules/shops/theme.php', 1795018123, 0),
(142, 'module', 'shops', 'modules/shops/version.php', 1795018123, 0),
(143, 'module', 'shops', 'modules/shops/wallet.admin.php', 1795018123, 0),
(144, 'module', 'shops', 'themes/admin_default/css/shops.css', 1795018123, 0),
(145, 'module', 'shops', 'themes/admin_default/js/content.js', 1795018123, 0),
(146, 'module', 'shops', 'themes/admin_default/js/shops.js', 1795018123, 0),
(147, 'module', 'shops', 'themes/admin_default/modules/shops/block.tpl', 1795018123, 0),
(148, 'module', 'shops', 'themes/admin_default/modules/shops/blockcat.tpl', 1795018123, 0),
(149, 'module', 'shops', 'themes/admin_default/modules/shops/block_cat_list.tpl', 1795018123, 0),
(150, 'module', 'shops', 'themes/admin_default/modules/shops/block_list.tpl', 1795018123, 0),
(151, 'module', 'shops', 'themes/admin_default/modules/shops/carrier.tpl', 1795018123, 0),
(152, 'module', 'shops', 'themes/admin_default/modules/shops/carrier_config.tpl', 1795018123, 0),
(153, 'module', 'shops', 'themes/admin_default/modules/shops/carrier_config_items.tpl', 1795018123, 0),
(154, 'module', 'shops', 'themes/admin_default/modules/shops/cat_add.tpl', 1795018123, 0),
(155, 'module', 'shops', 'themes/admin_default/modules/shops/cat_delete.tpl', 1795018123, 0),
(156, 'module', 'shops', 'themes/admin_default/modules/shops/cat_lists.tpl', 1795018123, 0),
(157, 'module', 'shops', 'themes/admin_default/modules/shops/content.tpl', 1795018123, 0),
(158, 'module', 'shops', 'themes/admin_default/modules/shops/coupons.tpl', 1795018123, 0),
(159, 'module', 'shops', 'themes/admin_default/modules/shops/coupons_view.tpl', 1795018123, 0),
(160, 'module', 'shops', 'themes/admin_default/modules/shops/discounts.tpl', 1795018123, 0),
(161, 'module', 'shops', 'themes/admin_default/modules/shops/docpay.tpl', 1795018123, 0),
(162, 'module', 'shops', 'themes/admin_default/modules/shops/download.tpl', 1795018123, 0),
(163, 'module', 'shops', 'themes/admin_default/modules/shops/email_new_order_payment.tpl', 1795018123, 0),
(164, 'module', 'shops', 'themes/admin_default/modules/shops/fields.tpl', 1795018123, 0),
(165, 'module', 'shops', 'themes/admin_default/modules/shops/field_tab.tpl', 1795018123, 0),
(166, 'module', 'shops', 'themes/admin_default/modules/shops/getprice.tpl', 1795018123, 0),
(167, 'module', 'shops', 'themes/admin_default/modules/shops/group_add.tpl', 1795018123, 0),
(168, 'module', 'shops', 'themes/admin_default/modules/shops/group_delete.tpl', 1795018123, 0),
(169, 'module', 'shops', 'themes/admin_default/modules/shops/group_lists.tpl', 1795018123, 0),
(170, 'module', 'shops', 'themes/admin_default/modules/shops/index.html', 1795018123, 0),
(171, 'module', 'shops', 'themes/admin_default/modules/shops/items.tpl', 1795018123, 0),
(172, 'module', 'shops', 'themes/admin_default/modules/shops/location.tpl', 1795018123, 0),
(173, 'module', 'shops', 'themes/admin_default/modules/shops/location_lists.tpl', 1795018123, 0),
(174, 'module', 'shops', 'themes/admin_default/modules/shops/main.tpl', 1795018123, 0),
(175, 'module', 'shops', 'themes/admin_default/modules/shops/money.tpl', 1795018123, 0),
(176, 'module', 'shops', 'themes/admin_default/modules/shops/order.tpl', 1795018123, 0),
(177, 'module', 'shops', 'themes/admin_default/modules/shops/order_seller.tpl', 1795018123, 0),
(178, 'module', 'shops', 'themes/admin_default/modules/shops/or_view.tpl', 1795018123, 0),
(179, 'module', 'shops', 'themes/admin_default/modules/shops/point.tpl', 1795018123, 0),
(180, 'module', 'shops', 'themes/admin_default/modules/shops/print.tpl', 1795018123, 0),
(181, 'module', 'shops', 'themes/admin_default/modules/shops/prounit.tpl', 1795018123, 0),
(182, 'module', 'shops', 'themes/admin_default/modules/shops/review.tpl', 1795018123, 0),
(183, 'module', 'shops', 'themes/admin_default/modules/shops/seller.tpl', 1795018123, 0),
(184, 'module', 'shops', 'themes/admin_default/modules/shops/setting.tpl', 1795018123, 0),
(185, 'module', 'shops', 'themes/admin_default/modules/shops/shipping.tpl', 1795018123, 0),
(186, 'module', 'shops', 'themes/admin_default/modules/shops/shipping_menu.tpl', 1795018123, 0),
(187, 'module', 'shops', 'themes/admin_default/modules/shops/shops.tpl', 1795018123, 0),
(188, 'module', 'shops', 'themes/admin_default/modules/shops/tabs.tpl', 1795018123, 0),
(189, 'module', 'shops', 'themes/admin_default/modules/shops/tags.tpl', 1795018123, 0),
(190, 'module', 'shops', 'themes/admin_default/modules/shops/tags_lists.tpl', 1795018123, 0),
(191, 'module', 'shops', 'themes/admin_default/modules/shops/template.tpl', 1795018123, 0),
(192, 'module', 'shops', 'themes/admin_default/modules/shops/topics.tpl', 1795018123, 0),
(193, 'module', 'shops', 'themes/admin_default/modules/shops/updateprice.tpl', 1795018123, 0),
(194, 'module', 'shops', 'themes/admin_default/modules/shops/warehouse.tpl', 1795018123, 0),
(195, 'module', 'shops', 'themes/admin_default/modules/shops/warehouse_logs.tpl', 1795018123, 0),
(196, 'module', 'shops', 'themes/admin_default/modules/shops/weight.tpl', 1795018123, 0),
(197, 'module', 'shops', 'themes/default/css/jquery.bxslider.css', 1795018123, 0),
(198, 'module', 'shops', 'themes/default/css/shops.css', 1795018123, 0),
(199, 'module', 'shops', 'themes/default/images/shops/24x24-no.png', 1795018123, 0),
(200, 'module', 'shops', 'themes/default/images/shops/access_head_bg.png', 1795018123, 0),
(201, 'module', 'shops', 'themes/default/images/shops/ajax-loader.gif', 1795018123, 0),
(202, 'module', 'shops', 'themes/default/images/shops/bgbt.png', 1795018123, 0),
(203, 'module', 'shops', 'themes/default/images/shops/bg_divtab.png', 1795018123, 0),
(204, 'module', 'shops', 'themes/default/images/shops/buzz.png', 1795018123, 0),
(205, 'module', 'shops', 'themes/default/images/shops/controls.png', 1795018123, 0),
(206, 'module', 'shops', 'themes/default/images/shops/flickr.png', 1795018123, 0),
(207, 'module', 'shops', 'themes/default/images/shops/google.png', 1795018123, 0),
(208, 'module', 'shops', 'themes/default/images/shops/icon_files/doc.png', 1795018123, 0),
(209, 'module', 'shops', 'themes/default/images/shops/icon_files/document.png', 1795018123, 0),
(210, 'module', 'shops', 'themes/default/images/shops/icon_files/docx.png', 1795018123, 0),
(211, 'module', 'shops', 'themes/default/images/shops/icon_files/odt.png', 1795018123, 0),
(212, 'module', 'shops', 'themes/default/images/shops/icon_files/pdf.png', 1795018123, 0),
(213, 'module', 'shops', 'themes/default/images/shops/icon_files/ppt.png', 1795018123, 0),
(214, 'module', 'shops', 'themes/default/images/shops/icon_files/pptx.png', 1795018123, 0),
(215, 'module', 'shops', 'themes/default/images/shops/icon_files/rar.png', 1795018123, 0),
(216, 'module', 'shops', 'themes/default/images/shops/icon_files/xsl.png', 1795018123, 0),
(217, 'module', 'shops', 'themes/default/images/shops/icon_files/xslx.png', 1795018123, 0),
(218, 'module', 'shops', 'themes/default/images/shops/icon_files/zip.png', 1795018123, 0),
(219, 'module', 'shops', 'themes/default/images/shops/index.html', 1795018123, 0),
(220, 'module', 'shops', 'themes/default/images/shops/jquery.ez-plus.js', 1795018123, 0),
(221, 'module', 'shops', 'themes/default/images/shops/no-image.jpg', 1795018123, 0),
(222, 'module', 'shops', 'themes/default/images/shops/OwlCarousel2/assets/owl.carousel.min.css', 1795018123, 0),
(223, 'module', 'shops', 'themes/default/images/shops/OwlCarousel2/assets/owl.video.play.png', 1795018123, 0),
(224, 'module', 'shops', 'themes/default/images/shops/OwlCarousel2/LICENSE', 1795018123, 0),
(225, 'module', 'shops', 'themes/default/images/shops/OwlCarousel2/owl.carousel.min.js', 1795018123, 0),
(226, 'module', 'shops', 'themes/default/images/shops/previous-next.png', 1795018123, 0),
(227, 'module', 'shops', 'themes/default/images/shops/print.png', 1795018123, 0),
(228, 'module', 'shops', 'themes/default/images/shops/pro_tab.png', 1795018123, 0),
(229, 'module', 'shops', 'themes/default/images/shops/rate/rate-btn2-hover.png', 1795018123, 0),
(230, 'module', 'shops', 'themes/default/images/shops/rate/rate-btn2.png', 1795018123, 0),
(231, 'module', 'shops', 'themes/default/images/shops/rate/rate-btn3-hover.png', 1795018123, 0),
(232, 'module', 'shops', 'themes/default/images/shops/rate/rate-stars.png', 1795018123, 0),
(233, 'module', 'shops', 'themes/default/images/shops/square.jpg', 1795018123, 0),
(234, 'module', 'shops', 'themes/default/images/shops/star-png.png', 1795018123, 0),
(235, 'module', 'shops', 'themes/default/images/shops/star.png', 1795018123, 0),
(236, 'module', 'shops', 'themes/default/images/shops/tiny-slider/index.html', 1795018123, 0),
(237, 'module', 'shops', 'themes/default/images/shops/tiny-slider/min/index.html', 1795018123, 0),
(238, 'module', 'shops', 'themes/default/images/shops/tiny-slider/min/tiny-slider.helper.ie8.js', 1795018123, 0),
(239, 'module', 'shops', 'themes/default/images/shops/tiny-slider/min/tiny-slider.js', 1795018123, 0),
(240, 'module', 'shops', 'themes/default/images/shops/tiny-slider/sourcemaps/index.html', 1795018123, 0),
(241, 'module', 'shops', 'themes/default/images/shops/tiny-slider/sourcemaps/tiny-slider.css.map', 1795018123, 0),
(242, 'module', 'shops', 'themes/default/images/shops/tiny-slider/sourcemaps/tiny-slider.helper.ie8.js.map', 1795018123, 0),
(243, 'module', 'shops', 'themes/default/images/shops/tiny-slider/sourcemaps/tiny-slider.js.map', 1795018123, 0),
(244, 'module', 'shops', 'themes/default/images/shops/tiny-slider/tiny-slider.css', 1795018123, 0),
(245, 'module', 'shops', 'themes/default/images/shops/twitter.png', 1795018123, 0),
(246, 'module', 'shops', 'themes/default/images/shops/zoom-img.png', 1795018123, 0),
(247, 'module', 'shops', 'themes/default/js/jquery.bxslider.min.js', 1795018123, 0),
(248, 'module', 'shops', 'themes/default/js/shops.js', 1795018123, 0),
(249, 'module', 'shops', 'themes/default/modules/shops/block.bxproduct_center.tpl', 1795018123, 0),
(250, 'module', 'shops', 'themes/default/modules/shops/block.cart.tpl', 1795018123, 0),
(251, 'module', 'shops', 'themes/default/modules/shops/block.catalogsv.tpl', 1795018123, 0),
(252, 'module', 'shops', 'themes/default/modules/shops/block.filter_product.tpl', 1795018123, 0),
(253, 'module', 'shops', 'themes/default/modules/shops/block.filter_product_cat.tpl', 1795018123, 0),
(254, 'module', 'shops', 'themes/default/modules/shops/block.others_product.tpl', 1795018123, 0),
(255, 'module', 'shops', 'themes/default/modules/shops/block.price_view.tpl', 1795018123, 0),
(256, 'module', 'shops', 'themes/default/modules/shops/block.product_center.tpl', 1795018123, 0),
(257, 'module', 'shops', 'themes/default/modules/shops/block.search.tpl', 1795018123, 0),
(258, 'module', 'shops', 'themes/default/modules/shops/blockcat.tpl', 1795018123, 0),
(259, 'module', 'shops', 'themes/default/modules/shops/cart.tpl', 1795018123, 0),
(260, 'module', 'shops', 'themes/default/modules/shops/compare.tpl', 1795018123, 0),
(261, 'module', 'shops', 'themes/default/modules/shops/coupons_info.tpl', 1795018123, 0),
(262, 'module', 'shops', 'themes/default/modules/shops/custom_tab_fields.tpl', 1795018123, 0),
(263, 'module', 'shops', 'themes/default/modules/shops/detail.tpl', 1795018123, 0),
(264, 'module', 'shops', 'themes/default/modules/shops/download_content.tpl', 1795018123, 0),
(265, 'module', 'shops', 'themes/default/modules/shops/email_new_order.tpl', 1795018123, 0),
(266, 'module', 'shops', 'themes/default/modules/shops/history_order.tpl', 1795018123, 0),
(267, 'module', 'shops', 'themes/default/modules/shops/index.html', 1795018123, 0),
(268, 'module', 'shops', 'themes/default/modules/shops/main.tpl', 1795018123, 0),
(269, 'module', 'shops', 'themes/default/modules/shops/main_cat.tpl', 1795018123, 0),
(270, 'module', 'shops', 'themes/default/modules/shops/order.tpl', 1795018123, 0),
(271, 'module', 'shops', 'themes/default/modules/shops/payment.tpl', 1795018123, 0),
(272, 'module', 'shops', 'themes/default/modules/shops/point.tpl', 1795018123, 0),
(273, 'module', 'shops', 'themes/default/modules/shops/print.tpl', 1795018123, 0),
(274, 'module', 'shops', 'themes/default/modules/shops/print_pro.tpl', 1795018123, 0),
(275, 'module', 'shops', 'themes/default/modules/shops/review_content.tpl', 1795018123, 0),
(276, 'module', 'shops', 'themes/default/modules/shops/review_list.tpl', 1795018123, 0),
(277, 'module', 'shops', 'themes/default/modules/shops/search.tpl', 1795018123, 0),
(278, 'module', 'shops', 'themes/default/modules/shops/tag.tpl', 1795018123, 0),
(279, 'module', 'shops', 'themes/default/modules/shops/viewcat.tpl', 1795018123, 0),
(280, 'module', 'shops', 'themes/default/modules/shops/viewgird.tpl', 1795018123, 0),
(281, 'module', 'shops', 'themes/default/modules/shops/viewlist.tpl', 1795018123, 0),
(282, 'module', 'shops', 'themes/default/modules/shops/wishlist.tpl', 1795018123, 0),
(283, 'module', 'shops', 'uploads/shops/2015_05/giay-bup-be-ngoi-sao-nhap-khau.jpg', 1795018123, 0),
(284, 'module', 'shops', 'assets/shops/2015_05/giay-bup-be-ngoi-sao-nhap-khau.jpg', 1795018123, 0);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_ips`
--

CREATE TABLE `nv4_ips` (
  `id` mediumint(8) NOT NULL,
  `type` tinyint(4) UNSIGNED NOT NULL DEFAULT 0,
  `ip` varchar(32) DEFAULT NULL,
  `mask` tinyint(4) UNSIGNED NOT NULL DEFAULT 0,
  `area` tinyint(3) NOT NULL,
  `begintime` int(11) DEFAULT NULL,
  `endtime` int(11) DEFAULT NULL,
  `notice` varchar(255) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `nv4_ips`
--

INSERT INTO `nv4_ips` (`id`, `type`, `ip`, `mask`, `area`, `begintime`, `endtime`, `notice`) VALUES
(1, 1, '::1', 0, 1, 1795017408, 0, '');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_language`
--

CREATE TABLE `nv4_language` (
  `id` mediumint(8) UNSIGNED NOT NULL,
  `idfile` mediumint(8) UNSIGNED NOT NULL DEFAULT 0,
  `langtype` varchar(50) NOT NULL DEFAULT 'lang_module',
  `lang_key` varchar(50) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_language_file`
--

CREATE TABLE `nv4_language_file` (
  `idfile` mediumint(8) UNSIGNED NOT NULL,
  `module` varchar(50) NOT NULL,
  `admin_file` varchar(200) NOT NULL DEFAULT '0',
  `langtype` varchar(50) NOT NULL DEFAULT 'lang_module'
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_logs`
--

CREATE TABLE `nv4_logs` (
  `id` int(11) NOT NULL,
  `lang` varchar(10) NOT NULL,
  `module_name` varchar(50) NOT NULL,
  `name_key` varchar(255) NOT NULL,
  `note_action` text NOT NULL,
  `link_acess` varchar(255) DEFAULT '',
  `userid` mediumint(8) UNSIGNED NOT NULL,
  `log_time` int(11) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `nv4_logs`
--

INSERT INTO `nv4_logs` (`id`, `lang`, `module_name`, `name_key`, `note_action`, `link_acess`, `userid`, `log_time`) VALUES
(1, 'vi', 'login', '[admin] Đăng nhập', ' Client IP:::1', '', 0, 1795017436),
(2, 'vi', 'login', '[admin] Thoát khỏi tài khoản Quản trị', ' Client IP:::1', '', 1, 1795017999),
(3, 'vi', 'login', '[admin] Đăng nhập', ' Client IP:::1', '', 0, 1795018017),
(4, 'vi', 'modules', 'Thiết lập module mới shops', '', '', 1, 1795018154),
(5, 'vi', 'modules', 'Sửa module &ldquo;shops&rdquo;', '', '', 1, 1795018220),
(6, 'vi', 'shops', 'log_del_product', 'id 11', '', 1, 1795018681),
(7, 'vi', 'shops', 'log_del_product', 'id 10', '', 1, 1795018682),
(8, 'vi', 'about', 'Edit', 'ID: 1', '', 1, 1795019354),
(9, 'vi', 'about', 'Edit', 'ID: 1', '', 1, 1795019496),
(10, 'vi', 'modules', 'Thiết lập module mới tragop', '', '', 1, 1795020902),
(11, 'vi', 'modules', 'Sửa module &ldquo;tragop&rdquo;', '', '', 1, 1795020969),
(12, 'vi', 'menu', 'Edit menu', 'Menu id: 1', '', 1, 1795021260),
(13, 'vi', 'menu', 'Edit menu', 'Menu id: 1', '', 1, 1795021271),
(14, 'vi', 'menu', 'Edit menu', 'Menu id: 1', '', 1, 1795021284),
(15, 'vi', 'webtools', 'Dọn dẹp hệ thống', 'clearcache, clearfiletemp, clearerrorlogs, clearip_logs', '', 1, 1795021771),
(16, 'vi', 'menu', 'Inactive row menu', 'Row menu id: 104', '', 1, 1795022746),
(17, 'vi', 'menu', 'Inactive row menu', 'Row menu id: 102', '', 1, 1795022748),
(18, 'vi', 'menu', 'Active row menu', 'Row menu id: 102', '', 1, 1795022796),
(19, 'vi', 'menu', 'Inactive row menu', 'Row menu id: 94', '', 1, 1795022818),
(20, 'vi', 'menu', 'Inactive row menu', 'Row menu id: 96', '', 1, 1795022822),
(21, 'vi', 'menu', 'Inactive row menu', 'Row menu id: 97', '', 1, 1795022824),
(22, 'vi', 'menu', 'Inactive row menu', 'Row menu id: 98', '', 1, 1795022826),
(23, 'vi', 'menu', 'Inactive row menu', 'Row menu id: 99', '', 1, 1795022829),
(24, 'vi', 'menu', 'Inactive row menu', 'Row menu id: 100', '', 1, 1795022831),
(25, 'vi', 'menu', 'Inactive row menu', 'Row menu id: 101', '', 1, 1795022833),
(26, 'vi', 'menu', 'Inactive row menu', 'Row menu id: 102', '', 1, 1795022836),
(27, 'vi', 'themes', 'Thiết lập layout theme: \"default\"', '', '', 1, 1795022965),
(28, 'vi', 'themes', 'Sửa block', 'Name : Contact Default', '', 1, 1795023044),
(29, 'vi', 'contact', 'log_edit_row', 'id: 1 Phòng Chăm sóc khách hàng', '', 1, 1795023181),
(30, 'vi', 'themes', 'Thêm block', 'Name : Danh mục Laptop', '', 1, 1795023685),
(31, 'vi', 'themes', 'Thêm block', 'Name : Giỏ hàng của bạn', '', 1, 1795023751),
(32, 'vi', 'menu', 'Inactive row menu', 'Row menu id: 103', '', 1, 1795023820),
(33, 'vi', 'about', 'Edit', 'ID: 1', '', 1, 1795024130),
(34, 'vi', 'about', 'Edit', 'ID: 2', '', 1, 1795024200),
(35, 'vi', 'about', 'Edit', 'ID: 3', '', 1, 1795024217),
(36, 'vi', 'about', 'Edit', 'ID: 4', '', 1, 1795024235),
(37, 'vi', 'about', 'Edit', 'ID: 5', '', 1, 1795024249),
(38, 'vi', 'about', 'Delete', 'ID: 6', '', 1, 1795024256),
(39, 'vi', 'about', 'Delete', 'ID: 8', '', 1, 1795024258),
(40, 'vi', 'about', 'Delete', 'ID: 7', '', 1, 1795024259),
(41, 'vi', 'themes', 'Thêm block', 'Name : global block search', '', 1, 1795024860),
(42, 'vi', 'themes', 'Sửa block', 'Name : Tìm kiếm sản phẩm', '', 1, 1795024884),
(43, 'vi', 'themes', 'Sửa block', 'Name : Các chuyên mục chính', '', 1, 1795024935),
(44, 'vi', 'themes', 'Thêm block', 'Name : CHÍNH SÁCH KHÁCH HÀNG', '', 1, 1795025078),
(45, 'vi', 'themes', 'Sửa block', 'Name : CHÍNH SÁCH KHÁCH HÀNG', '', 1, 1795025103),
(46, 'vi', 'themes', 'Sửa block', 'Name : Công ty chủ quản', '', 1, 1795025144),
(47, 'vi', 'themes', 'Sửa block', 'Name : Copyright', '', 1, 1795025161),
(48, 'vi', 'users', '[admin] Đăng nhập theo kiểu thông thường', ' Client IP:::1', '', 0, 1795540272),
(49, 'vi', 'login', '[admin] Đăng nhập Thất bại', ' Client IP:::1', '', 0, 1795540339),
(50, 'vi', 'login', '[admin] Đăng nhập', ' Client IP:::1', '', 0, 1795540343),
(51, 'vi', 'users', '[admin] Đăng nhập theo kiểu thông thường', ' Client IP:::1', '', 0, 1795540400),
(52, 'vi', 'login', '[admin] Đăng nhập Thất bại', ' Client IP:::1', '', 0, 1795540588),
(53, 'vi', 'login', '[admin] Đăng nhập Thất bại', ' Client IP:::1', '', 0, 1795540590),
(54, 'vi', 'login', '[admin] Đăng nhập Thất bại', ' Client IP:::1', '', 0, 1795540594),
(55, 'vi', 'login', '[admin] Đăng nhập', ' Client IP:::1', '', 0, 1795540598),
(56, 'vi', 'themes', 'Thiết lập layout theme: \"default\"', '', '', 1, 1795540739),
(57, 'vi', 'themes', 'Thiết lập layout theme: \"default\"', '', '', 1, 1795540755),
(58, 'vi', 'themes', 'Thiết lập layout theme: \"default\"', '', '', 1, 1795540773),
(59, 'vi', 'themes', 'Thiết lập layout theme: \"default\"', '', '', 1, 1795540793),
(60, 'vi', 'themes', 'Thiết lập layout theme: \"default\"', '', '', 1, 1795540928),
(61, 'vi', 'themes', 'Thêm block', 'Name : GIới thiệu chung', '', 1, 1795541128),
(62, 'vi', 'themes', 'Sửa block', 'Name : GIới thiệu chung', '', 1, 1795541184),
(63, 'vi', 'login', '[2023601591] Đăng nhập Thất bại', ' Client IP:::1', '', 0, 1795969028),
(64, 'vi', 'login', '[ad] Đăng nhập Thất bại', ' Client IP:::1', '', 0, 1795969032),
(65, 'vi', 'login', '[admin] Đăng nhập Thất bại', ' Client IP:::1', '', 0, 1795969037),
(66, 'vi', 'login', '[admin] Đăng nhập', ' Client IP:::1', '', 0, 1795969041),
(67, 'vi', 'login', '[admin] Đăng nhập', ' Client IP:::1', '', 0, 1796019195),
(68, 'vi', 'users', '[admin] Đăng nhập theo kiểu thông thường', ' Client IP:::1', '', 0, 1796021184),
(69, 'vi', 'login', '[admin] Đăng nhập', ' Client IP:::1', '', 0, 1796021903),
(70, 'vi', 'login', '[admin] Đăng nhập', ' Client IP:::1', '', 0, 1796021911),
(71, 'vi', 'webtools', 'Dọn dẹp hệ thống', 'clearcache', '', 1, 1796021971),
(72, 'vi', 'users', '[admin] Thoát khỏi tài khoản thành viên', ' Client IP:::1', '', 0, 1796025766),
(73, 'vi', 'login', '[admin] Đăng nhập', ' Client IP:::1', '', 0, 1796031687),
(74, 'vi', 'login', '[admin] Thoát khỏi tài khoản Quản trị', ' Client IP:::1', '', 1, 1796032216),
(75, 'vi', 'users', '[admin] Đăng nhập theo kiểu thông thường', ' Client IP:::1', '', 0, 1796032517),
(76, 'vi', 'login', '[admin] Đăng nhập', ' Client IP:::1', '', 0, 1796032556),
(77, 'vi', 'login', '[admin] Đăng nhập', ' Client IP:::1', '', 0, 1796032817),
(78, 'vi', 'modules', 'Thiết lập module mới tuvan', '', '', 1, 1796032837),
(79, 'vi', 'modules', 'Sửa module &ldquo;tuvan&rdquo;', '', '', 1, 1796032932),
(80, 'vi', 'webtools', 'Dọn dẹp hệ thống', 'clearcache', '', 1, 1796033082),
(81, 'vi', 'menu', 'Edit menu', 'Menu id: 1', '', 1, 1796033217),
(82, 'vi', 'menu', 'Edit menu', 'Menu id: 1', '', 1, 1796033272),
(83, 'vi', 'menu', 'Edit menu', 'Menu id: 1', '', 1, 1796033286),
(84, 'vi', 'menu', 'Edit menu', 'Menu id: 1', '', 1, 1796033306),
(85, 'vi', 'menu', 'Edit menu', 'Menu id: 1', '', 1, 1796033329),
(86, 'vi', 'menu', 'delete menu id: 1', 'Top Menu', '', 1, 1796033597),
(87, 'vi', 'menu', 'Add menu', 'Menu id: 2', '', 1, 1796033766),
(88, 'vi', 'menu', 'Edit menu', 'Menu id: 2', '', 1, 1796033847),
(89, 'vi', 'menu', 'Inactive row menu', 'Row menu id: 205', '', 1, 1796033903),
(90, 'vi', 'menu', 'Inactive row menu', 'Row menu id: 206', '', 1, 1796033911),
(91, 'vi', 'menu', 'Inactive row menu', 'Row menu id: 207', '', 1, 1796033916),
(92, 'vi', 'menu', 'Inactive row menu', 'Row menu id: 208', '', 1, 1796033927),
(93, 'vi', 'menu', 'Inactive row menu', 'Row menu id: 209', '', 1, 1796033931),
(94, 'vi', 'menu', 'Inactive row menu', 'Row menu id: 199', '', 1, 1796033949),
(95, 'vi', 'menu', 'Inactive row menu', 'Row menu id: 201', '', 1, 1796034580),
(96, 'vi', 'menu', 'Inactive row menu', 'Row menu id: 202', '', 1, 1796034584),
(97, 'vi', 'menu', 'Inactive row menu', 'Row menu id: 203', '', 1, 1796034592),
(98, 'vi', 'menu', 'Change weight row menu', 'Row menu id: 210, new weight: 1', '', 1, 1796034615),
(99, 'vi', 'menu', 'Change weight row menu', 'Row menu id: 211, new weight: 2', '', 1, 1796034626),
(100, 'vi', 'menu', 'Change weight row menu', 'Row menu id: 212, new weight: 3', '', 1, 1796034629),
(101, 'vi', 'menu', 'Add row menu', 'Row menu id: 213 of Menu id: 2', '', 1, 1796034691),
(102, 'vi', 'users', 'Kích hoạt tài khoản', 'userid: 2 - username: Hocvo', '', 1, 1796034802),
(103, 'vi', 'webtools', 'Dọn dẹp hệ thống', 'clearcache', '', 1, 1796034867),
(104, 'vi', 'menu', 'Edit row menu', 'Row menu id: 212', '', 1, 1796034975),
(105, 'vi', 'webtools', 'Dọn dẹp hệ thống', 'clearcache', '', 1, 1796035044),
(106, 'vi', 'menu', 'Edit menu', 'Menu id: 2', '', 1, 1796035430),
(107, 'vi', 'menu', 'Edit menu', 'Menu id: 2', '', 1, 1796035525),
(108, 'vi', 'menu', 'Edit menu', 'Menu id: 2', '', 1, 1796035542),
(109, 'vi', 'menu', 'Edit menu', 'Menu id: 2', '', 1, 1796035547),
(110, 'vi', 'modules', 'Sửa module &ldquo;tuvan&rdquo;', '', '', 1, 1796035603),
(111, 'vi', 'menu', 'Edit menu', 'Menu id: 2', '', 1, 1796035631),
(112, 'vi', 'menu', 'Del row menu', 'Row menu id: 336,338,339,340,342,343,344,345,346', '', 1, 1796035708),
(113, 'vi', 'menu', 'Edit menu', 'Menu id: 2', '', 1, 1796035774),
(114, 'vi', 'webtools', 'Dọn dẹp hệ thống', 'clearcache', '', 1, 1796035890),
(115, 'vi', 'menu', 'Del row menu', 'Row menu id: 365', '', 1, 1796036147),
(116, 'vi', 'menu', 'Edit menu', 'Menu id: 2', '', 1, 1796036168),
(117, 'vi', 'themes', 'Sửa block', 'Name : Menu Site', '', 1, 1796036539),
(118, 'vi', 'menu', 'Inactive row menu', 'Row menu id: 368', '', 1, 1796036568),
(119, 'vi', 'menu', 'Inactive row menu', 'Row menu id: 369', '', 1, 1796036574),
(120, 'vi', 'menu', 'Inactive row menu', 'Row menu id: 370', '', 1, 1796036578),
(121, 'vi', 'menu', 'Inactive row menu', 'Row menu id: 371', '', 1, 1796036581),
(122, 'vi', 'menu', 'Inactive row menu', 'Row menu id: 372', '', 1, 1796036584),
(123, 'vi', 'menu', 'Inactive row menu', 'Row menu id: 373', '', 1, 1796036596),
(124, 'vi', 'menu', 'Inactive row menu', 'Row menu id: 374', '', 1, 1796036599),
(125, 'vi', 'menu', 'Inactive row menu', 'Row menu id: 375', '', 1, 1796036606),
(126, 'vi', 'menu', 'Inactive row menu', 'Row menu id: 376', '', 1, 1796036611),
(127, 'vi', 'menu', 'Inactive row menu', 'Row menu id: 377', '', 1, 1796036614),
(128, 'vi', 'menu', 'Inactive row menu', 'Row menu id: 378', '', 1, 1796036617),
(129, 'vi', 'menu', 'Change weight row menu', 'Row menu id: 379, new weight: 1', '', 1, 1796036622),
(130, 'vi', 'menu', 'Change weight row menu', 'Row menu id: 380, new weight: 2', '', 1, 1796036625),
(131, 'vi', 'menu', 'Change weight row menu', 'Row menu id: 381, new weight: 3', '', 1, 1796036628),
(132, 'vi', 'menu', 'Inactive row menu', 'Row menu id: 367', '', 1, 1796037265),
(133, 'vi', 'menu', 'Active row menu', 'Row menu id: 369', '', 1, 1796037276),
(134, 'vi', 'menu', 'Change weight row menu', 'Row menu id: 369, new weight: 5', '', 1, 1796037284),
(135, 'vi', 'webtools', 'Dọn dẹp hệ thống', 'clearcache', '', 1, 1796039693),
(136, 'vi', 'webtools', 'Dọn dẹp hệ thống', 'clearcache', '', 1, 1796039696),
(137, 'vi', 'webtools', 'Dọn dẹp hệ thống', 'clearcache', '', 1, 1796039841),
(138, 'vi', 'webtools', 'Dọn dẹp hệ thống', 'clearcache', '', 1, 1796039845),
(139, 'vi', 'webtools', 'Dọn dẹp hệ thống', 'clearcache', '', 1, 1796040584),
(140, 'vi', 'webtools', 'Dọn dẹp hệ thống', 'clearcache', '', 1, 1796040966),
(141, 'vi', 'webtools', 'Dọn dẹp hệ thống', 'clearcache', '', 1, 1796041191),
(142, 'vi', 'menu', 'Add row menu', 'Row menu id: 382 of Menu id: 2', '', 1, 1796041898),
(143, 'vi', 'menu', 'Edit row menu', 'Row menu id: 382', '', 1, 1796041912),
(144, 'vi', 'webtools', 'Dọn dẹp hệ thống', 'clearcache', '', 1, 1796041919),
(145, 'vi', 'login', '[admin] Đăng nhập', ' Client IP:::1', '', 0, 1796053987),
(146, 'vi', 'login', '[admin] Thoát khỏi tài khoản Quản trị', ' Client IP:::1', '', 1, 1796054325),
(147, 'vi', 'login', '[admin] Đăng nhập', ' Client IP:::1', '', 0, 1796054339),
(148, 'vi', 'login', '[admin] Đăng nhập', ' Client IP:::1', '', 0, 1796536700),
(149, 'vi', 'modules', 'Thiết lập module mới baohanh', '', '', 1, 1796536766),
(150, 'vi', 'modules', 'Thiết lập module mới sosanh', '', '', 1, 1796536772),
(151, 'vi', 'webtools', 'Dọn dẹp hệ thống', 'clearcache', '', 1, 1796536829),
(152, 'vi', 'menu', 'Change weight row menu', 'Row menu id: 366, new weight: 1', '', 1, 1796537018),
(153, 'vi', 'menu', 'Edit menu', 'Menu id: 2', '', 1, 1796537060),
(154, 'vi', 'menu', 'Inactive row menu', 'Row menu id: 384', '', 1, 1796537080),
(155, 'vi', 'menu', 'Inactive row menu', 'Row menu id: 385', '', 1, 1796537083),
(156, 'vi', 'menu', 'Inactive row menu', 'Row menu id: 387', '', 1, 1796537091),
(157, 'vi', 'menu', 'Inactive row menu', 'Row menu id: 388', '', 1, 1796537095),
(158, 'vi', 'menu', 'Inactive row menu', 'Row menu id: 389', '', 1, 1796537099),
(159, 'vi', 'menu', 'Inactive row menu', 'Row menu id: 390', '', 1, 1796537103),
(160, 'vi', 'menu', 'Inactive row menu', 'Row menu id: 391', '', 1, 1796537107),
(161, 'vi', 'menu', 'Inactive row menu', 'Row menu id: 392', '', 1, 1796537111),
(162, 'vi', 'menu', 'Inactive row menu', 'Row menu id: 393', '', 1, 1796537116),
(163, 'vi', 'menu', 'Inactive row menu', 'Row menu id: 394', '', 1, 1796537120),
(164, 'vi', 'menu', 'Inactive row menu', 'Row menu id: 395', '', 1, 1796537124),
(165, 'vi', 'menu', 'Change weight row menu', 'Row menu id: 396, new weight: 3', '', 1, 1796537167),
(166, 'vi', 'menu', 'Change weight row menu', 'Row menu id: 396, new weight: 2', '', 1, 1796537170),
(167, 'vi', 'menu', 'Change weight row menu', 'Row menu id: 398, new weight: 3', '', 1, 1796537176),
(168, 'vi', 'menu', 'Change weight row menu', 'Row menu id: 400, new weight: 4', '', 1, 1796537182),
(169, 'vi', 'menu', 'Change weight row menu', 'Row menu id: 397, new weight: 5', '', 1, 1796537189),
(170, 'vi', 'menu', 'Change weight row menu', 'Row menu id: 399, new weight: 6', '', 1, 1796537192),
(171, 'vi', 'menu', 'Change weight row menu', 'Row menu id: 386, new weight: 7', '', 1, 1796537197),
(172, 'vi', 'menu', 'Add row menu', 'Row menu id: 401 of Menu id: 2', '', 1, 1796537390),
(173, 'vi', 'menu', 'Edit row menu', 'Row menu id: 401', '', 1, 1796537413),
(174, 'vi', 'menu', 'Change weight row menu', 'Row menu id: 401, new weight: 8', '', 1, 1796537419),
(175, 'vi', 'webtools', 'Dọn dẹp hệ thống', 'clearcache', '', 1, 1796537438),
(176, 'vi', 'webtools', 'Dọn dẹp hệ thống', 'clearcache', '', 1, 1796537661),
(177, 'vi', 'webtools', 'Dọn dẹp hệ thống', 'clearcache', '', 1, 1796537706),
(178, 'vi', 'menu', 'Edit row menu', 'Row menu id: 401', '', 1, 1796537862),
(179, 'vi', 'webtools', 'Dọn dẹp hệ thống', 'clearcache', '', 1, 1796537870),
(180, 'vi', 'webtools', 'Dọn dẹp hệ thống', 'clearcache', '', 1, 1796538051),
(181, 'vi', 'webtools', 'Dọn dẹp hệ thống', 'clearcache', '', 1, 1796538054),
(182, 'vi', 'modules', 'Sửa module &ldquo;sosanh&rdquo;', '', '', 1, 1796538167),
(183, 'vi', 'webtools', 'Dọn dẹp hệ thống', 'clearcache', '', 1, 1796538247),
(184, 'vi', 'webtools', 'Dọn dẹp hệ thống', 'clearcache', '', 1, 1796538251),
(185, 'vi', 'webtools', 'Dọn dẹp hệ thống', 'clearcache', '', 1, 1796538947),
(186, 'vi', 'webtools', 'Dọn dẹp hệ thống', 'clearcache', '', 1, 1796538954),
(187, 'vi', 'modules', 'Sửa module &ldquo;sosanh&rdquo;', '', '', 1, 1796538979),
(188, 'vi', 'modules', 'Sửa module &ldquo;tuvan&rdquo;', '', '', 1, 1796539000),
(189, 'vi', 'users', '[admin] Đăng nhập theo kiểu thông thường', ' Client IP:::1', '', 0, 1796870796),
(190, 'vi', 'users', '[admin] Đăng nhập theo kiểu thông thường', ' Client IP:::1', '', 0, 1796871473),
(191, 'vi', 'login', '[admin] Đăng nhập', ' Client IP:::1', '', 0, 1796871489),
(192, 'vi', 'webtools', 'Dọn dẹp hệ thống', 'clearcache, clearfiletemp, clearerrorlogs, clearip_logs', '', 1, 1796871532),
(193, 'vi', 'themes', 'Thêm block', 'Name : global theme switch', '', 1, 1796871626),
(194, 'vi', 'menu', 'Inactive row menu', 'Row menu id: 401', '', 1, 1796871682),
(195, 'vi', 'users', '[admin] Đăng nhập theo kiểu thông thường', ' Client IP:::1', '', 0, 1797691243),
(196, 'vi', 'login', '[admin] Đăng nhập', ' Client IP:::1', '', 0, 1797691279),
(197, 'vi', 'shops', 'log_del_catalog', 'id 5', '', 1, 1797691804),
(198, 'vi', 'webtools', 'Dọn dẹp hệ thống', 'clearcache', '', 1, 1797692906),
(199, 'vi', 'webtools', 'Dọn dẹp hệ thống', 'clearcache', '', 1, 1797694042);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_notification`
--

CREATE TABLE `nv4_notification` (
  `id` int(11) UNSIGNED NOT NULL,
  `admin_view_allowed` tinyint(1) UNSIGNED NOT NULL DEFAULT 0 COMMENT 'Cấp quản trị được xem: 0,1,2',
  `logic_mode` tinyint(1) UNSIGNED NOT NULL DEFAULT 0 COMMENT '0: Cấp trên xem được cấp dưới, 1: chỉ cấp hoặc người được chỉ định',
  `send_to` varchar(250) NOT NULL DEFAULT '' COMMENT 'Danh sách id người nhận, phân cách bởi dấu phảy',
  `send_from` mediumint(8) UNSIGNED NOT NULL DEFAULT 0,
  `area` tinyint(1) UNSIGNED NOT NULL,
  `language` char(3) NOT NULL,
  `module` varchar(50) NOT NULL,
  `obid` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `type` varchar(255) NOT NULL,
  `content` text NOT NULL,
  `add_time` int(11) UNSIGNED NOT NULL,
  `view` tinyint(1) UNSIGNED NOT NULL DEFAULT 0
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `nv4_notification`
--

INSERT INTO `nv4_notification` (`id`, `admin_view_allowed`, `logic_mode`, `send_to`, `send_from`, `area`, `language`, `module`, `obid`, `type`, `content`, `add_time`, `view`) VALUES
(4, 0, 0, '', 1, 1, 'vi', 'shops', 0, 'order_new', 'a:3:{s:8:\"order_id\";s:1:\"1\";s:10:\"order_code\";s:7:\"S000001\";s:10:\"order_name\";s:15:\"Nguyen Van Test\";}', 1796875019, 0),
(5, 0, 0, '1', 1, 1, 'vi', 'shops', 0, 'order_new', 'a:3:{s:8:\"order_id\";s:1:\"2\";s:10:\"order_code\";s:7:\"S000002\";s:10:\"order_name\";s:5:\"admin\";}', 1796875111, 0),
(6, 0, 0, '1', 1, 1, 'vi', 'shops', 0, 'order_edit', 'a:3:{s:8:\"order_id\";i:2;s:10:\"order_code\";s:7:\"S000002\";s:10:\"order_name\";s:5:\"admin\";}', 1796875608, 0);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_plugin`
--

CREATE TABLE `nv4_plugin` (
  `pid` tinyint(4) NOT NULL,
  `plugin_file` varchar(50) NOT NULL,
  `plugin_area` tinyint(4) NOT NULL,
  `weight` tinyint(4) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `nv4_plugin`
--

INSERT INTO `nv4_plugin` (`pid`, `plugin_file`, `plugin_area`, `weight`) VALUES
(1, 'qrcode.php', 1, 1),
(2, 'cdn_js_css_image.php', 3, 1);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_sessions`
--

CREATE TABLE `nv4_sessions` (
  `session_id` varchar(50) DEFAULT NULL,
  `userid` mediumint(8) UNSIGNED NOT NULL DEFAULT 0,
  `username` varchar(100) NOT NULL,
  `onl_time` int(11) UNSIGNED NOT NULL DEFAULT 0
) ENGINE=MEMORY DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `nv4_sessions`
--

INSERT INTO `nv4_sessions` (`session_id`, `userid`, `username`, `onl_time`) VALUES
('ufldq3u7k76cncklfk5tuna2di', 1, 'admin', 1795541951),
('mq6noqg35lb2gig8s2r808njsb', 0, 'guest', 1795969007),
('7topuntuostoittllj7e5c1ldp', 0, 'guest', 1795969289),
('1h7lvepomp7kgl8j4kfn9803r5', 1, 'admin', 1795969899),
('44odebgjsuk8vpr0fnrpr1j084', 0, 'guest', 1795969587),
('ifdipu67oe374kptq2bsh0jopm', 0, 'guest', 1795969899),
('n3oqhu12hdbp683qdo4qccodv8', 0, 'guest', 1795969783),
('hl317si19ba39b7ph4d2mvlte1', 0, 'guest', 1795969783),
('7519kr969ojhc96c00102nq894', 0, 'guest', 1795969783),
('p470vd32kbgcr8og9llvm2u8tv', 0, 'guest', 1795969824),
('stbc72lrm4s574ogsapsvcog5f', 0, 'guest', 1796019167),
('nr8uvj272mdglbrnd6rhr7c560', 1, 'admin', 1796019318),
('3dabcoa9kjvegvdfggpphmn8nm', 0, 'guest', 1796021237),
('188or2se91grcs0lkvs3oftn0r', 1, 'admin', 1796021231),
('elv44qdhaae0l6gv5m49i5gg75', 1, 'admin', 1796022145),
('n5htjp905h9926sk78fsqtcjce', 0, 'guest', 1796030609),
('9mrqpaslnpe9j8h6p98j9d6qqa', 1, 'admin', 1796032178),
('8rvu8e2dmkkfs03s3604msggj3', 1, 'admin', 1796032540),
('dhvtcvnll36i0m00c8re8qhfro', 1, 'admin', 1796032558),
('ecp0oqmu8kin54n2rg5kh3s39s', 0, 'guest', 1796033230),
('apn507kabkk91fkqr93075if1s', 1, 'admin', 1796041956),
('gmcf3ut5ep989ui28pphrd940c', 0, 'guest', 1796053975),
('cgo7mfg6lp0d1ojafauh0nffib', 1, 'admin', 1796054317),
('qes8o4tvfhl097v9iuf7ihv5sq', 0, 'guest', 1796054329),
('cfjrs3fjihrnuijvirdtmohi6u', 1, 'admin', 1796539158),
('rqipba6hgno5nhq5k4oprsktk9', 0, 'guest', 1796873147),
('jqemmeai0me5jmmttnvfqn9knt', 0, 'guest', 1796870755),
('sbhqodi0g2sbfmiem6n0kjg5vp', 0, 'guest', 1796871237),
('d6126vim4ttuknpe4n8sjaqk8f', 1, 'admin', 1796871480),
('u8fsv2h3e34csdaieob5gdndj8', 1, 'admin', 1796875658),
('tv6h799tl2j1oh54i6mt6sfd06', 0, 'guest', 1796872475),
('c8k8i8gp0c3slqq2ftrfesk0t2', 0, 'guest', 1796872660),
('h93r4246isgh50cg054ae1dl1m', 0, 'guest', 1796872749),
('qoku09ruv6dfniqrfd8v9q4qvi', 0, 'guest', 1796872875),
('mj7c3qp8as50ihh8vd4p816402', 0, 'guest', 1796873431),
('81l1ve9rh9q7ro08375jb7ljls', 0, 'guest', 1796873431),
('euecr9lhfrq0ddm3212gqm1hbp', 0, 'guest', 1796873431),
('ak42cauc4h91q7c6mfbt3f5qhd', 0, 'guest', 1796873431),
('rndfc5pcqs938ldkcha22rtmvc', 0, 'guest', 1796873516),
('rcc2j9c54d3ih205g6efodjogd', 0, 'guest', 1796873656),
('iui3f8gnh9gqghfhpl0u30bicu', 0, 'guest', 1796873657),
('7haeicicf0mtl663bvnk3esnot', 0, 'guest', 1796873657),
('5fa3e7i5heajvrmjpt2roroofp', 0, 'guest', 1796873657),
('6ccp4jrnilomef2v2aacidr2m3', 0, 'guest', 1796873657),
('8gak4bm6ouvi87hs5v4cbdgl5g', 0, 'guest', 1796873657),
('n9ubqm5kh70r7b8140i6nv6rqn', 0, 'guest', 1796873657),
('t74bhnkr889c7olq4m1v5cqnd7', 0, 'guest', 1796873681),
('0ldhp4fhjkchvjl871k5n3bohk', 0, 'guest', 1796873681),
('q8af5bcselv2m4bqk5r471jplc', 0, 'guest', 1796873681),
('p8a66hui9ku8hc2rd8lvqsgrvn', 0, 'guest', 1796873681),
('vaag61hdmhkk5lroi883d2jls0', 0, 'guest', 1796873681),
('qb6v4bjdinekch1fvkb68omlin', 0, 'guest', 1796873681),
('i8cp351ut7efai435etv39ofrm', 0, 'guest', 1796873681),
('da5ptmmb5ab3dnbviaiegpbqum', 0, 'guest', 1796873694),
('feo4kr520kusqgkdeh2p938ao1', 0, 'guest', 1796873708),
('svvqch00tbaltb9kp5k29mu4lq', 0, 'guest', 1796873959),
('b999anab3u6lmripsr0rje4ekr', 0, 'guest', 1796873989),
('jmm7t01kntmflasu5qrqbuvqmg', 0, 'guest', 1796874038),
('r7g9htpokg7kqojq93e3iu9qop', 0, 'guest', 1796874038),
('qlv1ovbbcs91bvfst0j3kr128h', 0, 'guest', 1796874627),
('mni7iioda13gll938tss125qbl', 0, 'guest', 1796874640),
('opivmb1r2ctu5kelmnucf5749b', 0, 'guest', 1796875554),
('e59g6ejaloc4o30a9tri621j03', 1, 'admin', 1797691247),
('iil5oh70lioonftcoto2uovjob', 1, 'admin', 1797694223);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_setup_extensions`
--

CREATE TABLE `nv4_setup_extensions` (
  `id` int(11) NOT NULL DEFAULT 0,
  `type` varchar(10) NOT NULL DEFAULT 'other',
  `title` varchar(55) NOT NULL,
  `is_sys` tinyint(1) NOT NULL DEFAULT 0,
  `is_virtual` tinyint(1) NOT NULL DEFAULT 0,
  `basename` varchar(50) NOT NULL DEFAULT '',
  `table_prefix` varchar(55) NOT NULL DEFAULT '',
  `version` varchar(50) NOT NULL,
  `addtime` int(11) NOT NULL DEFAULT 0,
  `author` text NOT NULL,
  `note` varchar(255) DEFAULT ''
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `nv4_setup_extensions`
--

INSERT INTO `nv4_setup_extensions` (`id`, `type`, `title`, `is_sys`, `is_virtual`, `basename`, `table_prefix`, `version`, `addtime`, `author`, `note`) VALUES
(0, 'module', 'about', 0, 0, 'page', 'about', '4.6.01 1786698000', 1795017340, 'VINADES <contact@vinades.vn>', ''),
(0, 'module', 'siteterms', 0, 0, 'page', 'siteterms', '4.6.01 1786698000', 1795017340, 'VINADES <contact@vinades.vn>', ''),
(19, 'module', 'banners', 1, 0, 'banners', 'banners', '4.6.01 1786698000', 1795017340, 'VINADES <contact@vinades.vn>', ''),
(20, 'module', 'contact', 0, 1, 'contact', 'contact', '4.6.01 1786698000', 1795017340, 'VINADES <contact@vinades.vn>', ''),
(1, 'module', 'news', 0, 1, 'news', 'news', '4.6.01 1786698000', 1795017340, 'VINADES <contact@vinades.vn>', ''),
(21, 'module', 'voting', 0, 0, 'voting', 'voting', '4.6.01 1786698000', 1795017340, 'VINADES <contact@vinades.vn>', ''),
(31, 'module', 'shops', 0, 1, 'shops', 'shops', '4.6.00 1795018123', 1795018123, 'vinades (nukeviet.store@vinades.vn)', 'Module shops cho phép xây dựng website thương mại điện tử nhanh chóng và chuyên nghiệp.'),
(284, 'module', 'seek', 1, 0, 'seek', 'seek', '4.6.01 1786698000', 1795017340, 'VINADES <contact@vinades.vn>', ''),
(24, 'module', 'users', 1, 1, 'users', 'users', '4.6.01 1786698000', 1795017340, 'VINADES <contact@vinades.vn>', ''),
(27, 'module', 'statistics', 0, 0, 'statistics', 'statistics', '4.6.01 1786698000', 1795017340, 'VINADES <contact@vinades.vn>', ''),
(29, 'module', 'menu', 0, 0, 'menu', 'menu', '4.6.01 1786698000', 1795017340, 'VINADES <contact@vinades.vn>', ''),
(283, 'module', 'feeds', 1, 0, 'feeds', 'feeds', '4.6.01 1786698000', 1795017340, 'VINADES <contact@vinades.vn>', ''),
(282, 'module', 'page', 1, 1, 'page', 'page', '4.6.01 1786698000', 1795017340, 'VINADES <contact@vinades.vn>', ''),
(281, 'module', 'comment', 1, 0, 'comment', 'comment', '4.6.01 1786698000', 1795017340, 'VINADES <contact@vinades.vn>', ''),
(312, 'module', 'freecontent', 0, 1, 'freecontent', 'freecontent', '4.6.01 1786698000', 1795017340, 'VINADES <contact@vinades.vn>', ''),
(327, 'module', 'two-step-verification', 1, 0, 'two-step-verification', 'two_step_verification', '4.6.01 1786698000', 1795017340, 'VINADES <contact@vinades.vn>', ''),
(307, 'theme', 'default', 0, 0, 'default', 'default', '4.6.01 1786698000', 1795017340, 'VINADES <contact@vinades.vn>', ''),
(311, 'theme', 'mobile_default', 0, 0, 'mobile_default', 'mobile_default', '4.6.01 1786698000', 1795017340, 'VINADES <contact@vinades.vn>', ''),
(0, 'module', 'tragop', 0, 1, 'tragop', 'tragop', '4.6.01 1795017600', 1795020885, 'Admin Laptop', 'Module tính toán trả góp và nhận hồ sơ mua laptop'),
(0, 'module', 'tuvan', 0, 0, 'tuvan', 'tuvan', '1.0.0 1795996800', 1796032824, 'Nhom bai tap lon - Phan mem ma nguon mo', 'Tu van mua laptop: phan tich cau khach nhap, de xuat may phu hop theo muc dich va ngan sach'),
(0, 'module', 'baohanh', 0, 0, 'baohanh', 'baohanh', '1.2.0 1796230800', 1796536761, 'LaptopStore', 'Tra cứu hồ sơ và tiếp nhận yêu cầu bảo hành'),
(0, 'module', 'sosanh', 0, 1, 'sosanh', 'sosanh', '1.0.0 1796320800', 1796536761, 'Admin Laptop', 'Module so sánh thông số và tư vấn chọn laptop');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_setup_language`
--

CREATE TABLE `nv4_setup_language` (
  `lang` char(2) NOT NULL,
  `setup` tinyint(1) NOT NULL DEFAULT 0,
  `weight` smallint(4) UNSIGNED NOT NULL DEFAULT 0
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `nv4_setup_language`
--

INSERT INTO `nv4_setup_language` (`lang`, `setup`, `weight`) VALUES
('vi', 1, 1);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_shops_block`
--

CREATE TABLE `nv4_shops_block` (
  `bid` int(11) UNSIGNED NOT NULL,
  `id` int(11) UNSIGNED NOT NULL,
  `weight` int(11) UNSIGNED NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `nv4_shops_block`
--

INSERT INTO `nv4_shops_block` (`bid`, `id`, `weight`) VALUES
(1, 9, 3),
(1, 6, 2),
(1, 5, 1),
(2, 4, 4),
(2, 3, 3),
(2, 2, 2),
(2, 1, 1);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_shops_block_cat`
--

CREATE TABLE `nv4_shops_block_cat` (
  `bid` mediumint(8) UNSIGNED NOT NULL,
  `adddefault` tinyint(1) NOT NULL DEFAULT 0,
  `image` varchar(250) NOT NULL,
  `weight` smallint(4) NOT NULL DEFAULT 0,
  `add_time` int(11) NOT NULL DEFAULT 0,
  `edit_time` int(11) NOT NULL DEFAULT 0,
  `vi_title` varchar(250) NOT NULL DEFAULT '',
  `vi_alias` varchar(250) NOT NULL DEFAULT '',
  `vi_description` varchar(250) NOT NULL DEFAULT '',
  `vi_bodytext` text DEFAULT NULL,
  `vi_keywords` text NOT NULL,
  `vi_tag_title` varchar(255) NOT NULL DEFAULT '',
  `vi_tag_description` mediumtext NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `nv4_shops_block_cat`
--

INSERT INTO `nv4_shops_block_cat` (`bid`, `adddefault`, `image`, `weight`, `add_time`, `edit_time`, `vi_title`, `vi_alias`, `vi_description`, `vi_bodytext`, `vi_keywords`, `vi_tag_title`, `vi_tag_description`) VALUES
(1, 0, '', 1, 1433298294, 1433298294, 'Sản phẩm bán chạy', 'San-pham-ban-chay', '', '', '', '', ''),
(2, 0, '', 2, 1433298325, 1433298325, 'Sản phẩm hot', 'San-pham-hot', '', '', '', '', '');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_shops_carrier`
--

CREATE TABLE `nv4_shops_carrier` (
  `id` tinyint(3) UNSIGNED NOT NULL,
  `name` varchar(250) NOT NULL,
  `phone` varchar(15) NOT NULL,
  `address` varchar(250) NOT NULL,
  `logo` varchar(250) NOT NULL,
  `description` text NOT NULL,
  `weight` tinyint(3) UNSIGNED NOT NULL,
  `status` tinyint(1) UNSIGNED NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_shops_carrier_config`
--

CREATE TABLE `nv4_shops_carrier_config` (
  `id` tinyint(3) UNSIGNED NOT NULL,
  `title` varchar(250) NOT NULL,
  `description` text NOT NULL,
  `weight` tinyint(3) UNSIGNED NOT NULL,
  `status` tinyint(1) UNSIGNED NOT NULL DEFAULT 1
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_shops_carrier_config_items`
--

CREATE TABLE `nv4_shops_carrier_config_items` (
  `id` smallint(4) UNSIGNED NOT NULL,
  `cid` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `title` varchar(250) NOT NULL,
  `description` text NOT NULL,
  `weight` smallint(4) UNSIGNED NOT NULL,
  `add_time` int(11) UNSIGNED NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_shops_carrier_config_location`
--

CREATE TABLE `nv4_shops_carrier_config_location` (
  `cid` tinyint(3) UNSIGNED NOT NULL,
  `iid` smallint(4) UNSIGNED NOT NULL,
  `lid` mediumint(8) UNSIGNED NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_shops_carrier_config_weight`
--

CREATE TABLE `nv4_shops_carrier_config_weight` (
  `iid` smallint(4) UNSIGNED NOT NULL,
  `weight` double UNSIGNED NOT NULL,
  `weight_unit` varchar(20) NOT NULL,
  `carrier_price` double NOT NULL,
  `carrier_price_unit` char(3) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_shops_catalogs`
--

CREATE TABLE `nv4_shops_catalogs` (
  `catid` mediumint(8) UNSIGNED NOT NULL,
  `parentid` mediumint(8) UNSIGNED NOT NULL DEFAULT 0,
  `image` varchar(250) NOT NULL DEFAULT '',
  `weight` smallint(4) UNSIGNED NOT NULL DEFAULT 0,
  `sort` mediumint(8) NOT NULL DEFAULT 0,
  `lev` smallint(4) NOT NULL DEFAULT 0,
  `viewcat` varchar(50) NOT NULL DEFAULT 'viewcat_page_new',
  `numsubcat` int(11) NOT NULL DEFAULT 0,
  `subcatid` varchar(250) NOT NULL DEFAULT '',
  `inhome` tinyint(1) UNSIGNED NOT NULL DEFAULT 0,
  `numlinks` tinyint(2) UNSIGNED NOT NULL DEFAULT 3,
  `newday` tinyint(4) NOT NULL DEFAULT 3,
  `typeprice` tinyint(4) NOT NULL DEFAULT 2,
  `form` varchar(250) NOT NULL DEFAULT '',
  `group_price` text NOT NULL,
  `viewdescriptionhtml` tinyint(1) UNSIGNED NOT NULL DEFAULT 0,
  `admins` mediumtext NOT NULL,
  `add_time` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `edit_time` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `groups_view` varchar(250) NOT NULL DEFAULT '',
  `cat_allow_point` tinyint(1) NOT NULL DEFAULT 0,
  `cat_number_point` tinyint(4) NOT NULL DEFAULT 0,
  `cat_number_product` tinyint(4) NOT NULL DEFAULT 0,
  `vi_title` varchar(250) NOT NULL DEFAULT '',
  `vi_title_custom` varchar(250) NOT NULL DEFAULT '',
  `vi_alias` varchar(250) NOT NULL DEFAULT '',
  `vi_description` varchar(250) NOT NULL DEFAULT '',
  `vi_descriptionhtml` text NOT NULL,
  `vi_keywords` text NOT NULL,
  `vi_tag_description` mediumtext DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `nv4_shops_catalogs`
--

INSERT INTO `nv4_shops_catalogs` (`catid`, `parentid`, `image`, `weight`, `sort`, `lev`, `viewcat`, `numsubcat`, `subcatid`, `inhome`, `numlinks`, `newday`, `typeprice`, `form`, `group_price`, `viewdescriptionhtml`, `admins`, `add_time`, `edit_time`, `groups_view`, `cat_allow_point`, `cat_number_point`, `cat_number_product`, `vi_title`, `vi_title_custom`, `vi_alias`, `vi_description`, `vi_descriptionhtml`, `vi_keywords`, `vi_tag_description`) VALUES
(2, 0, '', 1, 1, 0, 'viewgrid', 0, '', 1, 4, 7, 1, '', '', 0, '', 1432362728, 1432362803, '6', 0, 0, 0, 'Laptop Văn phòng', 'Laptop Văn phòng', 'laptop-van-phong', '', '', 'laptop, văn phòng, laptop van phong', NULL),
(3, 0, '', 2, 2, 0, 'viewgrid', 0, '', 1, 4, 7, 1, '', '', 0, '', 1432362789, 1432362789, '6', 0, 0, 0, 'MacBook Chính Hãng', 'MacBook Chính Hãng', 'macbook-chinh-hang', '', '', 'macbook, apple, macbook chinh hang', NULL),
(4, 0, '', 3, 3, 0, 'viewgrid', 0, '', 1, 4, 7, 1, '', '', 0, '', 1432362835, 1432364806, '6', 0, 0, 0, 'Linh kiện - Phụ kiện', 'Linh kiện - Phụ kiện', 'linh-kien-phu-kien', '', '', 'linh kiện, phụ kiện, linh kien, phu kien', NULL);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_shops_coupons`
--

CREATE TABLE `nv4_shops_coupons` (
  `id` int(11) NOT NULL,
  `title` varchar(100) NOT NULL DEFAULT '',
  `code` varchar(50) NOT NULL DEFAULT '',
  `type` varchar(1) NOT NULL DEFAULT 'p',
  `discount` double NOT NULL DEFAULT 0,
  `total_amount` double NOT NULL DEFAULT 0,
  `date_start` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `date_end` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `uses_per_coupon` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `uses_per_coupon_count` int(11) NOT NULL DEFAULT 0,
  `date_added` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `status` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_shops_coupons_history`
--

CREATE TABLE `nv4_shops_coupons_history` (
  `id` int(11) NOT NULL,
  `cid` int(11) NOT NULL,
  `order_id` int(11) NOT NULL,
  `amount` double NOT NULL DEFAULT 0,
  `date_added` int(11) UNSIGNED NOT NULL DEFAULT 0
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_shops_coupons_product`
--

CREATE TABLE `nv4_shops_coupons_product` (
  `cid` int(11) UNSIGNED NOT NULL,
  `pid` int(11) UNSIGNED NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_shops_discounts`
--

CREATE TABLE `nv4_shops_discounts` (
  `did` smallint(6) NOT NULL,
  `title` varchar(100) NOT NULL DEFAULT '',
  `weight` smallint(6) NOT NULL DEFAULT 0,
  `add_time` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `edit_time` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `begin_time` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `end_time` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `config` text NOT NULL,
  `detail` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_shops_field`
--

CREATE TABLE `nv4_shops_field` (
  `fid` mediumint(8) NOT NULL,
  `field` varchar(25) NOT NULL,
  `listtemplate` varchar(25) NOT NULL,
  `tab` varchar(250) NOT NULL DEFAULT '',
  `weight` int(10) UNSIGNED NOT NULL DEFAULT 1,
  `field_type` enum('number','date','textbox','textarea','editor','select','radio','checkbox','multiselect') NOT NULL DEFAULT 'textbox',
  `field_choices` text NOT NULL,
  `sql_choices` text NOT NULL,
  `match_type` enum('none','alphanumeric','email','url','regex','callback') NOT NULL DEFAULT 'none',
  `match_regex` varchar(250) NOT NULL DEFAULT '',
  `func_callback` varchar(75) NOT NULL DEFAULT '',
  `min_length` int(11) NOT NULL DEFAULT 0,
  `max_length` bigint(20) UNSIGNED NOT NULL DEFAULT 0,
  `class` varchar(25) NOT NULL DEFAULT '',
  `language` text NOT NULL,
  `default_value` varchar(250) NOT NULL DEFAULT ''
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_shops_field_value_vi`
--

CREATE TABLE `nv4_shops_field_value_vi` (
  `id` mediumint(8) UNSIGNED NOT NULL,
  `rows_id` int(11) UNSIGNED NOT NULL,
  `field_id` mediumint(8) NOT NULL,
  `field_value` mediumtext NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_shops_files`
--

CREATE TABLE `nv4_shops_files` (
  `id` mediumint(8) UNSIGNED NOT NULL,
  `path` varchar(250) NOT NULL,
  `filesize` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `extension` varchar(10) NOT NULL DEFAULT '',
  `addtime` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `download_groups` varchar(250) NOT NULL DEFAULT '-1',
  `status` tinyint(1) UNSIGNED DEFAULT 1,
  `vi_title` varchar(250) NOT NULL DEFAULT '',
  `vi_description` mediumtext NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_shops_files_rows`
--

CREATE TABLE `nv4_shops_files_rows` (
  `id_rows` int(11) UNSIGNED NOT NULL,
  `id_files` mediumint(8) UNSIGNED NOT NULL,
  `download_hits` mediumint(8) UNSIGNED NOT NULL DEFAULT 0
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_shops_group`
--

CREATE TABLE `nv4_shops_group` (
  `groupid` mediumint(8) UNSIGNED NOT NULL,
  `parentid` mediumint(8) UNSIGNED NOT NULL DEFAULT 0,
  `image` varchar(250) NOT NULL DEFAULT '',
  `weight` smallint(4) UNSIGNED NOT NULL DEFAULT 0,
  `sort` mediumint(8) NOT NULL DEFAULT 0,
  `lev` smallint(4) NOT NULL DEFAULT 0,
  `viewgroup` varchar(50) NOT NULL DEFAULT 'viewgrid',
  `numsubgroup` int(11) NOT NULL DEFAULT 0,
  `subgroupid` varchar(250) NOT NULL DEFAULT '',
  `inhome` tinyint(1) UNSIGNED NOT NULL DEFAULT 0,
  `indetail` tinyint(1) UNSIGNED NOT NULL DEFAULT 0,
  `add_time` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `edit_time` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `numpro` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `in_order` tinyint(2) NOT NULL DEFAULT 0,
  `is_require` tinyint(1) NOT NULL DEFAULT 0,
  `vi_title` varchar(250) NOT NULL DEFAULT '',
  `vi_alias` varchar(250) NOT NULL DEFAULT '',
  `vi_description` varchar(250) NOT NULL DEFAULT '',
  `vi_keywords` text NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `nv4_shops_group`
--

INSERT INTO `nv4_shops_group` (`groupid`, `parentid`, `image`, `weight`, `sort`, `lev`, `viewgroup`, `numsubgroup`, `subgroupid`, `inhome`, `indetail`, `add_time`, `edit_time`, `numpro`, `in_order`, `is_require`, `vi_title`, `vi_alias`, `vi_description`, `vi_keywords`) VALUES
(1, 0, '', 1, 1, 0, 'viewlist', 6, '6,7,8,9,10,11', 1, 0, 1432623061, 1432623061, 0, 1, 0, 'Thương hiệu', 'Thuong-hieu', '', ''),
(2, 0, '', 2, 8, 0, 'viewlist', 12, '12,13,15,16,17,18,19,20,21,22,23,24', 1, 0, 1432623083, 1432623083, 0, 1, 0, 'Màu sắc', 'Mau-sac', '', ''),
(3, 0, '', 3, 21, 0, 'viewlist', 15, '25,26,27,28,29,30,31,32,33,34,35,36,37,38,39', 1, 0, 1432623101, 1432623101, 0, 1, 0, 'Kích thước', 'Kich-thuoc', '', ''),
(4, 0, '', 4, 37, 0, 'viewlist', 8, '40,41,42,43,44,45,46,47', 1, 0, 1432623118, 1432623118, 0, 1, 0, 'Chất liệu', 'Chat-lieu', '', ''),
(5, 0, '', 5, 46, 0, 'viewlist', 10, '48,49,50,51,52,53,54,55,56,57', 1, 0, 1432623133, 1432623133, 0, 1, 0, 'Xuất xứ', 'Xuat-xu', '', ''),
(6, 1, '', 1, 2, 1, 'viewlist', 0, '', 1, 0, 1432626862, 1432626862, 0, 1, 0, 'Việt Tiến', 'Viet-Tien', '', ''),
(7, 1, '', 2, 3, 1, 'viewlist', 0, '', 1, 0, 1432626882, 1432626882, 1, 1, 0, 'ZARA', 'ZARA', '', ''),
(8, 1, '', 3, 4, 1, 'viewlist', 0, '', 1, 0, 1432626899, 1432626899, 0, 1, 0, 'MATTANA', 'MATTANA', '', ''),
(9, 1, '', 4, 5, 1, 'viewlist', 0, '', 1, 0, 1432627013, 1432627013, 0, 1, 0, 'KELVIN', 'KELVIN', '', ''),
(10, 1, '', 5, 6, 1, 'viewlist', 0, '', 1, 0, 1432627027, 1432627027, 0, 1, 0, 'THÁI TUẤN', 'THAI-TUAN', '', ''),
(11, 1, '', 6, 7, 1, 'viewlist', 0, '', 1, 0, 1432627053, 1432627053, 0, 1, 0, 'VICTORIA SECRECT', 'VICTORIA-SECRECT', '', ''),
(12, 2, '', 1, 9, 1, 'viewlist', 0, '', 1, 0, 1432627064, 1432627064, 0, 1, 0, 'ĐỎ', 'DO', '', ''),
(13, 2, '', 2, 10, 1, 'viewlist', 0, '', 1, 0, 1432627070, 1432627070, 0, 1, 0, 'VÀNG', 'VANG', '', ''),
(16, 2, '', 4, 12, 1, 'viewlist', 0, '', 1, 0, 1432627102, 1432627102, 0, 1, 0, 'HỒNG PHẤN', 'HONG-PHAN', '', ''),
(15, 2, '', 3, 11, 1, 'viewlist', 0, '', 1, 0, 1432627095, 1432627095, 0, 1, 0, 'XANH NGỌC', 'XANH-NGOC', '', ''),
(17, 2, '', 5, 13, 1, 'viewlist', 0, '', 1, 0, 1432627107, 1432627107, 0, 1, 0, 'XANH RÊU', 'XANH-REU', '', ''),
(18, 2, '', 6, 14, 1, 'viewlist', 0, '', 1, 0, 1432627112, 1432627112, 0, 1, 0, 'TÍM', 'TIM', '', ''),
(19, 2, '', 7, 15, 1, 'viewlist', 0, '', 1, 0, 1432627123, 1432627123, 0, 1, 0, 'XÁM', 'XAM', '', ''),
(20, 2, '', 8, 16, 1, 'viewlist', 0, '', 1, 0, 1432627135, 1432627135, 0, 1, 0, 'XANH NƯỚC BIỂN', 'XANH-NUOC-BIEN', '', ''),
(21, 2, '', 9, 17, 1, 'viewlist', 0, '', 1, 0, 1432627148, 1432627148, 0, 1, 0, 'CAM', 'CAM', '', ''),
(22, 2, '', 10, 18, 1, 'viewlist', 0, '', 1, 0, 1432627153, 1432627153, 0, 1, 0, 'BẠC', 'BAC', '', ''),
(23, 2, '', 11, 19, 1, 'viewlist', 0, '', 1, 0, 1432627160, 1432627160, 0, 1, 0, 'MÀU DA', 'MAU-DA', '', ''),
(24, 2, '', 12, 20, 1, 'viewlist', 0, '', 1, 0, 1432627182, 1432627182, 1, 1, 0, 'ĐEN', 'DEN', '', ''),
(25, 3, '', 1, 22, 1, 'viewlist', 0, '', 1, 0, 1432627201, 1432627201, 0, 1, 0, 'F', 'F', '', ''),
(26, 3, '', 2, 23, 1, 'viewlist', 0, '', 1, 0, 1432627210, 1432627210, 0, 1, 0, 'L', 'L', '', ''),
(27, 3, '', 3, 24, 1, 'viewlist', 0, '', 1, 0, 1432627215, 1432627215, 0, 1, 0, 'M', 'M', '', ''),
(28, 3, '', 4, 25, 1, 'viewlist', 0, '', 1, 0, 1432627219, 1432627219, 0, 1, 0, 'S', 'S', '', ''),
(29, 3, '', 5, 26, 1, 'viewlist', 0, '', 1, 0, 1432627223, 1432627223, 0, 1, 0, 'XL', 'XL', '', ''),
(30, 3, '', 6, 27, 1, 'viewlist', 0, '', 1, 0, 1432627241, 1432627241, 0, 1, 0, 'XXL', 'XXL', '', ''),
(31, 3, '', 7, 28, 1, 'viewlist', 0, '', 1, 0, 1432627250, 1432627250, 0, 1, 0, 'XXXL', 'XXXL', '', ''),
(32, 3, '', 8, 29, 1, 'viewlist', 0, '', 1, 0, 1432627259, 1432627259, 1, 1, 0, '35', '35', '', ''),
(33, 3, '', 9, 30, 1, 'viewlist', 0, '', 1, 0, 1432627264, 1432627264, 1, 1, 0, '36', '36', '', ''),
(34, 3, '', 10, 31, 1, 'viewlist', 0, '', 1, 0, 1432627269, 1432627269, 1, 1, 0, '37', '37', '', ''),
(35, 3, '', 11, 32, 1, 'viewlist', 0, '', 1, 0, 1432627274, 1432627274, 1, 1, 0, '38', '38', '', ''),
(36, 3, '', 12, 33, 1, 'viewlist', 0, '', 1, 0, 1432627279, 1432627279, 0, 1, 0, '39', '39', '', ''),
(37, 3, '', 13, 34, 1, 'viewlist', 0, '', 1, 0, 1432627284, 1432627284, 0, 1, 0, '40', '40', '', ''),
(38, 3, '', 14, 35, 1, 'viewlist', 0, '', 1, 0, 1432627291, 1432627291, 0, 1, 0, '41', '41', '', ''),
(39, 3, '', 15, 36, 1, 'viewlist', 0, '', 1, 0, 1432627296, 1432627296, 0, 1, 0, '42', '42', '', ''),
(40, 4, '', 1, 38, 1, 'viewlist', 0, '', 1, 0, 1432627339, 1432627339, 0, 1, 0, 'COTTON', 'COTTON', '', ''),
(41, 4, '', 2, 39, 1, 'viewlist', 0, '', 1, 0, 1432627346, 1432627346, 0, 1, 0, 'DẠ', 'DA', '', ''),
(42, 4, '', 3, 40, 1, 'viewlist', 0, '', 1, 0, 1432627364, 1432627364, 0, 1, 0, 'JEANS', 'JEANS', '', ''),
(43, 4, '', 4, 41, 1, 'viewlist', 0, '', 1, 0, 1432627369, 1432627369, 0, 1, 0, 'BÒ', 'BO', '', ''),
(44, 4, '', 5, 42, 1, 'viewlist', 0, '', 1, 0, 1432627378, 1432627378, 0, 1, 0, 'LANH', 'LANH', '', ''),
(45, 4, '', 6, 43, 1, 'viewlist', 0, '', 1, 0, 1432627385, 1432627385, 0, 1, 0, 'TƠ TẰM', 'TO-TAM', '', ''),
(46, 4, '', 7, 44, 1, 'viewlist', 0, '', 1, 0, 1432627399, 1432627399, 0, 1, 0, 'THUN', 'THUN', '', ''),
(47, 4, '', 8, 45, 1, 'viewlist', 0, '', 1, 0, 1432627407, 1432627407, 0, 1, 0, 'LỤA', 'LUA', '', ''),
(48, 5, '', 1, 47, 1, 'viewlist', 0, '', 1, 0, 1432627418, 1432627418, 0, 1, 0, 'VIỆT NAM', 'VIET-NAM', '', ''),
(49, 5, '', 2, 48, 1, 'viewlist', 0, '', 1, 0, 1432627425, 1432627425, 0, 1, 0, 'HÀN QUỐC', 'HAN-QUOC', '', ''),
(50, 5, '', 3, 49, 1, 'viewlist', 0, '', 1, 0, 1432627519, 1432627519, 0, 1, 0, 'ĐỨC', 'DUC', '', ''),
(51, 5, '', 4, 50, 1, 'viewlist', 0, '', 1, 0, 1432627528, 1432627528, 0, 1, 0, 'NHẬT BẢN', 'NHAT-BAN', '', ''),
(52, 5, '', 5, 51, 1, 'viewlist', 0, '', 1, 0, 1432627541, 1432627541, 0, 1, 0, 'THÁI LAN', 'THAI-LAN', '', ''),
(53, 5, '', 6, 52, 1, 'viewlist', 0, '', 1, 0, 1432627553, 1432627553, 1, 1, 0, 'HONGKONG', 'HONGKONG', '', ''),
(54, 5, '', 7, 53, 1, 'viewlist', 0, '', 1, 0, 1432627565, 1432627565, 0, 1, 0, 'TRUNG QUỐC', 'TRUNG-QUOC', '', ''),
(55, 5, '', 8, 54, 1, 'viewlist', 0, '', 1, 0, 1432627573, 1432627573, 0, 1, 0, 'PHÁP', 'PHAP', '', ''),
(56, 5, '', 9, 55, 1, 'viewlist', 0, '', 1, 0, 1432627579, 1432627579, 0, 1, 0, 'ANH', 'ANH', '', ''),
(57, 5, '', 10, 56, 1, 'viewlist', 0, '', 1, 0, 1432627617, 1432627617, 0, 1, 0, 'AUSTRALIA', 'AUSTRALIA', '', '');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_shops_group_cateid`
--

CREATE TABLE `nv4_shops_group_cateid` (
  `groupid` mediumint(8) UNSIGNED NOT NULL,
  `cateid` mediumint(8) UNSIGNED NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `nv4_shops_group_cateid`
--

INSERT INTO `nv4_shops_group_cateid` (`groupid`, `cateid`) VALUES
(1, 2),
(1, 3),
(1, 4),
(1, 5),
(2, 2),
(2, 3),
(2, 4),
(2, 5),
(3, 2),
(3, 3),
(3, 4),
(3, 5),
(4, 2),
(4, 3),
(4, 4),
(4, 5),
(5, 2),
(5, 3),
(5, 4),
(5, 5);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_shops_group_items`
--

CREATE TABLE `nv4_shops_group_items` (
  `pro_id` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `group_id` int(11) UNSIGNED NOT NULL DEFAULT 0
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `nv4_shops_group_items`
--

INSERT INTO `nv4_shops_group_items` (`pro_id`, `group_id`) VALUES
(9, 7),
(9, 24),
(9, 32),
(9, 33),
(9, 34),
(9, 35),
(9, 53);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_shops_group_quantity`
--

CREATE TABLE `nv4_shops_group_quantity` (
  `pro_id` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `listgroup` varchar(247) NOT NULL,
  `quantity` int(11) UNSIGNED NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `nv4_shops_group_quantity`
--

INSERT INTO `nv4_shops_group_quantity` (`pro_id`, `listgroup`, `quantity`) VALUES
(9, '7,24,35,53', 10);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_shops_location`
--

CREATE TABLE `nv4_shops_location` (
  `id` mediumint(8) UNSIGNED NOT NULL,
  `parentid` mediumint(8) UNSIGNED NOT NULL DEFAULT 0,
  `title` varchar(250) NOT NULL,
  `weight` smallint(4) UNSIGNED NOT NULL DEFAULT 0,
  `sort` mediumint(8) NOT NULL DEFAULT 0,
  `lev` smallint(4) NOT NULL DEFAULT 0,
  `numsub` int(11) NOT NULL DEFAULT 0,
  `subid` varchar(250) NOT NULL DEFAULT ''
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_shops_money_vi`
--

CREATE TABLE `nv4_shops_money_vi` (
  `id` mediumint(11) NOT NULL,
  `code` char(3) NOT NULL,
  `currency` varchar(250) NOT NULL,
  `symbol` varchar(3) NOT NULL DEFAULT '',
  `exchange` double NOT NULL DEFAULT 0,
  `round` varchar(10) NOT NULL,
  `number_format` varchar(5) NOT NULL DEFAULT ',||.'
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `nv4_shops_money_vi`
--

INSERT INTO `nv4_shops_money_vi` (`id`, `code`, `currency`, `symbol`, `exchange`, `round`, `number_format`) VALUES
(840, 'USD', 'US Dollar', '$', 21000, '0.01', ',||.'),
(704, 'VND', 'Vietnam Dong', 'đ', 1, '100', ',||.');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_shops_orders`
--

CREATE TABLE `nv4_shops_orders` (
  `order_id` int(11) UNSIGNED NOT NULL,
  `order_code` varchar(30) NOT NULL DEFAULT '',
  `lang` char(2) NOT NULL DEFAULT 'en',
  `order_name` varchar(250) NOT NULL,
  `order_email` varchar(250) NOT NULL,
  `order_phone` varchar(20) NOT NULL,
  `order_address` varchar(250) NOT NULL,
  `order_note` text NOT NULL,
  `user_id` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `admin_id` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `shop_id` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `who_is` int(2) UNSIGNED NOT NULL DEFAULT 0,
  `unit_total` char(3) NOT NULL,
  `order_total` double UNSIGNED NOT NULL DEFAULT 0,
  `order_time` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `edit_time` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `postip` varchar(100) NOT NULL,
  `order_view` tinyint(2) NOT NULL DEFAULT 0,
  `transaction_status` tinyint(4) NOT NULL,
  `transaction_id` int(11) NOT NULL DEFAULT 0,
  `transaction_count` int(11) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `nv4_shops_orders`
--

INSERT INTO `nv4_shops_orders` (`order_id`, `order_code`, `lang`, `order_name`, `order_email`, `order_phone`, `order_address`, `order_note`, `user_id`, `admin_id`, `shop_id`, `who_is`, `unit_total`, `order_total`, `order_time`, `edit_time`, `postip`, `order_view`, `transaction_status`, `transaction_id`, `transaction_count`) VALUES
(1, 'S000001', 'vi', 'Nguyen Van Test', 'test@gmail.com', '0912345678', '123 Duong Test, TP HCM', '', 0, 0, 0, 0, 'VND', 27990000, 1796875019, 0, '::1', 0, 4, 1, 1),
(2, 'S000002', 'vi', 'admin', 'anhemqk2018@gmail.com', '0976370125', 'Tân THành', '', 1, 0, 0, 0, 'VND', 111960000, 1796875111, 1796875608, '::1', 0, 1, 3, 3);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_shops_orders_id`
--

CREATE TABLE `nv4_shops_orders_id` (
  `id` int(11) UNSIGNED NOT NULL,
  `order_id` int(11) NOT NULL,
  `listgroupid` varchar(250) NOT NULL DEFAULT '',
  `proid` mediumint(9) NOT NULL,
  `num` mediumint(9) NOT NULL,
  `price` double NOT NULL DEFAULT 0,
  `discount_id` smallint(6) NOT NULL DEFAULT 0
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `nv4_shops_orders_id`
--

INSERT INTO `nv4_shops_orders_id` (`id`, `order_id`, `listgroupid`, `proid`, `num`, `price`, `discount_id`) VALUES
(1, 1, '', 29, 1, 27990000, 0),
(3, 2, '', 29, 4, 27990000, 0);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_shops_orders_id_group`
--

CREATE TABLE `nv4_shops_orders_id_group` (
  `order_i` int(11) NOT NULL,
  `group_id` mediumint(8) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_shops_orders_shipping`
--

CREATE TABLE `nv4_shops_orders_shipping` (
  `id` mediumint(8) UNSIGNED NOT NULL,
  `order_id` int(11) UNSIGNED NOT NULL,
  `ship_name` varchar(250) NOT NULL,
  `ship_phone` varchar(25) NOT NULL,
  `ship_location_id` mediumint(8) UNSIGNED NOT NULL,
  `ship_address_extend` varchar(250) NOT NULL,
  `ship_shops_id` tinyint(3) UNSIGNED NOT NULL,
  `ship_carrier_id` tinyint(3) UNSIGNED NOT NULL,
  `weight` double NOT NULL DEFAULT 0,
  `weight_unit` char(20) NOT NULL DEFAULT '',
  `ship_price` double NOT NULL DEFAULT 0,
  `ship_price_unit` char(3) NOT NULL DEFAULT '',
  `add_time` int(11) UNSIGNED NOT NULL,
  `edit_time` int(11) UNSIGNED NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_shops_point`
--

CREATE TABLE `nv4_shops_point` (
  `userid` int(11) NOT NULL DEFAULT 0,
  `point_total` int(11) NOT NULL DEFAULT 0
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_shops_point_history`
--

CREATE TABLE `nv4_shops_point_history` (
  `id` int(11) NOT NULL,
  `userid` int(11) NOT NULL DEFAULT 0,
  `order_id` int(11) NOT NULL,
  `point` int(11) NOT NULL DEFAULT 0,
  `time` int(11) UNSIGNED NOT NULL DEFAULT 0
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_shops_point_queue`
--

CREATE TABLE `nv4_shops_point_queue` (
  `order_id` int(11) NOT NULL,
  `point` mediumint(11) NOT NULL DEFAULT 0,
  `status` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_shops_review`
--

CREATE TABLE `nv4_shops_review` (
  `review_id` int(11) UNSIGNED NOT NULL,
  `product_id` int(11) NOT NULL DEFAULT 0,
  `userid` int(11) NOT NULL DEFAULT 0,
  `sender` varchar(250) NOT NULL,
  `content` text NOT NULL,
  `rating` int(1) NOT NULL,
  `add_time` int(11) NOT NULL DEFAULT 0,
  `edit_time` int(11) NOT NULL DEFAULT 0,
  `status` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_shops_rows`
--

CREATE TABLE `nv4_shops_rows` (
  `id` int(11) UNSIGNED NOT NULL,
  `listcatid` int(11) NOT NULL DEFAULT 0,
  `user_id` mediumint(8) NOT NULL DEFAULT 0,
  `addtime` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `edittime` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `status` tinyint(4) NOT NULL DEFAULT 1,
  `publtime` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `exptime` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `archive` tinyint(1) UNSIGNED NOT NULL DEFAULT 0,
  `product_code` varchar(250) NOT NULL DEFAULT '',
  `product_number` int(11) NOT NULL DEFAULT 0,
  `product_price` double NOT NULL DEFAULT 0,
  `price_config` text NOT NULL,
  `saleprice` double NOT NULL DEFAULT 0,
  `money_unit` char(3) NOT NULL,
  `product_unit` smallint(4) NOT NULL,
  `product_weight` double NOT NULL DEFAULT 0,
  `weight_unit` char(20) NOT NULL DEFAULT '',
  `discount_id` smallint(6) NOT NULL DEFAULT 0,
  `homeimgfile` varchar(250) NOT NULL DEFAULT '',
  `homeimgthumb` tinyint(4) NOT NULL DEFAULT 0,
  `homeimgalt` varchar(250) NOT NULL,
  `otherimage` text NOT NULL,
  `imgposition` tinyint(1) NOT NULL DEFAULT 1,
  `copyright` tinyint(1) UNSIGNED NOT NULL DEFAULT 0,
  `gift_from` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `gift_to` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `inhome` tinyint(1) UNSIGNED NOT NULL DEFAULT 0,
  `allowed_comm` tinyint(1) UNSIGNED NOT NULL DEFAULT 0,
  `allowed_rating` tinyint(1) UNSIGNED NOT NULL DEFAULT 0,
  `ratingdetail` varchar(250) NOT NULL DEFAULT '',
  `allowed_send` tinyint(1) UNSIGNED NOT NULL DEFAULT 0,
  `allowed_print` tinyint(1) UNSIGNED NOT NULL DEFAULT 0,
  `allowed_save` tinyint(1) UNSIGNED NOT NULL DEFAULT 0,
  `hitstotal` mediumint(8) UNSIGNED NOT NULL DEFAULT 0,
  `hitscm` mediumint(8) UNSIGNED NOT NULL DEFAULT 0,
  `hitslm` mediumint(8) UNSIGNED NOT NULL DEFAULT 0,
  `num_sell` mediumint(8) NOT NULL DEFAULT 0,
  `showprice` tinyint(2) NOT NULL DEFAULT 0,
  `vi_title` varchar(250) NOT NULL DEFAULT '',
  `vi_alias` varchar(250) NOT NULL DEFAULT '',
  `vi_hometext` text NOT NULL,
  `vi_bodytext` mediumtext DEFAULT NULL,
  `vi_gift_content` text NOT NULL,
  `vi_address` text NOT NULL,
  `vi_tag_title` varchar(255) NOT NULL DEFAULT '',
  `vi_tag_description` mediumtext NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `nv4_shops_rows`
--

INSERT INTO `nv4_shops_rows` (`id`, `listcatid`, `user_id`, `addtime`, `edittime`, `status`, `publtime`, `exptime`, `archive`, `product_code`, `product_number`, `product_price`, `price_config`, `saleprice`, `money_unit`, `product_unit`, `product_weight`, `weight_unit`, `discount_id`, `homeimgfile`, `homeimgthumb`, `homeimgalt`, `otherimage`, `imgposition`, `copyright`, `gift_from`, `gift_to`, `inhome`, `allowed_comm`, `allowed_rating`, `ratingdetail`, `allowed_send`, `allowed_print`, `allowed_save`, `hitstotal`, `hitscm`, `hitslm`, `num_sell`, `showprice`, `vi_title`, `vi_alias`, `vi_hometext`, `vi_bodytext`, `vi_gift_content`, `vi_address`, `vi_tag_title`, `vi_tag_description`) VALUES
(1, 2, 1, 1432363521, 1432365563, 1, 1432363521, 0, 2, 'V01', 19, 32990000, '', 0, 'VND', 1, 2500, 'g', 0, 'laptops/asus-rog-strix-g16.jpg', 2, 'ASUS ROG Strix G16 (i7-13650HX / 16GB / 512GB / RTX 4060)', '', 0, 0, 0, 0, 1, 4, 1, '0', 1, 1, 1, 11, 0, 0, 1, 1, 'ASUS ROG Strix G16 (i7-13650HX / 16GB / 512GB / RTX 4060)', 'asus-rog-strix-g16', 'Laptop Gaming cao cấp màn hình 16 inch 165Hz, tản nhiệt 3 quạt cực mát.', '<p><strong>Thông số kỹ thuật</strong></p><ul><li>CPU: Intel Core i7-13650HX</li><li>RAM: 16GB</li><li>Ổ cứng: SSD 512GB</li><li>Card đồ hoạ: NVIDIA RTX 4060</li><li>Màn hình: 16.0 inch, WUXGA 165Hz</li><li>Trọng lượng: 2.5 kg</li><li>Pin: khoảng 5 giờ (ước tính)</li></ul><p>Phù hợp: Gaming, Đồ hoạ</p>', '', '', '', ''),
(2, 2, 1, 1432365534, 1432365970, 1, 1432365534, 0, 2, 'V02', 50, 18990000, '', 0, 'VND', 1, 2500, 'g', 0, 'laptops/acer-nitro-5-tiger.jpg', 2, 'Acer Nitro 5 Tiger (i5-12500H / 16GB / 512GB / RTX 3050)', '', 0, 0, 0, 0, 1, 4, 1, '0', 1, 1, 1, 2, 0, 0, 0, 1, 'Acer Nitro 5 Tiger (i5-12500H / 16GB / 512GB / RTX 3050)', 'acer-nitro-5-tiger', 'Laptop Gaming quốc dân bền bỉ, chiến mượt mọi tựa game eSports.', '<p><strong>Thông số kỹ thuật</strong></p><ul><li>CPU: Intel Core i5-12500H</li><li>RAM: 16GB</li><li>Ổ cứng: SSD 512GB</li><li>Card đồ hoạ: NVIDIA RTX 3050</li><li>Màn hình: 15.6 inch, FHD 144Hz</li><li>Trọng lượng: 2.5 kg</li><li>Pin: khoảng 5 giờ (ước tính)</li></ul><p>Phù hợp: Gaming</p>', '', '', '', ''),
(3, 3, 1, 1432366714, 1432366740, 1, 1432366714, 0, 2, 'V03', 14, 26490000, '', 0, 'VND', 1, 1240, 'g', 0, 'laptops/macbook-air-m3-2024.jpg', 2, 'MacBook Air M3 13 inch 2024 (8GB / 256GB SSD)', '', 0, 0, 0, 0, 1, 4, 1, '0', 1, 1, 1, 4, 0, 0, 1, 1, 'MacBook Air M3 13 inch 2024 (8GB / 256GB SSD)', 'macbook-air-m3-2024', 'Thiết kế siêu mỏng nhẹ, thời lượng pin lên đến 18 giờ làm việc liên tục.', '<p><strong>Thông số kỹ thuật</strong></p><ul><li>CPU: Apple M3</li><li>RAM: 8GB</li><li>Ổ cứng: SSD 256GB</li><li>Card đồ hoạ: Apple M3 GPU 8 nhân</li><li>Màn hình: 13.6 inch, Liquid Retina</li><li>Trọng lượng: 1.24 kg</li><li>Pin: khoảng 18 giờ (ước tính)</li></ul><p>Phù hợp: Mỏng nhẹ, Văn phòng, Học tập, Lập trình</p>', '', '', '', ''),
(4, 2, 1, 1432367089, 1432367089, 1, 1432367089, 0, 2, 'S000004', 17, 38500000, '', 0, 'VND', 1, 1260, 'g', 0, 'laptops/dell-xps-13-plus-9320.jpg', 2, 'Dell XPS 13 Plus 9320 (i7-1360P / 16GB / 512GB OLED)', '', 0, 0, 0, 0, 1, 4, 1, '0', 1, 1, 1, 5, 0, 0, 3, 1, 'Dell XPS 13 Plus 9320 (i7-1360P / 16GB / 512GB OLED)', 'dell-xps-13-plus-9320', 'Ultrabook doanh nhân sang trọng bậc nhất với màn hình cảm ứng OLED 3.5K.', '<p><strong>Thông số kỹ thuật</strong></p><ul><li>CPU: Intel Core i7-1360P</li><li>RAM: 16GB</li><li>Ổ cứng: SSD 512GB</li><li>Card đồ hoạ: Intel Iris Xe</li><li>Màn hình: 13.4 inch, OLED 3.5K cảm ứng</li><li>Trọng lượng: 1.26 kg</li><li>Pin: khoảng 11 giờ (ước tính)</li></ul><p>Phù hợp: Doanh nhân, Mỏng nhẹ, Văn phòng</p>', '', '', '', ''),
(5, 2, 1, 1432367366, 1432367366, 1, 1432367366, 0, 2, 'S000005', 30, 34990000, '', 0, 'VND', 1, 2500, 'g', 0, 'laptops/lenovo-legion-5-pro.jpg', 2, 'Lenovo Legion 5 Pro (Ryzen 7 7745HX / 16GB / 1TB / RTX 4060)', '', 0, 0, 0, 0, 1, 4, 1, '0', 1, 1, 1, 1, 0, 0, 0, 1, 'Lenovo Legion 5 Pro (Ryzen 7 7745HX / 16GB / 1TB / RTX 4060)', 'lenovo-legion-5-pro', 'Màn hình chuẩn màu 100% sRGB 240Hz chuyên dụng cho cả Gaming và Đồ họa.', '<p><strong>Thông số kỹ thuật</strong></p><ul><li>CPU: AMD Ryzen 7 7745HX</li><li>RAM: 16GB</li><li>Ổ cứng: SSD 1TB</li><li>Card đồ hoạ: NVIDIA RTX 4060</li><li>Màn hình: 16.0 inch, WQXGA 240Hz</li><li>Trọng lượng: 2.5 kg</li><li>Pin: khoảng 6 giờ (ước tính)</li></ul><p>Phù hợp: Gaming, Đồ hoạ</p>', '', '', '', ''),
(6, 2, 1, 1432367846, 1432370007, 1, 1432367846, 0, 2, 'S000006', 15, 15490000, '', 0, 'VND', 1, 1750, 'g', 0, 'laptops/hp-pavilion-15-eg3093tu.jpg', 2, 'HP Pavilion 15 (i5-1335U / 16GB / 512GB / 15.6 FHD)', '', 0, 0, 0, 0, 1, 4, 1, '0', 1, 1, 1, 8, 0, 0, 0, 1, 'HP Pavilion 15 (i5-1335U / 16GB / 512GB / 15.6 FHD)', 'hp-pavilion-15-eg3093tu', 'Laptop học tập - văn phòng vỏ kim loại thanh lịch, bàn phím số tiện lợi.', '<p><strong>Thông số kỹ thuật</strong></p><ul><li>CPU: Intel Core i5-1335U</li><li>RAM: 16GB</li><li>Ổ cứng: SSD 512GB</li><li>Card đồ hoạ: Intel Iris Xe</li><li>Màn hình: 15.6 inch, FHD</li><li>Trọng lượng: 1.75 kg</li><li>Pin: khoảng 8 giờ (ước tính)</li></ul><p>Phù hợp: Học tập, Văn phòng</p>', '', '', '', ''),
(8, 2, 1, 1432605984, 1432605984, 1, 1432605984, 0, 2, 'S000008', 15, 16990000, '', 0, 'VND', 1, 1700, 'g', 0, 'laptops/asus-vivobook-15-oled.jpg', 2, 'ASUS Vivobook 15 OLED (i5-13500H / 16GB / 512GB)', '', 0, 0, 0, 0, 1, 4, 1, '0', 1, 1, 1, 2, 0, 0, 0, 1, 'ASUS Vivobook 15 OLED (i5-13500H / 16GB / 512GB)', 'asus-vivobook-15-oled', 'Màn hình OLED rực rỡ bảo vệ mắt, chip dòng H mạnh mẽ cho sinh viên kỹ thuật.', '<p><strong>Thông số kỹ thuật</strong></p><ul><li>CPU: Intel Core i5-13500H</li><li>RAM: 16GB</li><li>Ổ cứng: SSD 512GB</li><li>Card đồ hoạ: Intel Iris Xe</li><li>Màn hình: 15.6 inch, OLED FHD</li><li>Trọng lượng: 1.7 kg</li><li>Pin: khoảng 8 giờ (ước tính)</li></ul><p>Phù hợp: Học tập, Văn phòng, Lập trình, Đồ hoạ</p>', '', '', '', ''),
(9, 3, 1, 1432606317, 1432629809, 1, 1432606317, 0, 2, 'S000009', 10, 47990000, '', 0, 'VND', 1, 1610, 'g', 1, 'laptops/macbook-pro-14-m3-pro.jpg', 2, 'MacBook Pro 14 M3 Pro (18GB / 512GB SSD)', '', 0, 0, 0, 0, 1, 4, 1, '0', 1, 1, 1, 3, 0, 0, 0, 1, 'MacBook Pro 14 M3 Pro (18GB / 512GB SSD)', 'macbook-pro-14-m3-pro', 'Cỗ máy dựng phim, lập trình chuyên nghiệp với màn hình Liquid Retina XDR.', '<p><strong>Thông số kỹ thuật</strong></p><ul><li>CPU: Apple M3 Pro</li><li>RAM: 18GB</li><li>Ổ cứng: SSD 512GB</li><li>Card đồ hoạ: Apple M3 Pro GPU 14 nhân</li><li>Màn hình: 14.2 inch, Liquid Retina XDR</li><li>Trọng lượng: 1.61 kg</li><li>Pin: khoảng 17 giờ (ước tính)</li></ul><p>Phù hợp: Đồ hoạ, Lập trình</p>', '', '', '', ''),
(7, 2, 1, 1432369124, 1432369433, 1, 1432369124, 0, 2, 'S000007', 50, 25990000, '', 0, 'VND', 1, 2250, 'g', 0, 'laptops/msi-katana-15-b13vek.jpg', 2, 'MSI Katana 15 (i7-13620H / 16GB / 512GB / RTX 4050)', '', 0, 0, 0, 0, 1, 4, 1, '0', 1, 1, 1, 4, 0, 0, 0, 1, 'MSI Katana 15 (i7-13620H / 16GB / 512GB / RTX 4050)', 'msi-katana-15-b13vek', 'Bàn phím RGB 4 vùng nổi bật, hiệu năng vượt trội trong phân khúc tầm trung.', '<p><strong>Thông số kỹ thuật</strong></p><ul><li>CPU: Intel Core i7-13620H</li><li>RAM: 16GB</li><li>Ổ cứng: SSD 512GB</li><li>Card đồ hoạ: NVIDIA RTX 4050</li><li>Màn hình: 15.6 inch, FHD 144Hz</li><li>Trọng lượng: 2.25 kg</li><li>Pin: khoảng 5 giờ (ước tính)</li></ul><p>Phù hợp: Gaming</p>', '', '', '', ''),
(10, 2, 1, 1795982400, 1795982400, 1, 1795982400, 0, 2, 'LT010', 15, 9490000, '', 0, 'VND', 1, 1700, 'g', 0, 'laptops/acer-aspire-3-a315-24p.jpg', 2, 'Acer Aspire 3 A315-24P (Ryzen 3 7320U / 8GB / 256GB)', '', 0, 0, 0, 0, 1, 4, 1, '0', 1, 1, 1, 33, 0, 0, 3, 1, 'Acer Aspire 3 A315-24P (Ryzen 3 7320U / 8GB / 256GB)', 'acer-aspire-3-a315-24p', 'Máy giá rẻ cho học sinh, sinh viên, đáp ứng tốt học online và văn phòng cơ bản.', '<p><strong>Thông số kỹ thuật</strong></p><ul><li>CPU: AMD Ryzen 3 7320U</li><li>RAM: 8GB</li><li>Ổ cứng: SSD 256GB</li><li>Card đồ hoạ: AMD Radeon Graphics</li><li>Màn hình: 15.6 inch, FHD</li><li>Trọng lượng: 1.7 kg</li><li>Pin: khoảng 7 giờ (ước tính)</li></ul><p>Phù hợp: Học tập, Văn phòng</p>', '', '', '', ''),
(11, 2, 1, 1795978800, 1795978800, 1, 1795978800, 0, 2, 'LT011', 22, 10990000, '', 0, 'VND', 1, 1620, 'g', 0, 'laptops/lenovo-ideapad-slim-3-15iru8.jpg', 2, 'Lenovo IdeaPad Slim 3 15IRU8 (i3-1315U / 8GB / 256GB)', '', 0, 0, 0, 0, 1, 4, 1, '0', 1, 1, 1, 5, 0, 0, 6, 1, 'Lenovo IdeaPad Slim 3 15IRU8 (i3-1315U / 8GB / 256GB)', 'lenovo-ideapad-slim-3-15iru8', 'Thiết kế mỏng, bàn phím số đầy đủ, phù hợp học tập và làm việc hằng ngày.', '<p><strong>Thông số kỹ thuật</strong></p><ul><li>CPU: Intel Core i3-1315U</li><li>RAM: 8GB</li><li>Ổ cứng: SSD 256GB</li><li>Card đồ hoạ: Intel UHD Graphics</li><li>Màn hình: 15.6 inch, FHD</li><li>Trọng lượng: 1.62 kg</li><li>Pin: khoảng 8 giờ (ước tính)</li></ul><p>Phù hợp: Học tập, Văn phòng</p>', '', '', '', ''),
(12, 2, 1, 1795975200, 1795975200, 1, 1795975200, 0, 2, 'LT012', 29, 12490000, '', 0, 'VND', 1, 1690, 'g', 0, 'laptops/hp-15s-fq5.jpg', 2, 'HP 15s-fq5 (i5-1235U / 8GB / 512GB)', '', 0, 0, 0, 0, 1, 4, 1, '0', 1, 1, 1, 15, 0, 0, 0, 1, 'HP 15s-fq5 (i5-1235U / 8GB / 512GB)', 'hp-15s-fq5', 'Hiệu năng ổn định cho văn phòng, ổ cứng 512GB rộng rãi, giá dễ tiếp cận.', '<p><strong>Thông số kỹ thuật</strong></p><ul><li>CPU: Intel Core i5-1235U</li><li>RAM: 8GB</li><li>Ổ cứng: SSD 512GB</li><li>Card đồ hoạ: Intel Iris Xe</li><li>Màn hình: 15.6 inch, FHD</li><li>Trọng lượng: 1.69 kg</li><li>Pin: khoảng 7 giờ (ước tính)</li></ul><p>Phù hợp: Học tập, Văn phòng</p>', '', '', '', ''),
(13, 2, 1, 1795971600, 1795971600, 1, 1795971600, 0, 2, 'LT013', 6, 11990000, '', 0, 'VND', 1, 1630, 'g', 0, 'laptops/asus-vivobook-go-15-e1504.jpg', 2, 'ASUS Vivobook Go 15 E1504 (Ryzen 5 7520U / 16GB / 512GB)', '', 0, 0, 0, 0, 1, 4, 1, '0', 1, 1, 1, 26, 0, 0, 3, 1, 'ASUS Vivobook Go 15 E1504 (Ryzen 5 7520U / 16GB / 512GB)', 'asus-vivobook-go-15-e1504', 'RAM 16GB hiếm có trong tầm giá 12 triệu, đa nhiệm mượt cho sinh viên.', '<p><strong>Thông số kỹ thuật</strong></p><ul><li>CPU: AMD Ryzen 5 7520U</li><li>RAM: 16GB</li><li>Ổ cứng: SSD 512GB</li><li>Card đồ hoạ: AMD Radeon Graphics</li><li>Màn hình: 15.6 inch, FHD</li><li>Trọng lượng: 1.63 kg</li><li>Pin: khoảng 8 giờ (ước tính)</li></ul><p>Phù hợp: Học tập, Văn phòng</p>', '', '', '', ''),
(14, 2, 1, 1795968000, 1795968000, 1, 1795968000, 0, 2, 'LT014', 13, 14990000, '', 0, 'VND', 1, 1650, 'g', 0, 'laptops/dell-inspiron-15-3520.jpg', 2, 'Dell Inspiron 15 3520 (i5-1235U / 16GB / 512GB)', '', 0, 0, 0, 0, 1, 4, 1, '0', 1, 1, 1, 37, 0, 0, 6, 1, 'Dell Inspiron 15 3520 (i5-1235U / 16GB / 512GB)', 'dell-inspiron-15-3520', 'Máy bền bỉ của Dell cho học tập, văn phòng, màn hình 120Hz mượt mắt.', '<p><strong>Thông số kỹ thuật</strong></p><ul><li>CPU: Intel Core i5-1235U</li><li>RAM: 16GB</li><li>Ổ cứng: SSD 512GB</li><li>Card đồ hoạ: Intel Iris Xe</li><li>Màn hình: 15.6 inch, FHD 120Hz</li><li>Trọng lượng: 1.65 kg</li><li>Pin: khoảng 8 giờ (ước tính)</li></ul><p>Phù hợp: Học tập, Văn phòng</p>', '', '', '', ''),
(15, 2, 1, 1795964400, 1795964400, 1, 1795964400, 0, 2, 'LT015', 20, 16490000, '', 0, 'VND', 1, 1460, 'g', 0, 'laptops/lenovo-ideapad-slim-5-14.jpg', 2, 'Lenovo IdeaPad Slim 5 14 (Ryzen 7 7730U / 16GB / 512GB)', '', 0, 0, 0, 0, 1, 4, 1, '0', 1, 1, 1, 8, 0, 0, 0, 1, 'Lenovo IdeaPad Slim 5 14 (Ryzen 7 7730U / 16GB / 512GB)', 'lenovo-ideapad-slim-5-14', 'Chip Ryzen 7 mạnh, thân máy kim loại mỏng nhẹ, pin dùng cả ngày.', '<p><strong>Thông số kỹ thuật</strong></p><ul><li>CPU: AMD Ryzen 7 7730U</li><li>RAM: 16GB</li><li>Ổ cứng: SSD 512GB</li><li>Card đồ hoạ: AMD Radeon Graphics</li><li>Màn hình: 14.0 inch, WUXGA IPS</li><li>Trọng lượng: 1.46 kg</li><li>Pin: khoảng 11 giờ (ước tính)</li></ul><p>Phù hợp: Học tập, Văn phòng, Lập trình, Mỏng nhẹ</p>', '', '', '', ''),
(16, 2, 1, 1795960800, 1795960800, 1, 1795960800, 0, 2, 'LT016', 27, 17490000, '', 0, 'VND', 1, 1500, 'g', 0, 'laptops/hp-pavilion-x360-14.jpg', 2, 'HP Pavilion x360 14 (i5-1335U / 16GB / 512GB)', '', 0, 0, 0, 0, 1, 4, 1, '0', 1, 1, 1, 20, 0, 0, 3, 1, 'HP Pavilion x360 14 (i5-1335U / 16GB / 512GB)', 'hp-pavilion-x360-14', 'Laptop 2 trong 1 xoay gập 360 độ, màn hình cảm ứng, tiện ghi chú và vẽ.', '<p><strong>Thông số kỹ thuật</strong></p><ul><li>CPU: Intel Core i5-1335U</li><li>RAM: 16GB</li><li>Ổ cứng: SSD 512GB</li><li>Card đồ hoạ: Intel Iris Xe</li><li>Màn hình: 14.0 inch, FHD cảm ứng xoay 360 độ</li><li>Trọng lượng: 1.5 kg</li><li>Pin: khoảng 9 giờ (ước tính)</li></ul><p>Phù hợp: 2 trong 1, Học tập, Văn phòng, Mỏng nhẹ</p>', '', '', '', ''),
(17, 2, 1, 1795957200, 1795957200, 1, 1795957200, 0, 2, 'LT017', 34, 18490000, '', 0, 'VND', 1, 1320, 'g', 0, 'laptops/acer-swift-go-14.jpg', 2, 'Acer Swift Go 14 (i5-13500H / 16GB / 512GB OLED)', '', 0, 0, 0, 0, 1, 4, 1, '0', 1, 1, 1, 30, 0, 0, 6, 1, 'Acer Swift Go 14 (i5-13500H / 16GB / 512GB OLED)', 'acer-swift-go-14', 'Màn hình OLED 2.8K đẹp, thân máy mỏng nhẹ, chip dòng H mạnh mẽ.', '<p><strong>Thông số kỹ thuật</strong></p><ul><li>CPU: Intel Core i5-13500H</li><li>RAM: 16GB</li><li>Ổ cứng: SSD 512GB</li><li>Card đồ hoạ: Intel Iris Xe</li><li>Màn hình: 14.0 inch, OLED 2.8K 90Hz</li><li>Trọng lượng: 1.32 kg</li><li>Pin: khoảng 10 giờ (ước tính)</li></ul><p>Phù hợp: Mỏng nhẹ, Học tập, Văn phòng, Đồ hoạ</p>', '', '', '', ''),
(18, 2, 1, 1795953600, 1795953600, 1, 1795953600, 0, 2, 'LT018', 11, 19990000, '', 0, 'VND', 1, 1200, 'g', 0, 'laptops/asus-zenbook-14-oled.jpg', 2, 'ASUS Zenbook 14 OLED (Core Ultra 5 125H / 16GB / 512GB)', '', 0, 0, 0, 0, 1, 4, 1, '0', 1, 1, 1, 41, 0, 0, 0, 1, 'ASUS Zenbook 14 OLED (Core Ultra 5 125H / 16GB / 512GB)', 'asus-zenbook-14-oled', 'Siêu mỏng nhẹ 1,2kg, màn hình OLED 120Hz, pin lâu cho người hay di chuyển.', '<p><strong>Thông số kỹ thuật</strong></p><ul><li>CPU: Intel Core Ultra 5 125H</li><li>RAM: 16GB</li><li>Ổ cứng: SSD 512GB</li><li>Card đồ hoạ: Intel Arc Graphics</li><li>Màn hình: 14.0 inch, OLED 2.8K 120Hz</li><li>Trọng lượng: 1.2 kg</li><li>Pin: khoảng 12 giờ (ước tính)</li></ul><p>Phù hợp: Mỏng nhẹ, Doanh nhân, Văn phòng, Lập trình</p>', '', '', '', ''),
(19, 2, 1, 1795950000, 1795950000, 1, 1795950000, 0, 2, 'LT019', 18, 19490000, '', 0, 'VND', 1, 1410, 'g', 0, 'laptops/lenovo-thinkpad-e14-gen-5.jpg', 2, 'Lenovo ThinkPad E14 Gen 5 (i5-1335U / 16GB / 512GB)', '', 0, 0, 0, 0, 1, 4, 1, '0', 1, 1, 1, 12, 0, 0, 3, 1, 'Lenovo ThinkPad E14 Gen 5 (i5-1335U / 16GB / 512GB)', 'lenovo-thinkpad-e14-gen-5', 'Dòng ThinkPad bền bỉ, bàn phím gõ êm chuẩn doanh nghiệp, hợp lập trình và văn phòng.', '<p><strong>Thông số kỹ thuật</strong></p><ul><li>CPU: Intel Core i5-1335U</li><li>RAM: 16GB</li><li>Ổ cứng: SSD 512GB</li><li>Card đồ hoạ: Intel Iris Xe</li><li>Màn hình: 14.0 inch, FHD IPS</li><li>Trọng lượng: 1.41 kg</li><li>Pin: khoảng 10 giờ (ước tính)</li></ul><p>Phù hợp: Doanh nhân, Văn phòng, Lập trình</p>', '', '', '', ''),
(20, 2, 1, 1795946400, 1795946400, 1, 1795946400, 0, 2, 'LT020', 25, 17990000, '', 0, 'VND', 1, 2400, 'g', 0, 'laptops/lenovo-loq-15iax9.jpg', 2, 'Lenovo LOQ 15IAX9 (i5-12450HX / 16GB / 512GB / RTX 3050)', '', 0, 0, 0, 0, 1, 4, 1, '0', 1, 1, 1, 24, 0, 0, 6, 1, 'Lenovo LOQ 15IAX9 (i5-12450HX / 16GB / 512GB / RTX 3050)', 'lenovo-loq-15iax9', 'Laptop gaming tầm giá dễ chịu, đủ sức chiến các game eSports phổ biến.', '<p><strong>Thông số kỹ thuật</strong></p><ul><li>CPU: Intel Core i5-12450HX</li><li>RAM: 16GB</li><li>Ổ cứng: SSD 512GB</li><li>Card đồ hoạ: NVIDIA RTX 3050 6GB</li><li>Màn hình: 15.6 inch, FHD 144Hz</li><li>Trọng lượng: 2.4 kg</li><li>Pin: khoảng 5 giờ (ước tính)</li></ul><p>Phù hợp: Gaming</p>', '', '', '', ''),
(21, 2, 1, 1795942800, 1795942800, 1, 1795942800, 0, 2, 'LT021', 32, 20990000, '', 0, 'VND', 1, 1860, 'g', 0, 'laptops/msi-thin-gf63-12ve.jpg', 2, 'MSI Thin GF63 12VE (i5-12450H / 16GB / 512GB / RTX 4050)', '', 0, 0, 0, 0, 1, 4, 1, '0', 1, 1, 1, 35, 0, 0, 0, 1, 'MSI Thin GF63 12VE (i5-12450H / 16GB / 512GB / RTX 4050)', 'msi-thin-gf63-12ve', 'Gaming nhẹ nhất phân khúc (1,86kg), card RTX 4050 chiến tốt game phổ biến.', '<p><strong>Thông số kỹ thuật</strong></p><ul><li>CPU: Intel Core i5-12450H</li><li>RAM: 16GB</li><li>Ổ cứng: SSD 512GB</li><li>Card đồ hoạ: NVIDIA RTX 4050</li><li>Màn hình: 15.6 inch, FHD 144Hz</li><li>Trọng lượng: 1.86 kg</li><li>Pin: khoảng 5 giờ (ước tính)</li></ul><p>Phù hợp: Gaming</p>', '', '', '', ''),
(22, 2, 1, 1795939200, 1795939200, 1, 1795939200, 0, 2, 'LT022', 9, 22990000, '', 0, 'VND', 1, 2200, 'g', 0, 'laptops/asus-tuf-gaming-a15-fa507.jpg', 2, 'ASUS TUF Gaming A15 FA507 (Ryzen 5 7535HS / 16GB / 512GB / RTX 4050)', '', 0, 0, 0, 0, 1, 4, 1, '0', 1, 1, 1, 5, 0, 0, 3, 1, 'ASUS TUF Gaming A15 FA507 (Ryzen 5 7535HS / 16GB / 512GB / RTX 4050)', 'asus-tuf-gaming-a15-fa507', 'Gaming bền chuẩn quân đội, tản nhiệt tốt, vừa chơi game vừa làm đồ hoạ cơ bản.', '<p><strong>Thông số kỹ thuật</strong></p><ul><li>CPU: AMD Ryzen 5 7535HS</li><li>RAM: 16GB</li><li>Ổ cứng: SSD 512GB</li><li>Card đồ hoạ: NVIDIA RTX 4050</li><li>Màn hình: 15.6 inch, FHD 144Hz</li><li>Trọng lượng: 2.2 kg</li><li>Pin: khoảng 6 giờ (ước tính)</li></ul><p>Phù hợp: Gaming, Đồ hoạ</p>', '', '', '', ''),
(23, 3, 1, 1795935600, 1795935600, 1, 1795935600, 0, 2, 'LT023', 16, 21990000, '', 0, 'VND', 1, 1240, 'g', 0, 'laptops/macbook-air-13-inch-m2.jpg', 2, 'MacBook Air 13 inch M2 (M2 / 8GB / 256GB SSD)', '', 0, 0, 0, 0, 1, 4, 1, '0', 1, 1, 1, 16, 0, 0, 6, 1, 'MacBook Air 13 inch M2 (M2 / 8GB / 256GB SSD)', 'macbook-air-13-inch-m2', 'Thiết kế mỏng nhẹ, thời lượng pin cả ngày, êm và không quạt.', '<p><strong>Thông số kỹ thuật</strong></p><ul><li>CPU: Apple M2</li><li>RAM: 8GB</li><li>Ổ cứng: SSD 256GB</li><li>Card đồ hoạ: Apple M2 GPU 8 nhân</li><li>Màn hình: 13.6 inch, Liquid Retina</li><li>Trọng lượng: 1.24 kg</li><li>Pin: khoảng 18 giờ (ước tính)</li></ul><p>Phù hợp: Mỏng nhẹ, Văn phòng, Học tập</p>', '', '', '', ''),
(24, 2, 1, 1795932000, 1795932000, 1, 1795932000, 0, 2, 'LT024', 23, 24990000, '', 0, 'VND', 1, 1600, 'g', 0, 'laptops/dell-inspiron-14-plus-7440.jpg', 2, 'Dell Inspiron 14 Plus 7440 (Core Ultra 7 155H / 16GB / 1TB)', '', 0, 0, 0, 0, 1, 4, 1, '0', 1, 1, 1, 27, 0, 0, 0, 1, 'Dell Inspiron 14 Plus 7440 (Core Ultra 7 155H / 16GB / 1TB)', 'dell-inspiron-14-plus-7440', 'Cấu hình mạnh cho lập trình và đồ hoạ nhẹ, màn hình 2.2K sắc nét.', '<p><strong>Thông số kỹ thuật</strong></p><ul><li>CPU: Intel Core Ultra 7 155H</li><li>RAM: 16GB</li><li>Ổ cứng: SSD 1TB</li><li>Card đồ hoạ: Intel Arc Graphics</li><li>Màn hình: 14.0 inch, 2.2K IPS</li><li>Trọng lượng: 1.6 kg</li><li>Pin: khoảng 11 giờ (ước tính)</li></ul><p>Phù hợp: Lập trình, Đồ hoạ, Văn phòng</p>', '', '', '', ''),
(25, 2, 1, 1795928400, 1795928400, 1, 1795928400, 0, 2, 'LT025', 30, 26900000, '', 0, 'VND', 1, 999, 'g', 0, 'laptops/lg-gram-14-2023.jpg', 2, 'LG gram 14 (2023) (i7-1360P / 16GB / 512GB)', '', 0, 0, 0, 0, 1, 4, 1, '0', 1, 1, 1, 38, 0, 0, 3, 1, 'LG gram 14 (2023) (i7-1360P / 16GB / 512GB)', 'lg-gram-14-2023', 'Nhẹ chưa tới 1kg nhưng vẫn bền, pin lâu, lựa chọn cho người đi lại nhiều.', '<p><strong>Thông số kỹ thuật</strong></p><ul><li>CPU: Intel Core i7-1360P</li><li>RAM: 16GB</li><li>Ổ cứng: SSD 512GB</li><li>Card đồ hoạ: Intel Iris Xe</li><li>Màn hình: 14.0 inch, WUXGA IPS</li><li>Trọng lượng: 0.999 kg</li><li>Pin: khoảng 15 giờ (ước tính)</li></ul><p>Phù hợp: Mỏng nhẹ, Doanh nhân, Văn phòng</p>', '', '', '', ''),
(26, 2, 1, 1795924800, 1795924800, 1, 1795924800, 0, 2, 'LT026', 7, 31990000, '', 0, 'VND', 1, 1800, 'g', 0, 'laptops/asus-vivobook-pro-15-oled.jpg', 2, 'ASUS Vivobook Pro 15 OLED (i7-13700H / 16GB / 1TB / RTX 4050)', '', 0, 0, 0, 0, 1, 4, 1, '0', 1, 1, 1, 11, 0, 0, 6, 1, 'ASUS Vivobook Pro 15 OLED (i7-13700H / 16GB / 1TB / RTX 4050)', 'asus-vivobook-pro-15-oled', 'Màn hình OLED chuẩn màu, card rời RTX 4050, hợp thiết kế đồ hoạ và dựng video.', '<p><strong>Thông số kỹ thuật</strong></p><ul><li>CPU: Intel Core i7-13700H</li><li>RAM: 16GB</li><li>Ổ cứng: SSD 1TB</li><li>Card đồ hoạ: NVIDIA RTX 4050</li><li>Màn hình: 15.6 inch, OLED 2.8K</li><li>Trọng lượng: 1.8 kg</li><li>Pin: khoảng 7 giờ (ước tính)</li></ul><p>Phù hợp: Đồ hoạ, Lập trình, Gaming</p>', '', '', '', ''),
(27, 3, 1, 1795921200, 1795921200, 1, 1795921200, 0, 2, 'LT027', 14, 36990000, '', 0, 'VND', 1, 1510, 'g', 0, 'laptops/macbook-air-15-inch-m3.jpg', 2, 'MacBook Air 15 inch M3 (M3 / 16GB / 512GB SSD)', '', 0, 0, 0, 0, 1, 4, 1, '0', 1, 1, 1, 21, 0, 0, 0, 1, 'MacBook Air 15 inch M3 (M3 / 16GB / 512GB SSD)', 'macbook-air-15-inch-m3', 'Màn hình lớn 15 inch, RAM 16GB, mỏng nhẹ mà vẫn đủ mạnh cho làm việc sáng tạo.', '<p><strong>Thông số kỹ thuật</strong></p><ul><li>CPU: Apple M3</li><li>RAM: 16GB</li><li>Ổ cứng: SSD 512GB</li><li>Card đồ hoạ: Apple M3 GPU 10 nhân</li><li>Màn hình: 15.3 inch, Liquid Retina</li><li>Trọng lượng: 1.51 kg</li><li>Pin: khoảng 18 giờ (ước tính)</li></ul><p>Phù hợp: Mỏng nhẹ, Văn phòng, Lập trình, Đồ hoạ</p>', '', '', '', ''),
(28, 2, 1, 1795917600, 1795917600, 1, 1795917600, 0, 2, 'LT028', 21, 42990000, '', 0, 'VND', 1, 2350, 'g', 0, 'laptops/hp-omen-16.jpg', 2, 'HP OMEN 16 (i7-13700HX / 16GB / 1TB / RTX 4070)', '', 0, 0, 0, 0, 1, 4, 1, '0', 1, 1, 1, 31, 0, 0, 3, 1, 'HP OMEN 16 (i7-13700HX / 16GB / 1TB / RTX 4070)', 'hp-omen-16', 'Gaming cao cấp, card RTX 4070, màn hình QHD 165Hz, tản nhiệt mạnh.', '<p><strong>Thông số kỹ thuật</strong></p><ul><li>CPU: Intel Core i7-13700HX</li><li>RAM: 16GB</li><li>Ổ cứng: SSD 1TB</li><li>Card đồ hoạ: NVIDIA RTX 4070</li><li>Màn hình: 16.1 inch, QHD 165Hz</li><li>Trọng lượng: 2.35 kg</li><li>Pin: khoảng 5 giờ (ước tính)</li></ul><p>Phù hợp: Gaming, Đồ hoạ</p>', '', '', '', ''),
(29, 2, 1, 1795914000, 1795914000, 1, 1795914000, 0, 2, 'LT029', 15, 27990000, '', 0, 'VND', 1, 2650, 'g', 0, 'laptops/dell-g15-5530.jpg', 2, 'Dell G15 5530 (i7-13650HX / 16GB / 512GB / RTX 4050)', '', 0, 0, 0, 0, 1, 4, 1, '0', 1, 1, 1, 45, 0, 0, 11, 1, 'Dell G15 5530 (i7-13650HX / 16GB / 512GB / RTX 4050)', 'dell-g15-5530', 'Gaming mạnh mẽ giá hợp lý, chip HX hiệu năng cao, tản nhiệt Alienware.', '<p><strong>Thông số kỹ thuật</strong></p><ul><li>CPU: Intel Core i7-13650HX</li><li>RAM: 16GB</li><li>Ổ cứng: SSD 512GB</li><li>Card đồ hoạ: NVIDIA RTX 4050</li><li>Màn hình: 15.6 inch, FHD 120Hz</li><li>Trọng lượng: 2.65 kg</li><li>Pin: khoảng 5 giờ (ước tính)</li></ul><p>Phù hợp: Gaming</p>', '', '', '', ''),
(30, 4, 1, 1796400000, 1796400000, 1, 1796400000, 0, 2, 'LK001', 40, 650000, '', 0, 'VND', 1, 15, 'g', 0, 'linhkien/ram-laptop-kingston-fury-impact-8gb-ddr4-3200mhz.jpg', 2, 'RAM laptop Kingston Fury Impact 8GB DDR4 3200MHz', '', 0, 0, 0, 0, 1, 4, 1, '0', 1, 1, 1, 20, 0, 0, 3, 1, 'RAM laptop Kingston Fury Impact 8GB DDR4 3200MHz', 'ram-laptop-kingston-fury-impact-8gb-ddr4-3200mhz', 'RAM SODIMM DDR4 cho laptop, tăng tốc đa nhiệm, dễ nâng cấp.', '<p><strong>Thông tin sản phẩm</strong></p><ul><li>Dung lượng: 8GB</li><li>Chuẩn: DDR4 SO-DIMM</li><li>Tốc độ: 3200MHz</li><li>Bảo hành: 36 tháng</li></ul>', '', '', '', ''),
(31, 4, 1, 1796400000, 1796400000, 1, 1796400000, 0, 2, 'LK002', 35, 1150000, '', 0, 'VND', 1, 15, 'g', 0, 'linhkien/ram-laptop-kingston-fury-impact-16gb-ddr4-3200mhz.jpg', 2, 'RAM laptop Kingston Fury Impact 16GB DDR4 3200MHz', '', 0, 0, 0, 0, 1, 4, 1, '0', 1, 1, 1, 23, 0, 0, 4, 1, 'RAM laptop Kingston Fury Impact 16GB DDR4 3200MHz', 'ram-laptop-kingston-fury-impact-16gb-ddr4-3200mhz', 'RAM 16GB DDR4 cho laptop văn phòng, lập trình, đồ hoạ nhẹ.', '<p><strong>Thông tin sản phẩm</strong></p><ul><li>Dung lượng: 16GB</li><li>Chuẩn: DDR4 SO-DIMM</li><li>Tốc độ: 3200MHz</li><li>Bảo hành: 36 tháng</li></ul>', '', '', '', ''),
(32, 4, 1, 1796400000, 1796400000, 1, 1796400000, 0, 2, 'LK003', 30, 1450000, '', 0, 'VND', 1, 15, 'g', 0, 'linhkien/ram-laptop-crucial-16gb-ddr5-4800mhz.jpg', 2, 'RAM laptop Crucial 16GB DDR5 4800MHz', '', 0, 0, 0, 0, 1, 4, 1, '0', 1, 1, 1, 26, 0, 0, 5, 1, 'RAM laptop Crucial 16GB DDR5 4800MHz', 'ram-laptop-crucial-16gb-ddr5-4800mhz', 'RAM DDR5 cho laptop đời mới, băng thông cao.', '<p><strong>Thông tin sản phẩm</strong></p><ul><li>Dung lượng: 16GB</li><li>Chuẩn: DDR5 SO-DIMM</li><li>Tốc độ: 4800MHz</li><li>Bảo hành: 36 tháng</li></ul>', '', '', '', ''),
(33, 4, 1, 1796400000, 1796400000, 1, 1796400000, 0, 2, 'LK004', 15, 2990000, '', 0, 'VND', 1, 30, 'g', 0, 'linhkien/ram-laptop-corsair-vengeance-32gb-2x16gb-ddr5-5200mhz.jpg', 2, 'RAM laptop Corsair Vengeance 32GB (2x16GB) DDR5 5200MHz', '', 0, 0, 0, 0, 1, 4, 1, '0', 1, 1, 1, 29, 0, 0, 6, 1, 'RAM laptop Corsair Vengeance 32GB (2x16GB) DDR5 5200MHz', 'ram-laptop-corsair-vengeance-32gb-2x16gb-ddr5-5200mhz', 'Bộ RAM 32GB chạy kênh đôi cho laptop gaming và dựng phim.', '<p><strong>Thông tin sản phẩm</strong></p><ul><li>Dung lượng: 32GB (2 thanh 16GB)</li><li>Chuẩn: DDR5 SO-DIMM</li><li>Tốc độ: 5200MHz</li><li>Bảo hành: 36 tháng</li></ul>', '', '', '', ''),
(34, 4, 1, 1796400000, 1796400000, 1, 1796400000, 0, 2, 'LK005', 40, 1090000, '', 0, 'VND', 1, 9, 'g', 0, 'linhkien/ssd-samsung-980-500gb-nvme-m-2-pcie-3-0.jpg', 2, 'SSD Samsung 980 500GB NVMe M.2 PCIe 3.0', '', 0, 0, 0, 0, 1, 4, 1, '0', 1, 1, 1, 32, 0, 0, 7, 1, 'SSD Samsung 980 500GB NVMe M.2 PCIe 3.0', 'ssd-samsung-980-500gb-nvme-m-2-pcie-3-0', 'SSD NVMe tốc độ cao, nâng cấp laptop khởi động và mở ứng dụng nhanh hơn.', '<p><strong>Thông tin sản phẩm</strong></p><ul><li>Dung lượng: 500GB</li><li>Chuẩn: M.2 2280 NVMe PCIe 3.0</li><li>Tốc độ đọc: khoảng 3.100 MB/s</li><li>Bảo hành: 60 tháng</li></ul>', '', '', '', ''),
(35, 4, 1, 1796400000, 1796400000, 1, 1796400000, 0, 2, 'LK006', 40, 1790000, '', 0, 'VND', 1, 9, 'g', 0, 'linhkien/ssd-kingston-nv2-1tb-nvme-m-2-pcie-4-0.jpg', 2, 'SSD Kingston NV2 1TB NVMe M.2 PCIe 4.0', '', 0, 0, 0, 0, 1, 4, 1, '0', 1, 1, 1, 35, 0, 0, 8, 1, 'SSD Kingston NV2 1TB NVMe M.2 PCIe 4.0', 'ssd-kingston-nv2-1tb-nvme-m-2-pcie-4-0', 'SSD 1TB PCIe 4.0 giá tốt, phù hợp học tập và làm việc.', '<p><strong>Thông tin sản phẩm</strong></p><ul><li>Dung lượng: 1TB</li><li>Chuẩn: M.2 2280 NVMe PCIe 4.0</li><li>Tốc độ đọc: khoảng 3.500 MB/s</li><li>Bảo hành: 36 tháng</li></ul>', '', '', '', ''),
(36, 4, 1, 1796400000, 1796400000, 1, 1796400000, 0, 2, 'LK007', 25, 2290000, '', 0, 'VND', 1, 9, 'g', 0, 'linhkien/ssd-wd-black-sn770-1tb-nvme-m-2-pcie-4-0.jpg', 2, 'SSD WD Black SN770 1TB NVMe M.2 PCIe 4.0', '', 0, 0, 0, 0, 1, 4, 1, '0', 1, 1, 1, 38, 0, 0, 9, 1, 'SSD WD Black SN770 1TB NVMe M.2 PCIe 4.0', 'ssd-wd-black-sn770-1tb-nvme-m-2-pcie-4-0', 'SSD hiệu năng cao cho laptop gaming, load game nhanh.', '<p><strong>Thông tin sản phẩm</strong></p><ul><li>Dung lượng: 1TB</li><li>Chuẩn: M.2 2280 NVMe PCIe 4.0</li><li>Tốc độ đọc: khoảng 5.150 MB/s</li><li>Bảo hành: 60 tháng</li></ul>', '', '', '', ''),
(37, 4, 1, 1796400000, 1796400000, 1, 1796400000, 0, 2, 'LK008', 10, 4990000, '', 0, 'VND', 1, 9, 'g', 0, 'linhkien/ssd-samsung-990-pro-2tb-nvme-m-2-pcie-4-0.jpg', 2, 'SSD Samsung 990 Pro 2TB NVMe M.2 PCIe 4.0', '', 0, 0, 0, 0, 1, 4, 1, '0', 1, 1, 1, 41, 0, 0, 3, 1, 'SSD Samsung 990 Pro 2TB NVMe M.2 PCIe 4.0', 'ssd-samsung-990-pro-2tb-nvme-m-2-pcie-4-0', 'SSD cao cấp dung lượng lớn cho dân đồ hoạ và dựng video.', '<p><strong>Thông tin sản phẩm</strong></p><ul><li>Dung lượng: 2TB</li><li>Chuẩn: M.2 2280 NVMe PCIe 4.0</li><li>Tốc độ đọc: khoảng 7.450 MB/s</li><li>Bảo hành: 60 tháng</li></ul>', '', '', '', ''),
(38, 4, 1, 1796400000, 1796400000, 1, 1796400000, 0, 2, 'LK009', 30, 1890000, '', 0, 'VND', 1, 230, 'g', 0, 'linhkien/o-cung-di-dong-wd-my-passport-2tb-usb-3-0.jpg', 2, 'Ổ cứng di động WD My Passport 2TB USB 3.0', '', 0, 0, 0, 0, 1, 4, 1, '0', 1, 1, 1, 44, 0, 0, 4, 1, 'Ổ cứng di động WD My Passport 2TB USB 3.0', 'o-cung-di-dong-wd-my-passport-2tb-usb-3-0', 'Ổ cứng di động nhỏ gọn để sao lưu dữ liệu, có phần mềm mã hoá.', '<p><strong>Thông tin sản phẩm</strong></p><ul><li>Dung lượng: 2TB</li><li>Kết nối: USB 3.0</li><li>Kích thước: 2.5 inch</li><li>Bảo hành: 36 tháng</li></ul>', '', '', '', ''),
(39, 4, 1, 1796400000, 1796400000, 1, 1796400000, 0, 2, 'LK010', 50, 390000, '', 0, 'VND', 1, 300, 'g', 0, 'linhkien/sac-laptop-dell-65w-dau-kim-nho.jpg', 2, 'Sạc laptop Dell 65W đầu kim nhỏ', '', 0, 0, 0, 0, 1, 4, 1, '0', 1, 1, 1, 47, 0, 0, 5, 1, 'Sạc laptop Dell 65W đầu kim nhỏ', 'sac-laptop-dell-65w-dau-kim-nho', 'Adapter sạc thay thế cho nhiều dòng laptop Dell Inspiron, Vostro, Latitude.', '<p><strong>Thông tin sản phẩm</strong></p><ul><li>Công suất: 65W</li><li>Đầu cắm: Kim nhỏ 4.5mm</li><li>Điện áp: 19.5V - 3.34A</li><li>Bảo hành: 12 tháng</li></ul>', '', '', '', ''),
(40, 4, 1, 1796400000, 1796400000, 1, 1796400000, 0, 2, 'LK011', 50, 350000, '', 0, 'VND', 1, 280, 'g', 0, 'linhkien/sac-laptop-asus-65w-dau-4-0mm.jpg', 2, 'Sạc laptop ASUS 65W đầu 4.0mm', '', 0, 0, 0, 0, 1, 4, 1, '0', 1, 1, 1, 50, 0, 0, 6, 1, 'Sạc laptop ASUS 65W đầu 4.0mm', 'sac-laptop-asus-65w-dau-4-0mm', 'Adapter sạc thay thế cho laptop ASUS Vivobook, Zenbook.', '<p><strong>Thông tin sản phẩm</strong></p><ul><li>Công suất: 65W</li><li>Đầu cắm: 4.0 x 1.35 mm</li><li>Điện áp: 19V - 3.42A</li><li>Bảo hành: 12 tháng</li></ul>', '', '', '', ''),
(41, 4, 1, 1796400000, 1796400000, 1, 1796400000, 0, 2, 'LK012', 60, 120000, '', 0, 'VND', 1, 10, 'g', 0, 'linhkien/keo-tan-nhiet-arctic-mx-4-4g.jpg', 2, 'Keo tản nhiệt Arctic MX-4 4g', '', 0, 0, 0, 0, 1, 4, 1, '0', 1, 1, 1, 53, 0, 0, 7, 1, 'Keo tản nhiệt Arctic MX-4 4g', 'keo-tan-nhiet-arctic-mx-4-4g', 'Keo tản nhiệt hiệu suất cao, dùng thay keo khi vệ sinh laptop, PC.', '<p><strong>Thông tin sản phẩm</strong></p><ul><li>Khối lượng: 4g</li><li>Độ dẫn nhiệt: khoảng 8,5 W/mK</li><li>Màu: Xám</li></ul>', '', '', '', ''),
(42, 4, 1, 1796400000, 1796400000, 1, 1796400000, 0, 2, 'PK001', 60, 320000, '', 0, 'VND', 1, 91, 'g', 0, 'linhkien/chuot-khong-day-logitech-m331-silent-plus.jpg', 2, 'Chuột không dây Logitech M331 Silent Plus', '', 0, 0, 0, 0, 1, 4, 1, '0', 1, 1, 1, 56, 0, 0, 8, 1, 'Chuột không dây Logitech M331 Silent Plus', 'chuot-khong-day-logitech-m331-silent-plus', 'Chuột không dây click êm, pin dùng đến 24 tháng.', '<p><strong>Thông tin sản phẩm</strong></p><ul><li>Kết nối: Không dây 2.4GHz (USB)</li><li>Độ phân giải: 1000 DPI</li><li>Đặc điểm: Click êm giảm 90% tiếng ồn</li><li>Bảo hành: 12 tháng</li></ul>', '', '', '', ''),
(43, 4, 1, 1796400000, 1796400000, 1, 1796400000, 0, 2, 'PK002', 45, 450000, '', 0, 'VND', 1, 85, 'g', 0, 'linhkien/chuot-gaming-logitech-g102-lightsync.jpg', 2, 'Chuột gaming Logitech G102 Lightsync', '', 0, 0, 0, 0, 1, 4, 1, '0', 1, 1, 1, 59, 0, 0, 9, 1, 'Chuột gaming Logitech G102 Lightsync', 'chuot-gaming-logitech-g102-lightsync', 'Chuột gaming có dây, LED RGB, cảm biến 8.000 DPI.', '<p><strong>Thông tin sản phẩm</strong></p><ul><li>Kết nối: Có dây USB</li><li>Độ phân giải: tối đa 8.000 DPI</li><li>Đèn: RGB Lightsync</li><li>Bảo hành: 24 tháng</li></ul>', '', '', '', ''),
(44, 4, 1, 1796400000, 1796400000, 1, 1796400000, 0, 2, 'PK003', 20, 1990000, '', 0, 'VND', 1, 680, 'g', 0, 'linhkien/ban-phim-co-khong-day-keychron-k2-v2.jpg', 2, 'Bàn phím cơ không dây Keychron K2 V2', '', 0, 0, 0, 0, 1, 4, 1, '0', 1, 1, 1, 62, 0, 0, 3, 1, 'Bàn phím cơ không dây Keychron K2 V2', 'ban-phim-co-khong-day-keychron-k2-v2', 'Bàn phím cơ 75% kết nối Bluetooth và có dây, dùng được cả macOS và Windows.', '<p><strong>Thông tin sản phẩm</strong></p><ul><li>Kết nối: Bluetooth 5.1 / USB-C</li><li>Bố cục: 84 phím (75%)</li><li>Switch: Gateron</li><li>Pin: khoảng 4.000 mAh</li></ul>', '', '', '', ''),
(45, 4, 1, 1796400000, 1796400000, 1, 1796400000, 0, 2, 'PK004', 30, 1190000, '', 0, 'VND', 1, 147, 'g', 0, 'linhkien/tai-nghe-bluetooth-sony-wh-ch520.jpg', 2, 'Tai nghe Bluetooth Sony WH-CH520', '', 0, 0, 0, 0, 1, 4, 1, '0', 1, 1, 1, 65, 0, 0, 4, 1, 'Tai nghe Bluetooth Sony WH-CH520', 'tai-nghe-bluetooth-sony-wh-ch520', 'Tai nghe chụp tai nhẹ, pin dài, có micro đàm thoại.', '<p><strong>Thông tin sản phẩm</strong></p><ul><li>Kết nối: Bluetooth 5.2</li><li>Thời lượng pin: khoảng 50 giờ</li><li>Trọng lượng: 147g</li><li>Bảo hành: 12 tháng</li></ul>', '', '', '', ''),
(46, 4, 1, 1796400000, 1796400000, 1, 1796400000, 0, 2, 'PK005', 35, 790000, '', 0, 'VND', 1, 850, 'g', 0, 'linhkien/balo-laptop-targus-15-6-inch.jpg', 2, 'Balo laptop Targus 15.6 inch', '', 0, 0, 0, 0, 1, 4, 1, '0', 1, 1, 1, 68, 0, 0, 5, 1, 'Balo laptop Targus 15.6 inch', 'balo-laptop-targus-15-6-inch', 'Balo chống sốc, nhiều ngăn cho laptop đến 15.6 inch.', '<p><strong>Thông tin sản phẩm</strong></p><ul><li>Kích thước laptop: tối đa 15.6 inch</li><li>Chất liệu: Vải chống nước</li><li>Trọng lượng: khoảng 850g</li></ul>', '', '', '', ''),
(47, 4, 1, 1796400000, 1796400000, 1, 1796400000, 0, 2, 'PK006', 25, 590000, '', 0, 'VND', 1, 900, 'g', 0, 'linhkien/de-tan-nhiet-laptop-cooler-master-notepal-x-slim.jpg', 2, 'Đế tản nhiệt laptop Cooler Master NotePal X-Slim', '', 0, 0, 0, 0, 1, 4, 1, '0', 1, 1, 1, 71, 0, 0, 6, 1, 'Đế tản nhiệt laptop Cooler Master NotePal X-Slim', 'de-tan-nhiet-laptop-cooler-master-notepal-x-slim', 'Đế tản nhiệt mỏng, quạt lớn giúp laptop mát hơn khi chơi game.', '<p><strong>Thông tin sản phẩm</strong></p><ul><li>Kích thước laptop: đến 17 inch</li><li>Quạt: 200mm</li><li>Nguồn: USB</li></ul>', '', '', '', ''),
(48, 4, 1, 1796400000, 1796400000, 1, 1796400000, 0, 2, 'PK007', 40, 690000, '', 0, 'VND', 1, 70, 'g', 0, 'linhkien/hub-usb-c-ugreen-6-trong-1-hdmi-usb-3-0-sd.jpg', 2, 'Hub USB-C Ugreen 6 trong 1 (HDMI, USB 3.0, SD)', '', 0, 0, 0, 0, 1, 4, 1, '0', 1, 1, 1, 74, 0, 0, 7, 1, 'Hub USB-C Ugreen 6 trong 1 (HDMI, USB 3.0, SD)', 'hub-usb-c-ugreen-6-trong-1-hdmi-usb-3-0-sd', 'Hub mở rộng cổng cho laptop mỏng nhẹ: HDMI 4K, USB 3.0, khe thẻ SD.', '<p><strong>Thông tin sản phẩm</strong></p><ul><li>Cổng: HDMI 4K, 2x USB 3.0, SD, TF, USB-C PD</li><li>Chất liệu: Nhôm</li><li>Bảo hành: 18 tháng</li></ul>', '', '', '', ''),
(49, 4, 1, 1796400000, 1796400000, 1, 1796400000, 0, 2, 'PK008', 25, 1690000, '', 0, 'VND', 1, 162, 'g', 0, 'linhkien/webcam-logitech-c920-hd-pro-1080p.jpg', 2, 'Webcam Logitech C920 HD Pro 1080p', '', 0, 0, 0, 0, 1, 4, 1, '0', 1, 1, 1, 77, 0, 0, 8, 1, 'Webcam Logitech C920 HD Pro 1080p', 'webcam-logitech-c920-hd-pro-1080p', 'Webcam Full HD cho học online, họp trực tuyến và livestream.', '<p><strong>Thông tin sản phẩm</strong></p><ul><li>Độ phân giải: 1080p 30fps</li><li>Micro: 2 micro stereo</li><li>Kết nối: USB-A</li><li>Bảo hành: 24 tháng</li></ul>', '', '', '', '');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_shops_shops`
--

CREATE TABLE `nv4_shops_shops` (
  `id` tinyint(3) UNSIGNED NOT NULL,
  `name` varchar(250) NOT NULL,
  `location` mediumint(8) UNSIGNED NOT NULL DEFAULT 0,
  `address` varchar(250) NOT NULL,
  `description` text NOT NULL,
  `weight` tinyint(3) UNSIGNED NOT NULL,
  `status` tinyint(1) UNSIGNED NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_shops_shops_carrier`
--

CREATE TABLE `nv4_shops_shops_carrier` (
  `shops_id` tinyint(3) UNSIGNED NOT NULL,
  `carrier_id` tinyint(3) UNSIGNED NOT NULL,
  `config_id` tinyint(3) UNSIGNED NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_shops_tabs`
--

CREATE TABLE `nv4_shops_tabs` (
  `id` int(3) UNSIGNED NOT NULL,
  `icon` varchar(50) NOT NULL DEFAULT '',
  `content` varchar(50) NOT NULL DEFAULT '',
  `weight` int(10) UNSIGNED NOT NULL DEFAULT 1,
  `active` tinyint(1) NOT NULL DEFAULT 1,
  `vi_title` varchar(250) NOT NULL DEFAULT ''
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `nv4_shops_tabs`
--

INSERT INTO `nv4_shops_tabs` (`id`, `icon`, `content`, `weight`, `active`, `vi_title`) VALUES
(1, '', 'content_detail', 1, 1, 'Chi tiết sản phẩm'),
(2, '', 'content_comments', 2, 1, 'Bình luận'),
(3, '', 'content_rate', 3, 1, 'Đánh giá');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_shops_tags_id_vi`
--

CREATE TABLE `nv4_shops_tags_id_vi` (
  `id` int(11) NOT NULL,
  `tid` mediumint(9) NOT NULL,
  `keyword` varchar(65) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `nv4_shops_tags_id_vi`
--

INSERT INTO `nv4_shops_tags_id_vi` (`id`, `tid`, `keyword`) VALUES
(1, 1, 'thời trang'),
(1, 2, 'sang trọng'),
(1, 3, 'phù hợp'),
(1, 4, 'đi chơi'),
(6, 5, 'áo sơ mi'),
(10, 6, 'mũi nhọn'),
(11, 7, 'búp bê');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_shops_tags_vi`
--

CREATE TABLE `nv4_shops_tags_vi` (
  `tid` mediumint(8) UNSIGNED NOT NULL,
  `numpro` mediumint(8) NOT NULL DEFAULT 0,
  `alias` varchar(250) NOT NULL DEFAULT '',
  `image` varchar(250) DEFAULT '',
  `description` text DEFAULT NULL,
  `bodytext` text DEFAULT NULL,
  `keywords` varchar(250) DEFAULT ''
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `nv4_shops_tags_vi`
--

INSERT INTO `nv4_shops_tags_vi` (`tid`, `numpro`, `alias`, `image`, `description`, `bodytext`, `keywords`) VALUES
(1, 1, 'thời-trang', '', '', '', 'thời trang'),
(2, 1, 'sang-trọng', '', '', '', 'sang trọng'),
(3, 1, 'phù-hợp', '', '', '', 'phù hợp'),
(4, 1, 'đi-chơi', '', '', '', 'đi chơi'),
(5, 1, 'áo-sơ-mi', '', '', '', 'áo sơ mi'),
(6, 1, 'mũi-nhọn', '', '', '', 'mũi nhọn'),
(7, 1, 'búp-bê', '', '', '', 'búp bê');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_shops_template`
--

CREATE TABLE `nv4_shops_template` (
  `id` mediumint(8) NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  `alias` varchar(250) NOT NULL DEFAULT '',
  `weight` mediumint(8) UNSIGNED NOT NULL DEFAULT 1,
  `vi_title` varchar(250) NOT NULL DEFAULT ''
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_shops_transaction`
--

CREATE TABLE `nv4_shops_transaction` (
  `transaction_id` int(11) NOT NULL,
  `transaction_time` int(11) NOT NULL DEFAULT 0,
  `transaction_status` int(11) NOT NULL,
  `order_id` int(11) NOT NULL DEFAULT 0,
  `userid` int(11) NOT NULL DEFAULT 0,
  `payment` varchar(100) NOT NULL DEFAULT '0',
  `payment_id` varchar(22) NOT NULL DEFAULT '0',
  `payment_time` int(11) NOT NULL DEFAULT 0,
  `payment_amount` double NOT NULL DEFAULT 0,
  `payment_data` text NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `nv4_shops_transaction`
--

INSERT INTO `nv4_shops_transaction` (`transaction_id`, `transaction_time`, `transaction_status`, `order_id`, `userid`, `payment`, `payment_id`, `payment_time`, `payment_amount`, `payment_data`) VALUES
(1, 1796875554, 4, 1, 0, 'momo', 'MOMO-S000001', 1796875554, 27990000, '{\"method\":\"momo\",\"label\":\"Ví điện tử MoMo\",\"order_code\":\"S000001\"}'),
(2, 1796875619, 1, 2, 1, 'cod', 'COD-S000002', 1796875619, 111960000, '{\"method\":\"cod\",\"label\":\"Thanh toán khi nhận hàng (COD)\",\"order_code\":\"S000002\"}'),
(3, 1796875642, 1, 2, 1, 'cod', 'COD-S000002', 1796875642, 111960000, '{\"method\":\"cod\",\"label\":\"Thanh toán khi nhận hàng (COD)\",\"order_code\":\"S000002\"}');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_shops_units`
--

CREATE TABLE `nv4_shops_units` (
  `id` int(11) NOT NULL,
  `vi_title` varchar(250) NOT NULL DEFAULT '',
  `vi_note` text NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `nv4_shops_units`
--

INSERT INTO `nv4_shops_units` (`id`, `vi_title`, `vi_note`) VALUES
(1, 'cái', ''),
(2, 'đôi', '');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_shops_warehouse`
--

CREATE TABLE `nv4_shops_warehouse` (
  `wid` int(11) UNSIGNED NOT NULL,
  `title` varchar(250) NOT NULL,
  `note` text NOT NULL,
  `user_id` mediumint(8) NOT NULL DEFAULT 0,
  `addtime` int(11) UNSIGNED NOT NULL DEFAULT 0
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `nv4_shops_warehouse`
--

INSERT INTO `nv4_shops_warehouse` (`wid`, `title`, `note`, `user_id`, `addtime`) VALUES
(1, 'Nhập kho ngày 23/05/2015', '', 1, 1432364016),
(2, 'Nhập kho ngày 23/05/2015', '', 1, 1432365552),
(3, 'Nhập kho ngày 23/05/2015', '', 1, 1432366753),
(4, 'Nhập kho ngày 23/05/2015', '', 1, 1432367106),
(5, 'Nhập kho ngày 23/05/2015', '', 1, 1432367387),
(6, 'Nhập kho ngày 23/05/2015', '', 1, 1432367857),
(7, 'Nhập kho ngày 23/05/2015', '', 1, 1432369139),
(8, 'Nhập kho ngày 26/05/2015', '', 1, 1432608794),
(9, 'Nhập kho ngày 26/05/2015', '', 1, 1432608805),
(10, 'Nhập kho ngày 26/05/2015', '', 1, 1432608819),
(11, 'Nhập kho ngày 26/05/2015', '', 1, 1432608835);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_shops_warehouse_logs`
--

CREATE TABLE `nv4_shops_warehouse_logs` (
  `logid` int(11) UNSIGNED NOT NULL,
  `wid` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `pro_id` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `quantity` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `price` double NOT NULL DEFAULT 0,
  `money_unit` char(3) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `nv4_shops_warehouse_logs`
--

INSERT INTO `nv4_shops_warehouse_logs` (`logid`, `wid`, `pro_id`, `quantity`, `price`, `money_unit`) VALUES
(1, 1, 1, 20, 150000, 'VND'),
(2, 2, 2, 50, 250000, 'VND'),
(3, 3, 3, 15, 70000, 'VND'),
(4, 4, 4, 20, 120000, 'VND'),
(5, 5, 5, 30, 120000, 'VND'),
(6, 6, 6, 15, 180000, 'VND'),
(7, 7, 7, 50, 50000, 'VND'),
(8, 8, 11, 20, 80000, 'VND'),
(9, 9, 10, 10, 90000, 'VND'),
(10, 10, 9, 10, 95000, 'VND'),
(11, 11, 8, 15, 50000, 'VND');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_shops_warehouse_logs_group`
--

CREATE TABLE `nv4_shops_warehouse_logs_group` (
  `id` int(11) UNSIGNED NOT NULL,
  `logid` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `listgroup` varchar(250) NOT NULL,
  `quantity` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `price` double NOT NULL DEFAULT 0,
  `money_unit` char(3) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `nv4_shops_warehouse_logs_group`
--

INSERT INTO `nv4_shops_warehouse_logs_group` (`id`, `logid`, `listgroup`, `quantity`, `price`, `money_unit`) VALUES
(8, 8, '7,24,35', 20, 80000, 'VND'),
(9, 9, '7,16,33,51', 10, 90000, 'VND'),
(10, 10, '7,24,35,53', 10, 95000, 'VND');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_shops_weight_vi`
--

CREATE TABLE `nv4_shops_weight_vi` (
  `id` tinyint(2) UNSIGNED NOT NULL,
  `code` char(20) NOT NULL,
  `title` varchar(50) NOT NULL,
  `exchange` double NOT NULL DEFAULT 0,
  `round` varchar(10) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `nv4_shops_weight_vi`
--

INSERT INTO `nv4_shops_weight_vi` (`id`, `code`, `title`, `exchange`, `round`) VALUES
(1, 'g', 'Gram', 1, '0.1'),
(2, 'kg', 'Kilogam', 1000, '0.1');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_shops_wishlist`
--

CREATE TABLE `nv4_shops_wishlist` (
  `wid` smallint(6) NOT NULL,
  `user_id` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `listid` text DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_tuvan_specs`
--

CREATE TABLE `nv4_tuvan_specs` (
  `product_id` int(11) UNSIGNED NOT NULL,
  `brand` varchar(50) NOT NULL DEFAULT '',
  `cpu_name` varchar(100) NOT NULL DEFAULT '',
  `cpu_score` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `ram_gb` smallint(5) UNSIGNED NOT NULL DEFAULT 0,
  `ssd_gb` smallint(5) UNSIGNED NOT NULL DEFAULT 0,
  `gpu_name` varchar(100) NOT NULL DEFAULT '',
  `gpu_score` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `has_dgpu` tinyint(1) UNSIGNED NOT NULL DEFAULT 0,
  `screen_inch` decimal(3,1) NOT NULL DEFAULT 0.0,
  `screen_note` varchar(100) NOT NULL DEFAULT '',
  `weight_kg` decimal(4,3) NOT NULL DEFAULT 0.000,
  `battery_hours` decimal(4,1) NOT NULL DEFAULT 0.0,
  `tags` varchar(255) NOT NULL DEFAULT ''
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `nv4_tuvan_specs`
--

INSERT INTO `nv4_tuvan_specs` (`product_id`, `brand`, `cpu_name`, `cpu_score`, `ram_gb`, `ssd_gb`, `gpu_name`, `gpu_score`, `has_dgpu`, `screen_inch`, `screen_note`, `weight_kg`, `battery_hours`, `tags`) VALUES
(1, 'ASUS', 'Intel Core i7-13650HX', 8, 16, 512, 'NVIDIA RTX 4060', 7, 1, 16.0, 'WUXGA 165Hz', 2.500, 5.0, 'gaming,do_hoa'),
(2, 'Acer', 'Intel Core i5-12500H', 7, 16, 512, 'NVIDIA RTX 3050', 5, 1, 15.6, 'FHD 144Hz', 2.500, 5.0, 'gaming'),
(3, 'Apple', 'Apple M3', 8, 8, 256, 'Apple M3 GPU 8 nhân', 4, 0, 13.6, 'Liquid Retina', 1.240, 18.0, 'mong_nhe,van_phong,hoc_tap,lap_trinh'),
(4, 'Dell', 'Intel Core i7-1360P', 7, 16, 512, 'Intel Iris Xe', 2, 0, 13.4, 'OLED 3.5K cảm ứng', 1.260, 11.0, 'doanh_nhan,mong_nhe,van_phong'),
(5, 'Lenovo', 'AMD Ryzen 7 7745HX', 9, 16, 1024, 'NVIDIA RTX 4060', 7, 1, 16.0, 'WQXGA 240Hz', 2.500, 6.0, 'gaming,do_hoa'),
(6, 'HP', 'Intel Core i5-1335U', 5, 16, 512, 'Intel Iris Xe', 2, 0, 15.6, 'FHD', 1.750, 8.0, 'hoc_tap,van_phong'),
(7, 'MSI', 'Intel Core i7-13620H', 7, 16, 512, 'NVIDIA RTX 4050', 6, 1, 15.6, 'FHD 144Hz', 2.250, 5.0, 'gaming'),
(8, 'ASUS', 'Intel Core i5-13500H', 7, 16, 512, 'Intel Iris Xe', 2, 0, 15.6, 'OLED FHD', 1.700, 8.0, 'hoc_tap,van_phong,lap_trinh,do_hoa'),
(9, 'Apple', 'Apple M3 Pro', 9, 18, 512, 'Apple M3 Pro GPU 14 nhân', 5, 0, 14.2, 'Liquid Retina XDR', 1.610, 17.0, 'do_hoa,lap_trinh'),
(10, 'Acer', 'AMD Ryzen 3 7320U', 3, 8, 256, 'AMD Radeon Graphics', 1, 0, 15.6, 'FHD', 1.700, 7.0, 'hoc_tap,van_phong'),
(11, 'Lenovo', 'Intel Core i3-1315U', 4, 8, 256, 'Intel UHD Graphics', 1, 0, 15.6, 'FHD', 1.620, 8.0, 'hoc_tap,van_phong'),
(12, 'HP', 'Intel Core i5-1235U', 4, 8, 512, 'Intel Iris Xe', 2, 0, 15.6, 'FHD', 1.690, 7.0, 'hoc_tap,van_phong'),
(13, 'ASUS', 'AMD Ryzen 5 7520U', 4, 16, 512, 'AMD Radeon Graphics', 1, 0, 15.6, 'FHD', 1.630, 8.0, 'hoc_tap,van_phong'),
(14, 'Dell', 'Intel Core i5-1235U', 4, 16, 512, 'Intel Iris Xe', 2, 0, 15.6, 'FHD 120Hz', 1.650, 8.0, 'hoc_tap,van_phong'),
(15, 'Lenovo', 'AMD Ryzen 7 7730U', 6, 16, 512, 'AMD Radeon Graphics', 2, 0, 14.0, 'WUXGA IPS', 1.460, 11.0, 'hoc_tap,van_phong,lap_trinh,mong_nhe'),
(16, 'HP', 'Intel Core i5-1335U', 5, 16, 512, 'Intel Iris Xe', 2, 0, 14.0, 'FHD cảm ứng xoay 360 độ', 1.500, 9.0, '2in1,hoc_tap,van_phong,mong_nhe'),
(17, 'Acer', 'Intel Core i5-13500H', 7, 16, 512, 'Intel Iris Xe', 2, 0, 14.0, 'OLED 2.8K 90Hz', 1.320, 10.0, 'mong_nhe,hoc_tap,van_phong,do_hoa'),
(18, 'ASUS', 'Intel Core Ultra 5 125H', 7, 16, 512, 'Intel Arc Graphics', 3, 0, 14.0, 'OLED 2.8K 120Hz', 1.200, 12.0, 'mong_nhe,doanh_nhan,van_phong,lap_trinh'),
(19, 'Lenovo', 'Intel Core i5-1335U', 5, 16, 512, 'Intel Iris Xe', 2, 0, 14.0, 'FHD IPS', 1.410, 10.0, 'doanh_nhan,van_phong,lap_trinh'),
(20, 'Lenovo', 'Intel Core i5-12450HX', 6, 16, 512, 'NVIDIA RTX 3050 6GB', 5, 1, 15.6, 'FHD 144Hz', 2.400, 5.0, 'gaming'),
(21, 'MSI', 'Intel Core i5-12450H', 6, 16, 512, 'NVIDIA RTX 4050', 6, 1, 15.6, 'FHD 144Hz', 1.860, 5.0, 'gaming'),
(22, 'ASUS', 'AMD Ryzen 5 7535HS', 6, 16, 512, 'NVIDIA RTX 4050', 6, 1, 15.6, 'FHD 144Hz', 2.200, 6.0, 'gaming,do_hoa'),
(23, 'Apple', 'Apple M2', 7, 8, 256, 'Apple M2 GPU 8 nhân', 3, 0, 13.6, 'Liquid Retina', 1.240, 18.0, 'mong_nhe,van_phong,hoc_tap'),
(24, 'Dell', 'Intel Core Ultra 7 155H', 8, 16, 1024, 'Intel Arc Graphics', 3, 0, 14.0, '2.2K IPS', 1.600, 11.0, 'lap_trinh,do_hoa,van_phong'),
(25, 'LG', 'Intel Core i7-1360P', 7, 16, 512, 'Intel Iris Xe', 2, 0, 14.0, 'WUXGA IPS', 0.999, 15.0, 'mong_nhe,doanh_nhan,van_phong'),
(26, 'ASUS', 'Intel Core i7-13700H', 8, 16, 1024, 'NVIDIA RTX 4050', 6, 1, 15.6, 'OLED 2.8K', 1.800, 7.0, 'do_hoa,lap_trinh,gaming'),
(27, 'Apple', 'Apple M3', 8, 16, 512, 'Apple M3 GPU 10 nhân', 4, 0, 15.3, 'Liquid Retina', 1.510, 18.0, 'mong_nhe,van_phong,lap_trinh,do_hoa'),
(28, 'HP', 'Intel Core i7-13700HX', 9, 16, 1024, 'NVIDIA RTX 4070', 8, 1, 16.1, 'QHD 165Hz', 2.350, 5.0, 'gaming,do_hoa'),
(29, 'Dell', 'Intel Core i7-13650HX', 8, 16, 512, 'NVIDIA RTX 4050', 6, 1, 15.6, 'FHD 120Hz', 2.650, 5.0, 'gaming');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_upload_dir`
--

CREATE TABLE `nv4_upload_dir` (
  `did` mediumint(8) NOT NULL,
  `dirname` varchar(250) DEFAULT NULL,
  `time` int(11) NOT NULL DEFAULT 0,
  `total_size` double UNSIGNED NOT NULL DEFAULT 0 COMMENT 'Dung lượng thư mục',
  `thumb_type` tinyint(4) NOT NULL DEFAULT 0,
  `thumb_width` smallint(6) NOT NULL DEFAULT 0,
  `thumb_height` smallint(6) NOT NULL DEFAULT 0,
  `thumb_quality` tinyint(4) NOT NULL DEFAULT 0
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `nv4_upload_dir`
--

INSERT INTO `nv4_upload_dir` (`did`, `dirname`, `time`, `total_size`, `thumb_type`, `thumb_width`, `thumb_height`, `thumb_quality`) VALUES
(0, '', 0, 0, 3, 100, 150, 90),
(1, 'uploads', 1795017406, 1426237, 0, 0, 0, 0),
(2, 'uploads/about', 1795017406, 242102, 0, 0, 0, 0),
(3, 'uploads/banners', 1795017406, 179287, 0, 0, 0, 0),
(4, 'uploads/banners/files', 1795017406, 0, 0, 0, 0, 0),
(5, 'uploads/comment', 1795017406, 0, 0, 0, 0, 0),
(6, 'uploads/contact', 1795017406, 0, 0, 0, 0, 0),
(7, 'uploads/freecontent', 1795017406, 138096, 0, 0, 0, 0),
(8, 'uploads/menu', 1795017406, 0, 0, 0, 0, 0),
(9, 'uploads/news', 1795017406, 866752, 0, 0, 0, 0),
(10, 'uploads/news/authors', 1795017406, 0, 0, 0, 0, 0),
(11, 'uploads/news/source', 1795017406, 0, 0, 0, 0, 0),
(12, 'uploads/news/temp_pic', 1795017406, 0, 0, 0, 0, 0),
(13, 'uploads/news/topics', 1795017406, 0, 0, 0, 0, 0),
(14, 'uploads/page', 1795017406, 0, 0, 0, 0, 0),
(15, 'uploads/siteterms', 1795017406, 0, 0, 0, 0, 0),
(16, 'uploads/users', 1795017406, 0, 0, 0, 0, 0),
(17, 'uploads/users/groups', 1795017406, 0, 0, 0, 0, 0),
(18, 'uploads/shops/temp_pic', 0, 0, 0, 0, 0, 0),
(19, 'uploads/shops/2026_11', 0, 0, 0, 0, 0, 0),
(20, 'uploads/shops/files', 0, 0, 0, 0, 0, 0),
(21, 'uploads/tuvan', 0, 0, 0, 0, 0, 0);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_upload_file`
--

CREATE TABLE `nv4_upload_file` (
  `name` varchar(245) NOT NULL,
  `ext` varchar(10) NOT NULL DEFAULT '',
  `type` varchar(5) NOT NULL DEFAULT '',
  `filesize` double NOT NULL DEFAULT 0,
  `src` varchar(255) NOT NULL DEFAULT '',
  `srcwidth` int(11) NOT NULL DEFAULT 0,
  `srcheight` int(11) NOT NULL DEFAULT 0,
  `sizes` varchar(50) NOT NULL DEFAULT '',
  `userid` mediumint(8) UNSIGNED NOT NULL DEFAULT 0,
  `mtime` int(11) NOT NULL DEFAULT 0,
  `did` int(11) NOT NULL DEFAULT 0,
  `title` varchar(245) NOT NULL DEFAULT '',
  `alt` varchar(255) NOT NULL DEFAULT ''
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `nv4_upload_file`
--

INSERT INTO `nv4_upload_file` (`name`, `ext`, `type`, `filesize`, `src`, `srcwidth`, `srcheight`, `sizes`, `userid`, `mtime`, `did`, `title`, `alt`) VALUES
('logo-nukev...png', 'png', 'image', 13223, 'assets/about/logo-nukeviet3-flag-180x75.png', 80, 34, '180|75', 1, 1786692590, 2, 'logo-nukeviet3-flag-180x75.png', 'logo nukeviet3 flag 180x75'),
('nukevietcm...png', 'png', 'image', 11974, 'assets/about/nukevietcms-180x84.png', 80, 38, '180|84', 1, 1786692590, 2, 'nukevietcms-180x84.png', 'nukevietcms 180x84'),
('nukevietcms.png', 'png', 'image', 85684, 'assets/about/nukevietcms.png', 80, 38, '1500|700', 1, 1786692590, 2, 'nukevietcms.png', 'nukevietcms'),
('nukevietcm...png', 'png', 'image', 13125, 'assets/about/nukevietcms_laco_180x57.png', 80, 26, '180|57', 1, 1786692590, 2, 'nukevietcms_laco_180x57.png', 'nukevietcms laco 180x57'),
('nukevietcm...png', 'png', 'image', 13319, 'assets/about/nukevietcms_mu_noel_180x84.png', 80, 38, '180|84', 1, 1786692590, 2, 'nukevietcms_mu_noel_180x84.png', 'nukevietcms mu noel 180x84'),
('nukevietvn.png', 'png', 'image', 81035, 'assets/about/nukevietvn.png', 80, 38, '1500|700', 1, 1786692590, 2, 'nukevietvn.png', 'nukevietvn'),
('nukevietvn...png', 'png', 'image', 11586, 'assets/about/nukevietvn_180x84.png', 80, 38, '180|84', 1, 1786692590, 2, 'nukevietvn_180x84.png', 'nukevietvn 180x84'),
('w.png', 'png', 'image', 12156, 'assets/about/w.png', 80, 40, '288|143', 1, 1786692590, 2, 'w.png', 'w'),
('vinades.jpg', 'jpg', 'image', 104940, 'assets/banners/vinades.jpg', 43, 80, '212|400', 1, 1786692590, 3, 'vinades.jpg', 'vinades'),
('webnhanh.jpg', 'jpg', 'image', 74347, 'assets/banners/webnhanh.jpg', 80, 10, '572|72', 1, 1786692590, 3, 'webnhanh.jpg', 'webnhanh'),
('cms.jpg', 'jpg', 'image', 29026, 'assets/freecontent/cms.jpg', 80, 44, '130|71', 1, 1786692590, 7, 'cms.jpg', 'cms'),
('edugate.jpg', 'jpg', 'image', 28008, 'assets/freecontent/edugate.jpg', 80, 44, '130|71', 1, 1786692590, 7, 'edugate.jpg', 'edugate'),
('portal.jpg', 'jpg', 'image', 25973, 'assets/freecontent/portal.jpg', 80, 44, '130|71', 1, 1786692590, 7, 'portal.jpg', 'portal'),
('shop.jpg', 'jpg', 'image', 26352, 'assets/freecontent/shop.jpg', 80, 44, '130|71', 1, 1786692590, 7, 'shop.jpg', 'shop'),
('toa-soan-d...jpg', 'jpg', 'image', 28737, 'assets/freecontent/toa-soan-dien-tu.jpg', 80, 44, '130|71', 1, 1786692590, 7, 'toa-soan-dien-tu.jpg', 'toa soan dien tu'),
('chuc-mung-...jpg', 'jpg', 'image', 130708, 'assets/news/chuc-mung-nukeviet-thong-tu-20-bo-tttt.jpg', 80, 62, '461|360', 1, 1786692590, 9, 'chuc-mung-nukeviet-thong-tu-20-bo-tttt.jpg', 'chuc mung nukeviet thong tu 20 bo tttt'),
('hoc-viec-t...jpg', 'jpg', 'image', 167193, 'assets/news/hoc-viec-tai-cong-ty-vinades.jpg', 80, 63, '460|360', 1, 1786692590, 9, 'hoc-viec-tai-cong-ty-vinades.jpg', 'hoc viec tai cong ty vinades'),
('hoptac 6.jpg', 'jpg', 'image', 12871, 'uploads/news/hoptac 6.jpg', 80, 66, '382|314', 1, 1786692590, 9, 'hoptac 6.jpg', 'hoptac 6'),
('hoptac.jpg', 'jpg', 'image', 12871, 'assets/news/hoptac.jpg', 80, 66, '382|314', 1, 1786692590, 9, 'hoptac.jpg', 'hoptac'),
('nangly.jpg', 'jpg', 'image', 34802, 'assets/news/nangly.jpg', 80, 53, '500|332', 1, 1786692590, 9, 'nangly.jpg', 'nangly'),
('nukeviet-cms.jpg', 'jpg', 'image', 83489, 'assets/news/nukeviet-cms.jpg', 80, 55, '500|345', 1, 1786692590, 9, 'nukeviet-cms.jpg', 'nukeviet cms'),
('nukeviet-n...jpg', 'jpg', 'image', 18611, 'assets/news/nukeviet-nhantaidatviet2011.jpg', 80, 54, '400|268', 1, 1786692590, 9, 'nukeviet-nhantaidatviet2011.jpg', 'nukeviet nhantaidatviet2011'),
('tap-huan-p...jpg', 'jpg', 'image', 132379, 'assets/news/tap-huan-pgd-ha-dong-2015.jpg', 80, 52, '460|295', 1, 1786692590, 9, 'tap-huan-pgd-ha-dong-2015.jpg', 'tap huan pgd ha dong 2015'),
('thuc-tap-sinh.jpg', 'jpg', 'image', 71135, 'assets/news/thuc-tap-sinh.jpg', 80, 63, '460|360', 1, 1786692590, 9, 'thuc-tap-sinh.jpg', 'thuc tap sinh'),
('tuyen-dung...png', 'png', 'image', 118910, 'assets/news/tuyen-dung-nvkd.png', 80, 56, '400|279', 1, 1786692590, 9, 'tuyen-dung-nvkd.png', 'tuyen dung nvkd'),
('tuyendung-...jpg', 'jpg', 'image', 83783, 'assets/news/tuyendung-kythuat.jpg', 80, 80, '300|300', 1, 1786692590, 9, 'tuyendung-kythuat.jpg', 'tuyendung kythuat');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_users`
--

CREATE TABLE `nv4_users` (
  `userid` mediumint(8) UNSIGNED NOT NULL,
  `group_id` smallint(5) UNSIGNED NOT NULL DEFAULT 0,
  `username` varchar(100) NOT NULL DEFAULT '',
  `md5username` char(32) NOT NULL DEFAULT '',
  `password` varchar(150) NOT NULL DEFAULT '',
  `email` varchar(100) NOT NULL DEFAULT '',
  `first_name` varchar(100) NOT NULL DEFAULT '',
  `last_name` varchar(100) NOT NULL DEFAULT '',
  `gender` char(1) DEFAULT '',
  `photo` varchar(255) DEFAULT '',
  `birthday` int(11) NOT NULL,
  `sig` text DEFAULT NULL,
  `regdate` int(11) NOT NULL DEFAULT 0,
  `question` varchar(255) NOT NULL,
  `answer` varchar(255) NOT NULL DEFAULT '',
  `passlostkey` varchar(50) DEFAULT '',
  `view_mail` tinyint(1) UNSIGNED NOT NULL DEFAULT 0,
  `remember` tinyint(1) UNSIGNED NOT NULL DEFAULT 0,
  `in_groups` varchar(255) DEFAULT '',
  `active` tinyint(1) UNSIGNED NOT NULL DEFAULT 0,
  `active2step` tinyint(1) UNSIGNED NOT NULL DEFAULT 0,
  `secretkey` varchar(20) DEFAULT '',
  `checknum` varchar(40) DEFAULT '',
  `last_login` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `last_ip` varchar(45) DEFAULT '',
  `last_agent` varchar(255) DEFAULT '',
  `last_openid` varchar(255) DEFAULT '',
  `last_update` int(11) UNSIGNED NOT NULL DEFAULT 0 COMMENT 'Thời điểm cập nhật thông tin lần cuối',
  `idsite` int(11) NOT NULL DEFAULT 0,
  `safemode` tinyint(1) UNSIGNED NOT NULL DEFAULT 0,
  `safekey` varchar(40) DEFAULT '',
  `email_verification_time` int(11) NOT NULL DEFAULT -1 COMMENT '-3: Tài khoản sys, -2: Admin kích hoạt, -1 không cần kích hoạt, 0: Chưa xác minh, > 0 thời gian xác minh',
  `active_obj` varchar(50) NOT NULL DEFAULT 'SYSTEM' COMMENT 'SYSTEM, EMAIL, OAUTH:xxxx, quản trị kích hoạt thì lưu userid'
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `nv4_users`
--

INSERT INTO `nv4_users` (`userid`, `group_id`, `username`, `md5username`, `password`, `email`, `first_name`, `last_name`, `gender`, `photo`, `birthday`, `sig`, `regdate`, `question`, `answer`, `passlostkey`, `view_mail`, `remember`, `in_groups`, `active`, `active2step`, `secretkey`, `checknum`, `last_login`, `last_ip`, `last_agent`, `last_openid`, `last_update`, `idsite`, `safemode`, `safekey`, `email_verification_time`, `active_obj`) VALUES
(1, 1, 'admin', '21232f297a57a5a743894a0e4a801fc3', '{CRYPT}$2y$10$DIXZeCpMisZVlomFyuAiwOC4Y04Rk8h4wP/1ZkFQg/VR4eRxAKPPe', 'anhemqk2018@gmail.com', 'admin', '', '', '', 0, '', 1795017406, 'Ai là GOAT ?', 'Ronaldo', '', 0, 1, '1,4', 1, 0, '', '00eb07f9b19a457fb9a07e7d669b9b67', 1797691243, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', '', 0, 0, 0, '', -3, 'SYSTEM'),
(2, 4, 'Hocvo', '3c16e3c715290e07e644119e76f7ca1a', '{CRYPT}$2y$10$FntmWjRAIzTwcBcKV1iHF.TeESE77q7N0qj4FctsltXN9n.Yp6s2G', 'votahoc@gmail.com', 'Học', 'Võ Tá', 'M', '', 1119891600, '', 1796032338, 'Nhà có mấy con chó?', '2 con', '', 0, 0, '', 1, 0, '', '', 0, '', '', '', 0, 0, 0, '', -2, '1');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_users_backupcodes`
--

CREATE TABLE `nv4_users_backupcodes` (
  `userid` mediumint(8) UNSIGNED NOT NULL,
  `code` varchar(20) NOT NULL,
  `is_used` tinyint(1) UNSIGNED NOT NULL DEFAULT 0,
  `time_used` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `time_creat` int(11) UNSIGNED NOT NULL DEFAULT 0
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_users_config`
--

CREATE TABLE `nv4_users_config` (
  `config` varchar(100) NOT NULL,
  `content` text DEFAULT NULL,
  `edit_time` int(11) UNSIGNED NOT NULL DEFAULT 0
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `nv4_users_config`
--

INSERT INTO `nv4_users_config` (`config`, `content`, `edit_time`) VALUES
('access_admin', 'a:8:{s:15:\"access_viewlist\";a:3:{i:1;b:1;i:2;b:1;i:3;b:1;}s:12:\"access_addus\";a:3:{i:1;b:1;i:2;b:1;i:3;b:1;}s:14:\"access_waiting\";a:3:{i:1;b:1;i:2;b:1;i:3;b:1;}s:17:\"access_editcensor\";a:3:{i:1;b:1;i:2;b:1;i:3;b:1;}s:13:\"access_editus\";a:3:{i:1;b:1;i:2;b:1;i:3;b:1;}s:12:\"access_delus\";a:3:{i:1;b:1;i:2;b:1;i:3;b:1;}s:13:\"access_passus\";a:3:{i:1;b:1;i:2;b:1;i:3;b:1;}s:13:\"access_groups\";a:3:{i:1;b:1;i:2;b:1;i:3;b:1;}}', 1352873462),
('password_simple', '000000|1234|2000|12345|111111|123123|123456|11223344|654321|696969|1234567|12345678|87654321|123456789|23456789|1234567890|66666666|68686868|66668888|88888888|99999999|999999999|1234569|12345679|aaaaaa|abc123|abc123@|abc@123|admin123|admin123@|admin@123|nuke123|nuke123@|nuke@123|adobe1|adobe123|azerty|baseball|dragon|football|harley|iloveyou|jennifer|jordan|letmein|macromedia|master|michael|monkey|mustang|password|photoshop|pussy|qwerty|shadow|superman|hoilamgi|khongbiet|khongco|khongcopass', 1795017340),
('deny_email', 'yoursite.com|mysite.com|localhost|xxx', 1795017340),
('deny_name', 'anonimo|anonymous|god|linux|nobody|operator|root', 1795017340),
('avatar_width', '80', 1795017340),
('avatar_height', '80', 1795017340),
('active_group_newusers', '0', 1795017340),
('active_editinfo_censor', '0', 1795017340),
('active_user_logs', '1', 1795017340),
('min_old_user', '16', 1795017340),
('register_active_time', '86400', 1795017340),
('auto_assign_oauthuser', '0', 1795017340),
('admin_email', '0', 1795017340),
('siteterms_vi', '<p> Để trở thành thành viên, bạn phải cam kết đồng ý với các điều khoản dưới đây. Chúng tôi có thể thay đổi lại những điều khoản này vào bất cứ lúc nào và chúng tôi sẽ cố gắng thông báo đến bạn kịp thời.<br /> <br /> Bạn cam kết không gửi bất cứ bài viết có nội dung lừa đảo, thô tục, thiếu văn hoá; vu khống, khiêu khích, đe doạ người khác; liên quan đến các vấn đề tình dục hay bất cứ nội dung nào vi phạm luật pháp của quốc gia mà bạn đang sống, luật pháp của quốc gia nơi đặt máy chủ của website này hay luật pháp quốc tế. Nếu vẫn cố tình vi phạm, ngay lập tức bạn sẽ bị cấm tham gia vào website. Địa chỉ IP của tất cả các bài viết đều được ghi nhận lại để bảo vệ các điều khoản cam kết này trong trường hợp bạn không tuân thủ.<br /> <br /> Bạn đồng ý rằng website có quyền gỡ bỏ, sửa, di chuyển hoặc khoá bất kỳ bài viết nào trong website vào bất cứ lúc nào tuỳ theo nhu cầu công việc.<br /> <br /> Đăng ký làm thành viên của chúng tôi, bạn cũng phải đồng ý rằng, bất kỳ thông tin cá nhân nào mà bạn cung cấp đều được lưu trữ trong cơ sở dữ liệu của hệ thống. Mặc dù những thông tin này sẽ không được cung cấp cho bất kỳ người thứ ba nào khác mà không được sự đồng ý của bạn, chúng tôi không chịu trách nhiệm về việc những thông tin cá nhân này của bạn bị lộ ra bên ngoài từ những kẻ phá hoại có ý đồ xấu tấn công vào cơ sở dữ liệu của hệ thống.</p>', 1274757129);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_users_edit`
--

CREATE TABLE `nv4_users_edit` (
  `userid` mediumint(8) UNSIGNED NOT NULL,
  `lastedit` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `info_basic` text NOT NULL,
  `info_custom` text NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_users_field`
--

CREATE TABLE `nv4_users_field` (
  `fid` mediumint(8) NOT NULL,
  `field` varchar(25) NOT NULL,
  `weight` int(10) UNSIGNED NOT NULL DEFAULT 1,
  `field_type` enum('number','date','textbox','textarea','editor','select','radio','checkbox','multiselect') NOT NULL DEFAULT 'textbox',
  `field_choices` text NOT NULL,
  `sql_choices` text NOT NULL,
  `match_type` enum('none','alphanumeric','unicodename','email','url','regex','callback') NOT NULL DEFAULT 'none',
  `match_regex` varchar(250) NOT NULL DEFAULT '',
  `func_callback` varchar(75) NOT NULL DEFAULT '',
  `min_length` int(11) NOT NULL DEFAULT 0,
  `max_length` bigint(20) UNSIGNED NOT NULL DEFAULT 0,
  `required` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `show_register` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `user_editable` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `show_profile` tinyint(4) NOT NULL DEFAULT 1,
  `class` varchar(50) NOT NULL,
  `language` text NOT NULL,
  `default_value` varchar(255) NOT NULL DEFAULT '',
  `is_system` tinyint(1) UNSIGNED NOT NULL DEFAULT 0
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `nv4_users_field`
--

INSERT INTO `nv4_users_field` (`fid`, `field`, `weight`, `field_type`, `field_choices`, `sql_choices`, `match_type`, `match_regex`, `func_callback`, `min_length`, `max_length`, `required`, `show_register`, `user_editable`, `show_profile`, `class`, `language`, `default_value`, `is_system`) VALUES
(1, 'first_name', 1, 'textbox', '', '', 'none', '', '', 0, 100, 1, 1, 1, 1, 'input', 'a:1:{s:2:\"vi\";a:2:{i:0;s:4:\"Tên\";i:1;s:0:\"\";}}', '', 1),
(2, 'last_name', 2, 'textbox', '', '', 'none', '', '', 0, 100, 0, 1, 1, 1, 'input', 'a:1:{s:2:\"vi\";a:2:{i:0;s:20:\"Họ và tên đệm\";i:1;s:0:\"\";}}', '', 1),
(3, 'gender', 3, 'select', 'a:3:{s:1:\"N\";s:0:\"\";s:1:\"M\";s:0:\"\";s:1:\"F\";s:0:\"\";}', '', 'none', '', '', 0, 1, 0, 1, 1, 1, 'input', 'a:1:{s:2:\"vi\";a:2:{i:0;s:12:\"Giới tính\";i:1;s:0:\"\";}}', '2', 1),
(4, 'birthday', 4, 'date', 'a:1:{s:12:\"current_date\";i:0;}', '', 'none', '', '', 0, 0, 1, 1, 1, 1, 'input', 'a:1:{s:2:\"vi\";a:2:{i:0;s:22:\"Ngày tháng năm sinh\";i:1;s:0:\"\";}}', '0', 1),
(5, 'sig', 5, 'textarea', '', '', 'none', '', '', 0, 1000, 0, 1, 1, 1, 'input', 'a:1:{s:2:\"vi\";a:2:{i:0;s:9:\"Chữ ký\";i:1;s:0:\"\";}}', '', 1),
(6, 'question', 6, 'textbox', '', '', 'none', '', '', 3, 255, 1, 1, 1, 1, 'input', 'a:1:{s:2:\"vi\";a:2:{i:0;s:22:\"Câu hỏi bảo mật\";i:1;s:0:\"\";}}', '', 1),
(7, 'answer', 7, 'textbox', '', '', 'none', '', '', 3, 255, 1, 1, 1, 1, 'input', 'a:1:{s:2:\"vi\";a:2:{i:0;s:22:\"Trả lời câu hỏi\";i:1;s:0:\"\";}}', '', 1);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_users_groups`
--

CREATE TABLE `nv4_users_groups` (
  `group_id` smallint(5) UNSIGNED NOT NULL,
  `alias` varchar(240) NOT NULL,
  `email` varchar(100) DEFAULT '',
  `group_type` tinyint(4) UNSIGNED NOT NULL DEFAULT 0 COMMENT '0:Sys, 1:approval, 2:public',
  `group_color` varchar(10) NOT NULL,
  `group_avatar` varchar(255) NOT NULL,
  `require_2step_admin` tinyint(1) UNSIGNED NOT NULL DEFAULT 0,
  `require_2step_site` tinyint(1) UNSIGNED NOT NULL DEFAULT 0,
  `is_default` tinyint(1) UNSIGNED NOT NULL DEFAULT 0,
  `add_time` int(11) NOT NULL,
  `exp_time` int(11) NOT NULL,
  `weight` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `act` tinyint(1) UNSIGNED NOT NULL,
  `idsite` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `numbers` mediumint(9) UNSIGNED NOT NULL DEFAULT 0,
  `siteus` tinyint(4) UNSIGNED NOT NULL DEFAULT 0,
  `config` varchar(250) DEFAULT ''
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `nv4_users_groups`
--

INSERT INTO `nv4_users_groups` (`group_id`, `alias`, `email`, `group_type`, `group_color`, `group_avatar`, `require_2step_admin`, `require_2step_site`, `is_default`, `add_time`, `exp_time`, `weight`, `act`, `idsite`, `numbers`, `siteus`, `config`) VALUES
(1, 'Super-Admin', '', 0, '', '', 0, 0, 0, 1795017340, 0, 1, 1, 0, 1, 0, 'a:7:{s:17:\"access_groups_add\";i:1;s:17:\"access_groups_del\";i:1;s:12:\"access_addus\";i:0;s:14:\"access_waiting\";i:0;s:13:\"access_editus\";i:0;s:12:\"access_delus\";i:0;s:13:\"access_passus\";i:0;}'),
(2, 'General-Admin', '', 0, '', '', 0, 0, 0, 1795017340, 0, 2, 1, 0, 0, 0, 'a:7:{s:17:\"access_groups_add\";i:1;s:17:\"access_groups_del\";i:1;s:12:\"access_addus\";i:0;s:14:\"access_waiting\";i:0;s:13:\"access_editus\";i:0;s:12:\"access_delus\";i:0;s:13:\"access_passus\";i:0;}'),
(3, 'Module-Admin', '', 0, '', '', 0, 0, 0, 1795017340, 0, 3, 1, 0, 0, 0, 'a:7:{s:17:\"access_groups_add\";i:1;s:17:\"access_groups_del\";i:1;s:12:\"access_addus\";i:0;s:14:\"access_waiting\";i:0;s:13:\"access_editus\";i:0;s:12:\"access_delus\";i:0;s:13:\"access_passus\";i:0;}'),
(4, 'Users', '', 0, '', '', 0, 0, 0, 1795017340, 0, 4, 1, 0, 2, 0, 'a:7:{s:17:\"access_groups_add\";i:1;s:17:\"access_groups_del\";i:1;s:12:\"access_addus\";i:0;s:14:\"access_waiting\";i:0;s:13:\"access_editus\";i:0;s:12:\"access_delus\";i:0;s:13:\"access_passus\";i:0;}'),
(7, 'New-Users', '', 0, '', '', 0, 0, 0, 1795017340, 0, 5, 1, 0, 0, 0, 'a:7:{s:17:\"access_groups_add\";i:1;s:17:\"access_groups_del\";i:1;s:12:\"access_addus\";i:0;s:14:\"access_waiting\";i:0;s:13:\"access_editus\";i:0;s:12:\"access_delus\";i:0;s:13:\"access_passus\";i:0;}'),
(5, 'Guest', '', 0, '', '', 0, 0, 0, 1795017340, 0, 6, 1, 0, 0, 0, 'a:7:{s:17:\"access_groups_add\";i:1;s:17:\"access_groups_del\";i:1;s:12:\"access_addus\";i:0;s:14:\"access_waiting\";i:0;s:13:\"access_editus\";i:0;s:12:\"access_delus\";i:0;s:13:\"access_passus\";i:0;}'),
(6, 'All', '', 0, '', '', 0, 0, 0, 1795017340, 0, 7, 1, 0, 0, 0, 'a:7:{s:17:\"access_groups_add\";i:1;s:17:\"access_groups_del\";i:1;s:12:\"access_addus\";i:0;s:14:\"access_waiting\";i:0;s:13:\"access_editus\";i:0;s:12:\"access_delus\";i:0;s:13:\"access_passus\";i:0;}'),
(10, 'NukeViet-Fans', '', 2, '', '', 0, 0, 1, 1795017340, 0, 8, 1, 0, 0, 0, 'a:7:{s:17:\"access_groups_add\";i:1;s:17:\"access_groups_del\";i:1;s:12:\"access_addus\";i:0;s:14:\"access_waiting\";i:0;s:13:\"access_editus\";i:0;s:12:\"access_delus\";i:0;s:13:\"access_passus\";i:0;}'),
(11, 'NukeViet-Admins', '', 2, '', '', 0, 0, 0, 1795017340, 0, 9, 1, 0, 0, 0, 'a:7:{s:17:\"access_groups_add\";i:1;s:17:\"access_groups_del\";i:1;s:12:\"access_addus\";i:0;s:14:\"access_waiting\";i:0;s:13:\"access_editus\";i:0;s:12:\"access_delus\";i:0;s:13:\"access_passus\";i:0;}'),
(12, 'NukeViet-Programmers', '', 1, '', '', 0, 0, 0, 1795017340, 0, 10, 1, 0, 0, 0, 'a:7:{s:17:\"access_groups_add\";i:1;s:17:\"access_groups_del\";i:1;s:12:\"access_addus\";i:0;s:14:\"access_waiting\";i:0;s:13:\"access_editus\";i:0;s:12:\"access_delus\";i:0;s:13:\"access_passus\";i:0;}');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_users_groups_detail`
--

CREATE TABLE `nv4_users_groups_detail` (
  `group_id` smallint(5) UNSIGNED NOT NULL DEFAULT 0,
  `lang` char(2) NOT NULL DEFAULT '',
  `title` varchar(240) NOT NULL,
  `description` varchar(240) NOT NULL DEFAULT '',
  `content` text DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `nv4_users_groups_detail`
--

INSERT INTO `nv4_users_groups_detail` (`group_id`, `lang`, `title`, `description`, `content`) VALUES
(1, 'vi', 'Super Admin', '', ''),
(2, 'vi', 'General Admin', '', ''),
(3, 'vi', 'Module Admin', '', ''),
(4, 'vi', 'Users', '', ''),
(7, 'vi', 'New Users', '', ''),
(5, 'vi', 'Guest', '', ''),
(6, 'vi', 'All', '', ''),
(10, 'vi', 'Người hâm mộ', 'Nhóm những người hâm mộ hệ thống NukeViet', ''),
(11, 'vi', 'Người quản lý', 'Nhóm những người quản lý website xây dựng bằng hệ thống NukeViet', ''),
(12, 'vi', 'Lập trình viên', 'Nhóm Lập trình viên hệ thống NukeViet', '');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_users_groups_users`
--

CREATE TABLE `nv4_users_groups_users` (
  `group_id` smallint(5) UNSIGNED NOT NULL DEFAULT 0,
  `userid` mediumint(8) UNSIGNED NOT NULL DEFAULT 0,
  `is_leader` tinyint(1) UNSIGNED NOT NULL DEFAULT 0,
  `approved` tinyint(1) UNSIGNED NOT NULL DEFAULT 0,
  `data` text NOT NULL,
  `time_requested` int(11) UNSIGNED NOT NULL DEFAULT 0 COMMENT 'Thời gian yêu cầu tham gia',
  `time_approved` int(11) UNSIGNED NOT NULL DEFAULT 0 COMMENT 'Thời gian duyệt yêu cầu tham gia'
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `nv4_users_groups_users`
--

INSERT INTO `nv4_users_groups_users` (`group_id`, `userid`, `is_leader`, `approved`, `data`, `time_requested`, `time_approved`) VALUES
(1, 1, 1, 1, '0', 1795017406, 1795017406);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_users_info`
--

CREATE TABLE `nv4_users_info` (
  `userid` mediumint(8) UNSIGNED NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `nv4_users_info`
--

INSERT INTO `nv4_users_info` (`userid`) VALUES
(1),
(2);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_users_openid`
--

CREATE TABLE `nv4_users_openid` (
  `userid` mediumint(8) UNSIGNED NOT NULL DEFAULT 0,
  `openid` char(50) NOT NULL DEFAULT '',
  `opid` char(50) NOT NULL DEFAULT '',
  `id` char(50) NOT NULL DEFAULT '',
  `email` varchar(100) NOT NULL DEFAULT ''
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_users_question`
--

CREATE TABLE `nv4_users_question` (
  `qid` smallint(5) UNSIGNED NOT NULL,
  `title` varchar(240) NOT NULL DEFAULT '',
  `lang` char(2) NOT NULL DEFAULT '',
  `weight` mediumint(8) UNSIGNED NOT NULL DEFAULT 0,
  `add_time` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `edit_time` int(11) UNSIGNED NOT NULL DEFAULT 0
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `nv4_users_question`
--

INSERT INTO `nv4_users_question` (`qid`, `title`, `lang`, `weight`, `add_time`, `edit_time`) VALUES
(1, 'Bạn thích môn thể thao nào nhất', 'vi', 1, 1274840238, 1274840238),
(2, 'Món ăn mà bạn yêu thích', 'vi', 2, 1274840250, 1274840250),
(3, 'Thần tượng điện ảnh của bạn', 'vi', 3, 1274840257, 1274840257),
(4, 'Bạn thích nhạc sỹ nào nhất', 'vi', 4, 1274840264, 1274840264),
(5, 'Quê ngoại của bạn ở đâu', 'vi', 5, 1274840270, 1274840270),
(6, 'Tên cuốn sách &quot;gối đầu giường&quot;', 'vi', 6, 1274840278, 1274840278),
(7, 'Ngày lễ mà bạn luôn mong đợi', 'vi', 7, 1274840285, 1274840285);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_users_reg`
--

CREATE TABLE `nv4_users_reg` (
  `userid` mediumint(8) UNSIGNED NOT NULL,
  `username` varchar(100) NOT NULL DEFAULT '',
  `md5username` char(32) NOT NULL DEFAULT '',
  `password` varchar(150) NOT NULL DEFAULT '',
  `email` varchar(100) NOT NULL DEFAULT '',
  `first_name` varchar(255) NOT NULL DEFAULT '',
  `last_name` varchar(255) NOT NULL DEFAULT '',
  `gender` char(1) NOT NULL DEFAULT '',
  `birthday` int(11) NOT NULL,
  `sig` text DEFAULT NULL,
  `regdate` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `question` varchar(255) NOT NULL,
  `answer` varchar(255) NOT NULL DEFAULT '',
  `checknum` varchar(50) NOT NULL DEFAULT '',
  `users_info` text DEFAULT NULL,
  `openid_info` text DEFAULT NULL,
  `idsite` mediumint(8) UNSIGNED NOT NULL DEFAULT 0
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_vi_about`
--

CREATE TABLE `nv4_vi_about` (
  `id` mediumint(8) UNSIGNED NOT NULL,
  `title` varchar(250) NOT NULL,
  `alias` varchar(250) NOT NULL,
  `image` varchar(255) DEFAULT '',
  `imagealt` varchar(255) DEFAULT '',
  `imageposition` tinyint(1) UNSIGNED NOT NULL DEFAULT 0,
  `description` text DEFAULT NULL,
  `bodytext` mediumtext NOT NULL,
  `keywords` text DEFAULT NULL,
  `socialbutton` tinyint(4) NOT NULL DEFAULT 0,
  `activecomm` varchar(255) DEFAULT '',
  `layout_func` varchar(100) DEFAULT '',
  `weight` smallint(4) NOT NULL DEFAULT 0,
  `admin_id` mediumint(8) UNSIGNED NOT NULL DEFAULT 0,
  `add_time` int(11) NOT NULL DEFAULT 0,
  `edit_time` int(11) NOT NULL DEFAULT 0,
  `status` tinyint(1) UNSIGNED NOT NULL DEFAULT 0,
  `hitstotal` mediumint(8) UNSIGNED NOT NULL DEFAULT 0,
  `hot_post` tinyint(1) UNSIGNED NOT NULL DEFAULT 0
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `nv4_vi_about`
--

INSERT INTO `nv4_vi_about` (`id`, `title`, `alias`, `image`, `imagealt`, `imageposition`, `description`, `bodytext`, `keywords`, `socialbutton`, `activecomm`, `layout_func`, `weight`, `admin_id`, `add_time`, `edit_time`, `status`, `hitstotal`, `hot_post`) VALUES
(1, 'Giới thiệu về LaptopStore', 'gioi-thieu-ve-laptopstore', '', '', 0, '', '<div class=\"n6owBd awi2gc\" style=\"border-bottom-color:rgb(232, 234, 242);border-bottom-width:0px;font-family:&#039;Google Sans&#039;, Arial, sans-serif, &#039;Noto Color Emoji&#039;;font-size:16px;font-weight:400;margin:0px 0px 16px;text-decoration:none;\" data-sfc-cp=\"\" data-sfc-root=\"c\" data-hveid=\"CAAIEhAB\" data-complete=\"true\"><strong class=\"rQesXe MPyX\" style=\"border-bottom-color:rgb(232, 234, 242);border-bottom-width:0px;font-family:&#039;Google Sans&#039;, Arial, sans-serif, &#039;Noto Color Emoji&#039;;font-size:16px;margin:0px;text-decoration:none;\" data-sfc-cp=\"\" data-sfc-root=\"c\" data-complete=\"true\">LaptopStore – Hệ thống bán lẻ Laptop Chính hãng &amp; Giá tốt hàng đầu</strong></div><div class=\"n6owBd awi2gc\" style=\"border-bottom-color:rgb(232, 234, 242);border-bottom-width:0px;font-family:&#039;Google Sans&#039;, Arial, sans-serif, &#039;Noto Color Emoji&#039;;font-size:16px;font-weight:400;margin:12px 0px 16px;text-decoration:none;\" data-sfc-cp=\"\" data-sfc-root=\"c\" data-hveid=\"CAAIEhAC\" data-complete=\"true\">Chào mừng bạn đến với <strong class=\"rQesXe MPyX\" style=\"border-bottom-color:rgb(232, 234, 242);border-bottom-width:0px;font-family:&#039;Google Sans&#039;, Arial, sans-serif, &#039;Noto Color Emoji&#039;;font-size:16px;margin:0px;text-decoration:none;\" data-sfc-cp=\"\" data-sfc-root=\"c\" data-complete=\"true\">LaptopStore</strong>! Chúng tôi tự hào là đơn vị chuyên phân phối các dòng máy tính xách tay chính hãng từ những thương hiệu hàng đầu thế giới như ASUS, Dell, Apple MacBook, Lenovo, Acer, MSI và HP. Với phương châm <em class=\"zhvwWe\" style=\"border-bottom-color:rgb(232, 234, 242);border-bottom-width:0px;font-family:&#039;Google Sans&#039;, Arial, sans-serif, &#039;Noto Color Emoji&#039;;font-size:16px;font-weight:400;margin:0px;text-decoration:none;\" data-sfc-cp=\"\" data-sfc-root=\"c\" data-complete=\"true\"><i>&quot;Chất lượng thật - Giá trị thật&quot;</i></em>, LaptopStore luôn nỗ lực mang đến giải pháp công nghệ tối ưu nhất cho sinh viên, nhân viên văn phòng, lập trình viên và game thủ.</div><div class=\"n6owBd awi2gc\" style=\"border-bottom-color:rgb(232, 234, 242);border-bottom-width:0px;font-family:&#039;Google Sans&#039;, Arial, sans-serif, &#039;Noto Color Emoji&#039;;font-size:16px;font-weight:400;margin:12px 0px 16px;text-decoration:none;\" data-sfc-cp=\"\" data-sfc-root=\"c\" data-hveid=\"CAAIEhAD\" data-complete=\"true\"><strong class=\"rQesXe MPyX\" style=\"border-bottom-color:rgb(232, 234, 242);border-bottom-width:0px;font-family:&#039;Google Sans&#039;, Arial, sans-serif, &#039;Noto Color Emoji&#039;;font-size:16px;margin:0px;text-decoration:none;\" data-sfc-cp=\"\" data-sfc-root=\"c\" data-complete=\"true\">Các dòng sản phẩm chủ lực tại cửa hàng</strong></div><ul class=\"XSq4R KI3fJ\" style=\"border-bottom-color:rgb(232, 234, 242);border-bottom-width:0px;font-family:&#039;Google Sans&#039;, Arial, sans-serif, &#039;Noto Color Emoji&#039;;font-size:16px;font-weight:400;margin:12px 0px 16px;text-decoration:none;\" data-sfc-cp=\"\" data-sfc-root=\"c\" data-hveid=\"CAAIEhAE\" data-complete=\"true\"><li class=\"Z1qcYe ck-list-marker-font-size ck-list-marker-font-family\" style=\"--ck-content-list-marker-font-family:&#039;Google Sans&#039;, Arial, sans-serif, &#039;Noto Color Emoji&#039;;--ck-content-list-marker-font-size:16px;border-bottom-color:rgb(232, 234, 242);border-bottom-width:0px;font-family:&#039;Google Sans&#039;, Arial, sans-serif, &#039;Noto Color Emoji&#039;;font-size:16px;font-weight:400;margin:0px 0px 12px;text-decoration:none;\" data-sfc-cp=\"\" data-sfc-root=\"c\" data-hveid=\"CAAIEhAF\" data-complete=\"true\" data-sae=\"\" data-list-item-id=\"e4e8e71b9ad91f019eb1f7dbcbb4b0bc0\"><span style=\"font-family:&#039;Google Sans&#039;, Arial, sans-serif, &#039;Noto Color Emoji&#039;;font-size:16px;\"><span class=\"iNqyIf\" style=\"border-bottom-color:rgb(232, 234, 242);border-bottom-width:0px;font-weight:400;margin:0px;text-decoration:none;\" data-sfc-cp=\"\" data-sfc-root=\"c\" data-complete=\"true\"><strong class=\"rQesXe MPyX\" style=\"border-bottom-color:rgb(232, 234, 242);border-bottom-width:0px;font-family:&#039;Google Sans&#039;, Arial, sans-serif, &#039;Noto Color Emoji&#039;;font-size:16px;margin:0px;text-decoration:none;\" data-sfc-cp=\"\" data-sfc-root=\"c\" data-complete=\"true\">Laptop Gaming &amp; Đồ họa:</strong> Cấu hình cực khủng, tản nhiệt mát mẻ, màn hình tần số quét cao chuyên trị game nặng và dựng hình 3D.</span></span></li><li class=\"Z1qcYe ck-list-marker-font-size ck-list-marker-font-family\" style=\"--ck-content-list-marker-font-family:&#039;Google Sans&#039;, Arial, sans-serif, &#039;Noto Color Emoji&#039;;--ck-content-list-marker-font-size:16px;border-bottom-color:rgb(232, 234, 242);border-bottom-width:0px;font-family:&#039;Google Sans&#039;, Arial, sans-serif, &#039;Noto Color Emoji&#039;;font-size:16px;font-weight:400;margin:0px 0px 12px;text-decoration:none;\" data-sfc-cp=\"\" data-sfc-root=\"c\" data-hveid=\"CAAIEhAG\" data-complete=\"true\" data-sae=\"\" data-list-item-id=\"e6d249c5b416eb038fbde5772ba25a6fa\"><span style=\"font-family:&#039;Google Sans&#039;, Arial, sans-serif, &#039;Noto Color Emoji&#039;;font-size:16px;\"><span class=\"iNqyIf\" style=\"border-bottom-color:rgb(232, 234, 242);border-bottom-width:0px;font-weight:400;margin:0px;text-decoration:none;\" data-sfc-cp=\"\" data-sfc-root=\"c\" data-complete=\"true\"><strong class=\"rQesXe MPyX\" style=\"border-bottom-color:rgb(232, 234, 242);border-bottom-width:0px;font-family:&#039;Google Sans&#039;, Arial, sans-serif, &#039;Noto Color Emoji&#039;;font-size:16px;margin:0px;text-decoration:none;\" data-sfc-cp=\"\" data-sfc-root=\"c\" data-complete=\"true\">Laptop Học tập - Văn phòng:</strong> Thiết kế mỏng nhẹ, vỏ kim loại sang trọng, thời lượng pin bền bỉ cả ngày làm việc.</span></span></li><li class=\"Z1qcYe ck-list-marker-font-size ck-list-marker-font-family\" style=\"--ck-content-list-marker-font-family:&#039;Google Sans&#039;, Arial, sans-serif, &#039;Noto Color Emoji&#039;;--ck-content-list-marker-font-size:16px;border-bottom-color:rgb(232, 234, 242);border-bottom-width:0px;font-family:&#039;Google Sans&#039;, Arial, sans-serif, &#039;Noto Color Emoji&#039;;font-size:16px;font-weight:400;margin:0px 0px 12px;text-decoration:none;\" data-sfc-cp=\"\" data-sfc-root=\"c\" data-hveid=\"CAAIEhAH\" data-complete=\"true\" data-sae=\"\" data-list-item-id=\"e138f26dd6e5ddc2f9873f64b61394865\"><span style=\"font-family:&#039;Google Sans&#039;, Arial, sans-serif, &#039;Noto Color Emoji&#039;;font-size:16px;\"><span class=\"iNqyIf\" style=\"border-bottom-color:rgb(232, 234, 242);border-bottom-width:0px;font-weight:400;margin:0px;text-decoration:none;\" data-sfc-cp=\"\" data-sfc-root=\"c\" data-complete=\"true\"><strong class=\"rQesXe MPyX\" style=\"border-bottom-color:rgb(232, 234, 242);border-bottom-width:0px;font-family:&#039;Google Sans&#039;, Arial, sans-serif, &#039;Noto Color Emoji&#039;;font-size:16px;margin:0px;text-decoration:none;\" data-sfc-cp=\"\" data-sfc-root=\"c\" data-complete=\"true\">Apple MacBook Chính hãng:</strong> Đầy đủ các phiên bản MacBook Air và MacBook Pro chip M-series mới nhất, nguyên seal.</span></span></li><li class=\"Z1qcYe ck-list-marker-font-size ck-list-marker-font-family\" style=\"--ck-content-list-marker-font-family:&#039;Google Sans&#039;, Arial, sans-serif, &#039;Noto Color Emoji&#039;;--ck-content-list-marker-font-size:16px;border-bottom-color:rgb(232, 234, 242);border-bottom-width:0px;font-family:&#039;Google Sans&#039;, Arial, sans-serif, &#039;Noto Color Emoji&#039;;font-size:16px;font-weight:400;margin:0px;text-decoration:none;\" data-sfc-cp=\"\" data-sfc-root=\"c\" data-hveid=\"CAAIEhAI\" data-complete=\"true\" data-sae=\"\" data-list-item-id=\"e8ddc8f547a7b60415dc3d7aa156044a0\"><span style=\"font-family:&#039;Google Sans&#039;, Arial, sans-serif, &#039;Noto Color Emoji&#039;;font-size:16px;\"><span class=\"iNqyIf\" style=\"border-bottom-color:rgb(232, 234, 242);border-bottom-width:0px;font-weight:400;margin:0px;text-decoration:none;\" data-sfc-cp=\"\" data-sfc-root=\"c\" data-complete=\"true\"><strong class=\"rQesXe MPyX\" style=\"border-bottom-color:rgb(232, 234, 242);border-bottom-width:0px;font-family:&#039;Google Sans&#039;, Arial, sans-serif, &#039;Noto Color Emoji&#039;;font-size:16px;margin:0px;text-decoration:none;\" data-sfc-cp=\"\" data-sfc-root=\"c\" data-complete=\"true\">Linh kiện &amp; Phụ kiện:</strong> Nâng cấp RAM, ổ cứng SSD lấy ngay, cung cấp chuột, bàn phím cơ và balo chống sốc.</span></span></li></ul><div class=\"n6owBd awi2gc\" style=\"border-bottom-color:rgb(232, 234, 242);border-bottom-width:0px;font-family:&#039;Google Sans&#039;, Arial, sans-serif, &#039;Noto Color Emoji&#039;;font-size:16px;font-weight:400;margin:12px 0px 16px;text-decoration:none;\" data-sfc-cp=\"\" data-sfc-root=\"c\" data-hveid=\"CAAIEhAJ\" data-complete=\"true\"><strong class=\"rQesXe MPyX\" style=\"border-bottom-color:rgb(232, 234, 242);border-bottom-width:0px;font-family:&#039;Google Sans&#039;, Arial, sans-serif, &#039;Noto Color Emoji&#039;;font-size:16px;margin:0px;text-decoration:none;\" data-sfc-cp=\"\" data-sfc-root=\"c\" data-complete=\"true\">5 Đặc quyền mua sắm chỉ có tại LaptopStore</strong></div><ul class=\"XSq4R KI3fJ\" style=\"border-bottom-color:rgb(232, 234, 242);border-bottom-width:0px;font-family:&#039;Google Sans&#039;, Arial, sans-serif, &#039;Noto Color Emoji&#039;;font-size:16px;font-weight:400;margin:12px 0px 16px;text-decoration:none;\" data-sfc-cp=\"\" data-sfc-root=\"c\" data-hveid=\"CAAIEhAK\" data-complete=\"true\"><li class=\"Z1qcYe ck-list-marker-font-size ck-list-marker-font-family\" style=\"--ck-content-list-marker-font-family:&#039;Google Sans&#039;, Arial, sans-serif, &#039;Noto Color Emoji&#039;;--ck-content-list-marker-font-size:16px;border-bottom-color:rgb(232, 234, 242);border-bottom-width:0px;font-family:&#039;Google Sans&#039;, Arial, sans-serif, &#039;Noto Color Emoji&#039;;font-size:16px;font-weight:400;margin:0px 0px 12px;text-decoration:none;\" data-sfc-cp=\"\" data-sfc-root=\"c\" data-hveid=\"CAAIEhAL\" data-complete=\"true\" data-sae=\"\" data-list-item-id=\"e50ac8e9daf42969ebc7709c33c9f3d28\"><span style=\"font-family:&#039;Google Sans&#039;, Arial, sans-serif, &#039;Noto Color Emoji&#039;;font-size:16px;\"><span class=\"iNqyIf\" style=\"border-bottom-color:rgb(232, 234, 242);border-bottom-width:0px;font-weight:400;margin:0px;text-decoration:none;\" data-sfc-cp=\"\" data-sfc-root=\"c\" data-complete=\"true\"><strong class=\"rQesXe MPyX\" style=\"border-bottom-color:rgb(232, 234, 242);border-bottom-width:0px;font-family:&#039;Google Sans&#039;, Arial, sans-serif, &#039;Noto Color Emoji&#039;;font-size:16px;margin:0px;text-decoration:none;\" data-sfc-cp=\"\" data-sfc-root=\"c\" data-complete=\"true\">Hàng chuẩn chính hãng 100%:</strong> Đầy đủ hộp, phụ kiện zin và giấy tờ chứng nhận nguồn gốc xuất xứ rõ ràng.</span></span></li><li class=\"Z1qcYe ck-list-marker-font-size ck-list-marker-font-family\" style=\"--ck-content-list-marker-font-family:&#039;Google Sans&#039;, Arial, sans-serif, &#039;Noto Color Emoji&#039;;--ck-content-list-marker-font-size:16px;border-bottom-color:rgb(232, 234, 242);border-bottom-width:0px;font-family:&#039;Google Sans&#039;, Arial, sans-serif, &#039;Noto Color Emoji&#039;;font-size:16px;font-weight:400;margin:0px 0px 12px;text-decoration:none;\" data-sfc-cp=\"\" data-sfc-root=\"c\" data-hveid=\"CAAIEhAM\" data-complete=\"true\" data-sae=\"\" data-list-item-id=\"e7db370e26c47e31ff310190a914347ae\"><span style=\"font-family:&#039;Google Sans&#039;, Arial, sans-serif, &#039;Noto Color Emoji&#039;;font-size:16px;\"><span class=\"iNqyIf\" style=\"border-bottom-color:rgb(232, 234, 242);border-bottom-width:0px;font-weight:400;margin:0px;text-decoration:none;\" data-sfc-cp=\"\" data-sfc-root=\"c\" data-complete=\"true\"><strong class=\"rQesXe MPyX\" style=\"border-bottom-color:rgb(232, 234, 242);border-bottom-width:0px;font-family:&#039;Google Sans&#039;, Arial, sans-serif, &#039;Noto Color Emoji&#039;;font-size:16px;margin:0px;text-decoration:none;\" data-sfc-cp=\"\" data-sfc-root=\"c\" data-complete=\"true\">Bảo hành uy tín, đổi mới dễ dàng:</strong> Bảo hành phần cứng từ 12 – 24 tháng, hỗ trợ <strong class=\"rQesXe MPyX\" style=\"border-bottom-color:rgb(232, 234, 242);border-bottom-width:0px;font-family:&#039;Google Sans&#039;, Arial, sans-serif, &#039;Noto Color Emoji&#039;;font-size:16px;margin:0px;text-decoration:none;\" data-sfc-cp=\"\" data-sfc-root=\"c\" data-complete=\"true\">1 đổi 1 trong 15 ngày đầu</strong> nếu có lỗi từ nhà sản xuất.</span></span></li><li class=\"Z1qcYe ck-list-marker-font-size ck-list-marker-font-family\" style=\"--ck-content-list-marker-font-family:&#039;Google Sans&#039;, Arial, sans-serif, &#039;Noto Color Emoji&#039;;--ck-content-list-marker-font-size:16px;border-bottom-color:rgb(232, 234, 242);border-bottom-width:0px;font-family:&#039;Google Sans&#039;, Arial, sans-serif, &#039;Noto Color Emoji&#039;;font-size:16px;font-weight:400;margin:0px 0px 12px;text-decoration:none;\" data-sfc-cp=\"\" data-sfc-root=\"c\" data-hveid=\"CAAIEhAN\" data-complete=\"true\" data-sae=\"\" data-list-item-id=\"eae4478248ad62f81bfc25ac4fb302ad4\"><span style=\"font-family:&#039;Google Sans&#039;, Arial, sans-serif, &#039;Noto Color Emoji&#039;;font-size:16px;\"><span class=\"iNqyIf\" style=\"border-bottom-color:rgb(232, 234, 242);border-bottom-width:0px;font-weight:400;margin:0px;text-decoration:none;\" data-sfc-cp=\"\" data-sfc-root=\"c\" data-complete=\"true\"><strong class=\"rQesXe MPyX\" style=\"border-bottom-color:rgb(232, 234, 242);border-bottom-width:0px;font-family:&#039;Google Sans&#039;, Arial, sans-serif, &#039;Noto Color Emoji&#039;;font-size:16px;margin:0px;text-decoration:none;\" data-sfc-cp=\"\" data-sfc-root=\"c\" data-complete=\"true\">Trả góp linh hoạt, duyệt nhanh:</strong> Hỗ trợ trả góp 0% lãi suất qua thẻ tín dụng hoặc duyệt hồ sơ CCCD chỉ trong 15 phút (bạn có thể tính trước số tiền ngay tại mục </span><em class=\"zhvwWe\" style=\"border-bottom-color:rgb(232, 234, 242);border-bottom-width:0px;font-family:&#039;Google Sans&#039;, Arial, sans-serif, &#039;Noto Color Emoji&#039;;font-size:16px;font-weight:400;margin:0px;text-decoration:none;\" data-sfc-cp=\"\" data-sfc-root=\"c\" data-complete=\"true\"><i><span class=\"iNqyIf\" style=\"border-bottom-color:rgb(232, 234, 242);border-bottom-width:0px;font-weight:400;margin:0px;text-decoration:none;\" data-sfc-cp=\"\" data-sfc-root=\"c\" data-complete=\"true\">Dự toán trả góp</span></i></em><span class=\"iNqyIf\" style=\"border-bottom-color:rgb(232, 234, 242);border-bottom-width:0px;font-weight:400;margin:0px;text-decoration:none;\" data-sfc-cp=\"\" data-sfc-root=\"c\" data-complete=\"true\"> trên thanh menu).</span></span></li><li class=\"Z1qcYe ck-list-marker-font-size ck-list-marker-font-family\" style=\"--ck-content-list-marker-font-family:&#039;Google Sans&#039;, Arial, sans-serif, &#039;Noto Color Emoji&#039;;--ck-content-list-marker-font-size:16px;border-bottom-color:rgb(232, 234, 242);border-bottom-width:0px;font-family:&#039;Google Sans&#039;, Arial, sans-serif, &#039;Noto Color Emoji&#039;;font-size:16px;font-weight:400;margin:0px 0px 12px;text-decoration:none;\" data-sfc-cp=\"\" data-sfc-root=\"c\" data-hveid=\"CAAIEhAO\" data-complete=\"true\" data-sae=\"\" data-list-item-id=\"ebf2fcf0f2094eee449dcb04e43d4345a\"><span style=\"font-family:&#039;Google Sans&#039;, Arial, sans-serif, &#039;Noto Color Emoji&#039;;font-size:16px;\"><span class=\"iNqyIf\" style=\"border-bottom-color:rgb(232, 234, 242);border-bottom-width:0px;font-weight:400;margin:0px;text-decoration:none;\" data-sfc-cp=\"\" data-sfc-root=\"c\" data-complete=\"true\"><strong class=\"rQesXe MPyX\" style=\"border-bottom-color:rgb(232, 234, 242);border-bottom-width:0px;font-family:&#039;Google Sans&#039;, Arial, sans-serif, &#039;Noto Color Emoji&#039;;font-size:16px;margin:0px;text-decoration:none;\" data-sfc-cp=\"\" data-sfc-root=\"c\" data-complete=\"true\">Quà tặng &amp; Hậu mãi trọn đời:</strong> Tặng bộ phụ kiện trị giá 800.000đ khi mua máy; miễn phí cài đặt phần mềm, vệ sinh laptop và tra keo tản nhiệt trọn đời.</span></span></li><li class=\"Z1qcYe ck-list-marker-font-size ck-list-marker-font-family\" style=\"--ck-content-list-marker-font-family:&#039;Google Sans&#039;, Arial, sans-serif, &#039;Noto Color Emoji&#039;;--ck-content-list-marker-font-size:16px;border-bottom-color:rgb(232, 234, 242);border-bottom-width:0px;font-family:&#039;Google Sans&#039;, Arial, sans-serif, &#039;Noto Color Emoji&#039;;font-size:16px;font-weight:400;margin:0px;text-decoration:none;\" data-sfc-cp=\"\" data-sfc-root=\"c\" data-hveid=\"CAAIEhAP\" data-complete=\"true\" data-sae=\"\" data-list-item-id=\"e79bba46cf9a42d3a2bae391835d3ebb0\"><span style=\"font-family:&#039;Google Sans&#039;, Arial, sans-serif, &#039;Noto Color Emoji&#039;;font-size:16px;\"><span class=\"iNqyIf\" style=\"border-bottom-color:rgb(232, 234, 242);border-bottom-width:0px;font-weight:400;margin:0px;text-decoration:none;\" data-sfc-cp=\"\" data-sfc-root=\"c\" data-complete=\"true\"><strong class=\"rQesXe MPyX\" style=\"border-bottom-color:rgb(232, 234, 242);border-bottom-width:0px;font-family:&#039;Google Sans&#039;, Arial, sans-serif, &#039;Noto Color Emoji&#039;;font-size:16px;margin:0px;text-decoration:none;\" data-sfc-cp=\"\" data-sfc-root=\"c\" data-complete=\"true\">Giao hàng hỏa tốc toàn quốc:</strong> Miễn phí giao hàng nội thành trong 2 giờ, khách hàng được kiểm tra máy thoải mái trước khi thanh toán.</span></span></li></ul><div class=\"n6owBd awi2gc\" style=\"border-bottom-color:rgb(232, 234, 242);border-bottom-width:0px;font-family:&#039;Google Sans&#039;, Arial, sans-serif, &#039;Noto Color Emoji&#039;;font-size:16px;font-weight:400;margin:12px 0px 16px;text-decoration:none;\" data-sfc-cp=\"\" data-sfc-root=\"c\" data-hveid=\"CAAIEhAQ\" data-complete=\"true\"><strong class=\"rQesXe MPyX\" style=\"border-bottom-color:rgb(232, 234, 242);border-bottom-width:0px;font-family:&#039;Google Sans&#039;, Arial, sans-serif, &#039;Noto Color Emoji&#039;;font-size:16px;margin:0px;text-decoration:none;\" data-sfc-cp=\"\" data-sfc-root=\"c\" data-complete=\"true\">Thông tin liên hệ &amp; Hệ thống cửa hàng</strong></div><ul class=\"XSq4R KI3fJ\" style=\"border-bottom-color:rgb(232, 234, 242);border-bottom-width:0px;font-family:&#039;Google Sans&#039;, Arial, sans-serif, &#039;Noto Color Emoji&#039;;font-size:16px;font-weight:400;margin:12px 0px 16px;text-decoration:none;\" data-sfc-cp=\"\" data-sfc-root=\"c\" data-hveid=\"CAAIEhAR\" data-complete=\"true\"><li class=\"Z1qcYe ck-list-marker-font-size ck-list-marker-font-family\" style=\"--ck-content-list-marker-font-family:&#039;Google Sans&#039;, Arial, sans-serif, &#039;Noto Color Emoji&#039;;--ck-content-list-marker-font-size:16px;border-bottom-color:rgb(232, 234, 242);border-bottom-width:0px;font-family:&#039;Google Sans&#039;, Arial, sans-serif, &#039;Noto Color Emoji&#039;;font-size:16px;font-weight:400;margin:0px 0px 12px;text-decoration:none;\" data-sfc-cp=\"\" data-sfc-root=\"c\" data-hveid=\"CAAIEhAS\" data-complete=\"true\" data-sae=\"\" data-list-item-id=\"e0a5c5f30b11fa7e55bccf0d282c6f9e6\"><span style=\"font-family:&#039;Google Sans&#039;, Arial, sans-serif, &#039;Noto Color Emoji&#039;;font-size:16px;\"><span class=\"iNqyIf\" style=\"border-bottom-color:rgb(232, 234, 242);border-bottom-width:0px;font-weight:400;margin:0px;text-decoration:none;\" data-sfc-cp=\"\" data-sfc-root=\"c\" data-complete=\"true\"><strong class=\"rQesXe MPyX\" style=\"border-bottom-color:rgb(232, 234, 242);border-bottom-width:0px;font-family:&#039;Google Sans&#039;, Arial, sans-serif, &#039;Noto Color Emoji&#039;;font-size:16px;margin:0px;text-decoration:none;\" data-sfc-cp=\"\" data-sfc-root=\"c\" data-complete=\"true\">Địa chỉ Showroom:</strong> &#91;Điền địa chỉ cửa hàng của bạn tại đây&#93;</span></span></li><li class=\"Z1qcYe ck-list-marker-font-size ck-list-marker-font-family\" style=\"--ck-content-list-marker-font-family:&#039;Google Sans&#039;, Arial, sans-serif, &#039;Noto Color Emoji&#039;;--ck-content-list-marker-font-size:16px;border-bottom-color:rgb(232, 234, 242);border-bottom-width:0px;font-family:&#039;Google Sans&#039;, Arial, sans-serif, &#039;Noto Color Emoji&#039;;font-size:16px;font-weight:400;margin:0px 0px 12px;text-decoration:none;\" data-sfc-cp=\"\" data-sfc-root=\"c\" data-hveid=\"CAAIEhAT\" data-complete=\"true\" data-sae=\"\" data-list-item-id=\"ece897e2ee7eab36f957a88f88ec9b607\"><span style=\"font-family:&#039;Google Sans&#039;, Arial, sans-serif, &#039;Noto Color Emoji&#039;;font-size:16px;\"><span class=\"iNqyIf\" style=\"border-bottom-color:rgb(232, 234, 242);border-bottom-width:0px;font-weight:400;margin:0px;text-decoration:none;\" data-sfc-cp=\"\" data-sfc-root=\"c\" data-complete=\"true\"><strong class=\"rQesXe MPyX\" style=\"border-bottom-color:rgb(232, 234, 242);border-bottom-width:0px;font-family:&#039;Google Sans&#039;, Arial, sans-serif, &#039;Noto Color Emoji&#039;;font-size:16px;margin:0px;text-decoration:none;\" data-sfc-cp=\"\" data-sfc-root=\"c\" data-complete=\"true\">Hotline tư vấn &amp; Bán hàng:</strong> 0976.370.125 (Hỗ trợ từ 8:00 – 21:30 hàng ngày)</span></span></li><li class=\"Z1qcYe ck-list-marker-font-size ck-list-marker-font-family\" style=\"--ck-content-list-marker-font-family:&#039;Google Sans&#039;, Arial, sans-serif, &#039;Noto Color Emoji&#039;;--ck-content-list-marker-font-size:16px;border-bottom-color:rgb(232, 234, 242);border-bottom-width:0px;font-family:&#039;Google Sans&#039;, Arial, sans-serif, &#039;Noto Color Emoji&#039;;font-size:16px;font-weight:400;margin:0px;text-decoration:none;\" data-sfc-cp=\"\" data-sfc-root=\"c\" data-hveid=\"CAAIEhAU\" data-complete=\"true\" data-sae=\"\" data-list-item-id=\"e80cd8edd0660ddf71bbeabb193ad09fd\"><span style=\"font-family:&#039;Google Sans&#039;, Arial, sans-serif, &#039;Noto Color Emoji&#039;;font-size:16px;\"><span class=\"iNqyIf\" style=\"border-bottom-color:rgb(232, 234, 242);border-bottom-width:0px;font-weight:400;margin:0px;text-decoration:none;\" data-sfc-cp=\"\" data-sfc-root=\"c\" data-complete=\"true\" aria-owns=\"action-menu-parent-container\"><strong class=\"rQesXe MPyX\" style=\"border-bottom-color:rgb(232, 234, 242);border-bottom-width:0px;font-family:&#039;Google Sans&#039;, Arial, sans-serif, &#039;Noto Color Emoji&#039;;font-size:16px;margin:0px;text-decoration:none;\" data-sfc-cp=\"\" data-sfc-root=\"c\" data-complete=\"true\">Email hỗ trợ:</strong> laptopvn@gmail.com</span></span></li></ul>', 'giới thiệu', 0, '4', '', 1, 1, 1795017340, 1795024130, 1, 11, 0),
(2, 'Chính sách bảo hành đổi trả', 'chinh-sach-bao-hanh-doi-tra', '', '', 0, 'Chính sách bảo hành chính hãng 12-24 tháng và đổi mới 1-1 trong 15 ngày tại LaptopStore.', '<h3>Chính sách bảo hành chính hãng tại LaptopStore</h3><p>Tất cả sản phẩm laptop bán ra tại <strong>LaptopStore</strong> đều là hàng chính hãng 100%, nguyên seal, đầy đủ hóa đơn và phiếu bảo hành.</p><ul><li><strong>Thời gian bảo hành:</strong> Từ 12 đến 24 tháng theo tiêu chuẩn của từng hãng (ASUS, Acer, Dell, HP, Lenovo, MSI, Apple, LG).</li><li><strong>Đổi mới 1 đổi 1 trong 15 ngày đầu:</strong> Áp dụng nếu sản phẩm phát sinh lỗi phần cứng từ nhà sản xuất (màn hình, mainboard, bàn phím, pin, sạc).</li><li><strong>Hỗ trợ phần mềm trọn đời:</strong> Cài đặt hệ điều hành, vệ sinh máy và tra keo tản nhiệt miễn phí định kỳ tại hệ thống LaptopStore.</li></ul><p>Khách hàng có thể tra cứu tình trạng bảo hành trực tuyến ngay tại mục <strong>Bảo Hành</strong> trên thanh menu.</p>', 'chính sách bảo hành, đổi trả laptop, LaptopStore', 0, '4', '', 2, 1, 1795017340, 1795024200, 1, 1, 0),
(3, 'Hướng dẫn mua Laptop trả góp', 'huong-dan-mua-laptop-tra-gop', '', '', 0, 'Hướng dẫn mua laptop trả góp lãi suất 0% nhanh chóng, thủ tục đơn giản tại LaptopStore.', '<h3>Hướng dẫn mua Laptop trả góp 0% tại LaptopStore</h3><p><strong>LaptopStore</strong> hỗ trợ khách hàng sở hữu ngay chiếc laptop mơ ước với gói trả góp linh hoạt, duyệt hồ sơ nhanh trong 15 phút.</p><ul><li><strong>Kỳ hạn linh hoạt:</strong> 6 tháng, 9 tháng hoặc 12 tháng.</li><li><strong>Trả trước tối thiểu:</strong> Từ 20% – 70% giá trị máy.</li><li><strong>Thủ tục đơn giản:</strong> Chỉ cần CCCD gắn chip (hoặc thẻ tín dụng Visa/Mastercard).</li></ul><p>Bạn có thể tính trước khoản trả hàng tháng và gửi đăng ký ngay tại mục <strong>Dự toán trả góp</strong> trên website.</p>', 'mua laptop trả góp, trả góp 0%, LaptopStore', 0, '4', '', 3, 1, 1795017340, 1795024217, 1, 1, 0),
(4, 'Chính sách vận chuyển & Thanh toán', 'chinh-sach-van-chuyen-thanh-toan', '', '', 0, 'Thông tin giao hàng hỏa tốc toàn quốc và các hình thức thanh toán linh hoạt tại LaptopStore.', '<h3>Chính sách vận chuyển &amp; Thanh toán tại LaptopStore</h3><p><strong>1. Vận chuyển:</strong></p><ul><li>Miễn phí giao hàng hỏa tốc trong vòng 2 giờ tại khu vực nội thành.</li><li>Giao hàng toàn quốc qua đơn vị vận chuyển uy tín, được kiểm tra ngoại quan và test máy trước khi thanh toán.</li></ul><p><strong>2. Hình thức thanh toán:</strong></p><ul><li>Thanh toán tiền mặt khi nhận hàng (COD) hoặc trực tiếp tại cửa hàng.</li><li>Chuyển khoản ngân hàng, quét mã QR, thanh toán qua thẻ ATM/Visa/Mastercard.</li><li>Thanh toán trả góp 0% lãi suất.</li></ul>', 'vận chuyển, thanh toán, giao hàng laptop, LaptopStore', 0, '4', '', 4, 1, 1795017340, 1795024235, 1, 1, 0),
(5, 'Chính sách bảo mật thông tin', 'chinh-sach-bao-mat-thong-tin', '', '', 0, 'Cam kết bảo mật thông tin khách hàng khi mua sắm và sử dụng dịch vụ tại LaptopStore.', '<h3>Chính sách bảo mật thông tin khách hàng</h3><p><strong>LaptopStore</strong> cam kết bảo vệ tuyệt đối thông tin cá nhân của khách hàng trong suốt quá trình đặt hàng, đăng ký trả góp và tra cứu bảo hành.</p><ul><li>Thông tin họ tên, số điện thoại, email và địa chỉ chỉ được sử dụng cho mục đích xác nhận đơn hàng, giao hàng và chăm sóc bảo hành.</li><li>Không chia sẻ, mua bán hoặc tiết lộ dữ liệu khách hàng cho bên thứ ba khi chưa có sự đồng ý.</li><li>Mọi giao dịch trực tuyến đều được mã hóa an toàn.</li></ul>', 'bảo mật thông tin, chính sách riêng tư, LaptopStore', 0, '4', '', 5, 1, 1795017340, 1795024249, 1, 3, 0);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_vi_about_config`
--

CREATE TABLE `nv4_vi_about_config` (
  `config_name` varchar(30) NOT NULL,
  `config_value` varchar(255) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `nv4_vi_about_config`
--

INSERT INTO `nv4_vi_about_config` (`config_name`, `config_value`) VALUES
('viewtype', '0'),
('facebookapi', ''),
('per_page', '20'),
('news_first', '0'),
('related_articles', '5'),
('copy_page', '0'),
('alias_lower', '1'),
('socialbutton', 'facebook,twitter');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_vi_baohanh_history`
--

CREATE TABLE `nv4_vi_baohanh_history` (
  `id` int(11) UNSIGNED NOT NULL,
  `warranty_id` int(11) UNSIGNED NOT NULL,
  `service_date` date NOT NULL,
  `service_center` varchar(255) NOT NULL DEFAULT '',
  `issue` text NOT NULL,
  `resolution` text NOT NULL,
  `cost` bigint(20) UNSIGNED NOT NULL DEFAULT 0,
  `created_at` int(11) UNSIGNED NOT NULL DEFAULT 0
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_vi_baohanh_requests`
--

CREATE TABLE `nv4_vi_baohanh_requests` (
  `id` int(11) UNSIGNED NOT NULL,
  `customer_name` varchar(120) NOT NULL,
  `phone` varchar(20) NOT NULL,
  `email` varchar(120) NOT NULL DEFAULT '',
  `product_name` varchar(255) NOT NULL,
  `serial_number` varchar(80) NOT NULL,
  `purchase_date` date DEFAULT NULL,
  `issue` text NOT NULL,
  `status` tinyint(1) UNSIGNED NOT NULL DEFAULT 0,
  `admin_note` text NOT NULL,
  `created_at` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `updated_at` int(11) UNSIGNED NOT NULL DEFAULT 0
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_vi_baohanh_request_meta`
--

CREATE TABLE `nv4_vi_baohanh_request_meta` (
  `request_id` int(11) UNSIGNED NOT NULL,
  `preferred_location` varchar(255) NOT NULL DEFAULT '',
  `branch_name` varchar(255) NOT NULL DEFAULT '',
  `branch_address` varchar(500) NOT NULL DEFAULT '',
  `estimate_cost` bigint(20) UNSIGNED NOT NULL DEFAULT 0,
  `updated_at` int(11) UNSIGNED NOT NULL DEFAULT 0
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_vi_baohanh_warranties`
--

CREATE TABLE `nv4_vi_baohanh_warranties` (
  `id` int(11) UNSIGNED NOT NULL,
  `machine_code` varchar(80) NOT NULL,
  `brand` varchar(80) NOT NULL DEFAULT '',
  `model` varchar(255) NOT NULL,
  `details` text NOT NULL,
  `image_url` varchar(500) NOT NULL DEFAULT '',
  `customer_name` varchar(120) NOT NULL DEFAULT '',
  `phone` varchar(20) NOT NULL DEFAULT '',
  `purchase_date` date NOT NULL,
  `warranty_months` smallint(5) UNSIGNED NOT NULL DEFAULT 12,
  `created_at` int(11) UNSIGNED NOT NULL DEFAULT 0
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_vi_blocks_groups`
--

CREATE TABLE `nv4_vi_blocks_groups` (
  `bid` mediumint(8) UNSIGNED NOT NULL,
  `theme` varchar(55) NOT NULL,
  `module` varchar(55) NOT NULL,
  `file_name` varchar(55) DEFAULT NULL,
  `title` varchar(255) DEFAULT NULL,
  `link` varchar(255) DEFAULT NULL,
  `template` varchar(55) DEFAULT NULL,
  `position` varchar(55) DEFAULT NULL,
  `exp_time` int(11) DEFAULT 0,
  `active` varchar(10) DEFAULT '1',
  `act` tinyint(1) UNSIGNED NOT NULL DEFAULT 1,
  `groups_view` varchar(255) DEFAULT '',
  `all_func` tinyint(4) NOT NULL DEFAULT 0,
  `weight` int(11) NOT NULL DEFAULT 0,
  `config` text DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `nv4_vi_blocks_groups`
--

INSERT INTO `nv4_vi_blocks_groups` (`bid`, `theme`, `module`, `file_name`, `title`, `link`, `template`, `position`, `exp_time`, `active`, `act`, `groups_view`, `all_func`, `weight`, `config`) VALUES
(1, 'default', 'news', 'module.block_newscenter.php', 'Tin mới nhất', '', 'no_title', '[TOP]', 0, '1', 1, '6', 0, 1, 'a:10:{s:6:\"numrow\";i:6;s:11:\"showtooltip\";i:1;s:16:\"tooltip_position\";s:6:\"bottom\";s:14:\"tooltip_length\";s:3:\"150\";s:12:\"length_title\";i:0;s:15:\"length_hometext\";i:0;s:17:\"length_othertitle\";i:60;s:5:\"width\";i:500;s:6:\"height\";i:0;s:7:\"nocatid\";a:0:{}}'),
(2, 'default', 'banners', 'global.banners.php', 'Quảng cáo giữa trang', '', 'no_title', '[TOP]', 0, '1', 1, '6', 0, 2, 'a:1:{s:12:\"idplanbanner\";i:1;}'),
(3, 'default', 'news', 'global.block_category.php', 'Chủ đề', '', 'no_title', '[LEFT]', 0, '1', 1, '6', 0, 1, 'a:2:{s:5:\"catid\";i:0;s:12:\"title_length\";i:0;}'),
(4, 'default', 'theme', 'global.module_menu.php', 'Module Menu', '', 'no_title', '[LEFT]', 0, '1', 1, '6', 0, 2, ''),
(11, 'default', 'theme', 'global.copyright.php', 'Copyright', '', 'no_title', '[FOOTER_SITE]', 0, '1', 1, '6', 1, 1, 'a:5:{s:12:\"copyright_by\";s:11:\"LaptopStore\";s:13:\"copyright_url\";s:1:\"#\";s:9:\"design_by\";s:16:\"LaptopStore Team\";s:10:\"design_url\";s:1:\"#\";s:13:\"siteterms_url\";s:32:\"index.php?language=vi&nv=about\";}'),
(12, 'default', 'contact', 'global.contact_form.php', 'Feedback', '', 'no_title', '[FOOTER_SITE]', 0, '1', 1, '6', 1, 2, ''),
(13, 'default', 'theme', 'global.QR_code.php', 'QR code', '', 'no_title', '[QR_CODE]', 0, '1', 1, '6', 1, 1, ''),
(14, 'default', 'statistics', 'global.counter_button.php', 'Online button', '', 'no_title', '[QR_CODE]', 0, '1', 1, '6', 1, 2, ''),
(15, 'default', 'users', 'global.user_button.php', 'Đăng nhập thành viên', '', 'no_title', '[PERSONALAREA]', 0, '1', 1, '6', 1, 1, ''),
(16, 'default', 'theme', 'global.company_info.php', 'Công ty chủ quản', '', 'simple', '[COMPANY_INFO]', 0, '1', 1, '6', 1, 1, 'a:13:{s:12:\"company_name\";s:34:\"Hệ thống bán lẻ LaptopStore\";s:16:\"company_sortname\";s:11:\"LaptopStore\";s:15:\"company_regcode\";s:0:\"\";s:16:\"company_regplace\";s:0:\"\";s:21:\"company_licensenumber\";s:0:\"\";s:22:\"company_responsibility\";s:28:\"Ban quản trị LaptopStore\";s:15:\"company_address\";s:56:\"123 Đường Công Nghệ, Quận 1, TP. Hồ Chí Minh\";s:15:\"company_showmap\";i:0;s:14:\"company_mapurl\";s:0:\"\";s:13:\"company_phone\";s:12:\"0976.370.125\";s:11:\"company_fax\";s:0:\"\";s:13:\"company_email\";s:18:\"laptopvn@gmail.com\";s:15:\"company_website\";s:40:\"http://localhost/LaptopStore/LaptopStore\";}'),
(17, 'default', 'menu', 'global.bootstrap.php', 'Menu Site', '', 'no_title', '[MENU_SITE]', 0, '1', 1, '6', 1, 1, 'a:2:{s:6:\"menuid\";i:2;s:12:\"title_length\";i:0;}'),
(18, 'default', 'contact', 'global.contact_default.php', 'Contact Default', '', 'no_title', '[CONTACT_DEFAULT]', 0, '1', 1, '6', 1, 1, ''),
(19, 'default', 'theme', 'global.social.php', 'Social icon', '', 'no_title', '[SOCIAL_ICONS]', 0, '1', 1, '6', 1, 1, 'a:3:{s:8:\"facebook\";s:34:\"https://www.facebook.com/laptopstore\";s:7:\"youtube\";s:34:\"https://www.youtube.com/@laptopstore\";s:7:\"twitter\";s:29:\"https://twitter.com/laptopstore\";}'),
(20, 'default', 'theme', 'global.menu_footer.php', 'Các chuyên mục chính', '', 'simple', '[MENU_FOOTER]', 0, '1', 1, '6', 1, 1, 'a:1:{s:14:\"module_in_menu\";a:4:{i:0;s:5:\"about\";i:1;s:4:\"news\";i:2;s:5:\"users\";i:3;s:7:\"contact\";}}'),
(22, 'mobile_default', 'menu', 'global.metismenu.php', 'Menu Site', '', 'no_title', '[MENU_SITE]', 0, '1', 1, '6', 1, 1, 'a:2:{s:6:\"menuid\";i:1;s:12:\"title_length\";i:0;}'),
(23, 'mobile_default', 'users', 'global.user_button.php', 'Sign In', '', 'no_title', '[MENU_SITE]', 0, '1', 1, '6', 1, 2, ''),
(24, 'mobile_default', 'contact', 'global.contact_default.php', 'Contact Default', '', 'no_title', '[SOCIAL_ICONS]', 0, '1', 1, '6', 1, 1, ''),
(25, 'mobile_default', 'contact', 'global.contact_form.php', 'Feedback', '', 'no_title', '[SOCIAL_ICONS]', 0, '1', 1, '6', 1, 2, ''),
(26, 'mobile_default', 'theme', 'global.social.php', 'Social icon', '', 'no_title', '[SOCIAL_ICONS]', 0, '1', 1, '6', 1, 3, 'a:3:{s:8:\"facebook\";s:32:\"http://www.facebook.com/nukeviet\";s:7:\"youtube\";s:37:\"https://www.youtube.com/user/nukeviet\";s:7:\"twitter\";s:28:\"https://twitter.com/nukeviet\";}'),
(27, 'mobile_default', 'theme', 'global.QR_code.php', 'QR code', '', 'no_title', '[SOCIAL_ICONS]', 0, '1', 1, '6', 1, 4, ''),
(28, 'mobile_default', 'theme', 'global.copyright.php', 'Copyright', '', 'no_title', '[FOOTER_SITE]', 0, '1', 1, '6', 1, 1, ''),
(29, 'mobile_default', 'theme', 'global.menu_footer.php', 'Các chuyên mục chính', '', 'primary', '[MENU_FOOTER]', 0, '1', 1, '6', 1, 1, 'a:1:{s:14:\"module_in_menu\";a:9:{i:0;s:5:\"about\";i:1;s:4:\"news\";i:2;s:5:\"users\";i:3;s:7:\"contact\";i:4;s:6:\"voting\";i:5;s:7:\"banners\";i:6;s:4:\"seek\";i:7;s:5:\"feeds\";i:8;s:9:\"siteterms\";}}'),
(30, 'mobile_default', 'theme', 'global.company_info.php', 'Công ty chủ quản', '', 'primary', '[COMPANY_INFO]', 0, '1', 1, '6', 1, 1, 'a:13:{s:12:\"company_name\";s:58:\"công ty cổ phần phát triển nguồn mở việt nam\";s:15:\"company_address\";s:98:\"tầng 6, tòa nhà sông đà, số 131 trần phú, phường hà đông, thành phố hà nội\";s:16:\"company_sortname\";s:12:\"vinades.,jsc\";s:15:\"company_regcode\";s:0:\"\";s:16:\"company_regplace\";s:0:\"\";s:21:\"company_licensenumber\";s:0:\"\";s:22:\"company_responsibility\";s:0:\"\";s:15:\"company_showmap\";i:1;s:14:\"company_mapurl\";s:312:\"https://www.google.com/maps/embed?pb=!1m14!1m8!1m3!1d427.01613794022035!2d105.78849184070538!3d20.979995366268337!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x3135ac93055e2f2f%3a0x91f4b423089193dd!2zq8o0bmcgdhkgq-g7lsbwaog6p24gugjdoxqgdhjp4budbiboz3xhu5nuig3hu58gvmnhu4d0ie5hbq!5e0!3m2!1svi!2s!4v1701239622249!5m2!1svi!2s\";s:13:\"company_phone\";s:30:\"+84-24-85872007[+842485872007]\";s:11:\"company_fax\";s:15:\"+84-24-35500914\";s:13:\"company_email\";s:18:\"contact@vinades.vn\";s:15:\"company_website\";s:18:\"https://vinades.vn\";}'),
(31, 'default', 'shops', 'global.block_catalogs.php', 'Danh mục Laptop', '', '', '[LEFT]', 0, '1', 1, '6', 1, 3, 'a:1:{s:7:\"cut_num\";i:24;}'),
(34, 'default', 'theme', 'global.social.php', 'KẾT NỐI VỚI LAPTOPSTORE', '', '', '[FEATURED_PRODUCT]', 0, '1', 1, '6', 1, 1, 'a:3:{s:8:\"facebook\";s:34:\"https://www.facebook.com/laptopstore\";s:7:\"youtube\";s:34:\"https://www.youtube.com/@laptopstore\";s:7:\"twitter\";s:29:\"https://twitter.com/laptopstore\";}'),
(35, 'default', 'about', 'global.page_list.php', 'GIới thiệu chung', '', '', '[LEFT]', 0, '1', 1, '6', 0, 4, 'a:2:{s:12:\"title_length\";i:0;s:6:\"numrow\";i:5;}');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_vi_blocks_weight`
--

CREATE TABLE `nv4_vi_blocks_weight` (
  `bid` mediumint(8) NOT NULL DEFAULT 0,
  `func_id` mediumint(8) NOT NULL DEFAULT 0,
  `weight` mediumint(8) NOT NULL DEFAULT 0
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `nv4_vi_blocks_weight`
--

INSERT INTO `nv4_vi_blocks_weight` (`bid`, `func_id`, `weight`) VALUES
(1, 4, 1),
(2, 4, 2),
(3, 4, 1),
(3, 5, 1),
(3, 6, 1),
(3, 7, 1),
(3, 8, 1),
(3, 9, 1),
(3, 10, 1),
(3, 11, 1),
(3, 12, 1),
(4, 19, 1),
(4, 20, 1),
(4, 21, 1),
(4, 22, 1),
(4, 23, 1),
(4, 24, 1),
(4, 25, 1),
(4, 26, 1),
(4, 27, 1),
(4, 28, 1),
(4, 29, 1),
(4, 32, 1),
(4, 33, 1),
(4, 34, 1),
(4, 35, 1),
(4, 36, 1),
(4, 37, 1),
(4, 38, 1),
(11, 1, 1),
(11, 4, 1),
(11, 5, 1),
(11, 6, 1),
(11, 7, 1),
(11, 8, 1),
(11, 9, 1),
(11, 10, 1),
(11, 11, 1),
(11, 12, 1),
(11, 13, 1),
(11, 19, 1),
(11, 20, 1),
(11, 21, 1),
(11, 22, 1),
(11, 23, 1),
(11, 24, 1),
(11, 25, 1),
(11, 26, 1),
(11, 27, 1),
(11, 28, 1),
(11, 29, 1),
(11, 31, 1),
(11, 32, 1),
(11, 33, 1),
(11, 34, 1),
(11, 35, 1),
(11, 36, 1),
(11, 37, 1),
(11, 38, 1),
(11, 39, 1),
(11, 40, 1),
(11, 41, 1),
(11, 42, 1),
(11, 43, 1),
(11, 49, 1),
(11, 50, 1),
(11, 51, 1),
(11, 54, 1),
(11, 55, 1),
(11, 56, 1),
(11, 57, 1),
(11, 58, 1),
(11, 59, 1),
(11, 60, 1),
(11, 62, 1),
(11, 63, 1),
(11, 64, 1),
(12, 1, 2),
(12, 2, 2),
(12, 3, 2),
(12, 4, 2),
(12, 5, 2),
(12, 6, 2),
(12, 7, 2),
(12, 8, 2),
(12, 9, 2),
(12, 10, 2),
(12, 11, 2),
(12, 12, 2),
(12, 13, 2),
(12, 14, 2),
(12, 15, 2),
(12, 16, 2),
(12, 17, 2),
(12, 18, 2),
(12, 19, 2),
(12, 20, 2),
(12, 21, 2),
(12, 22, 2),
(12, 23, 2),
(12, 24, 2),
(12, 25, 2),
(12, 26, 2),
(12, 27, 2),
(12, 28, 2),
(12, 29, 2),
(12, 30, 2),
(12, 31, 2),
(12, 32, 2),
(12, 33, 2),
(12, 34, 2),
(12, 35, 2),
(12, 36, 2),
(12, 37, 2),
(12, 38, 2),
(12, 39, 2),
(12, 40, 2),
(12, 41, 2),
(12, 42, 2),
(12, 43, 2),
(12, 44, 2),
(12, 45, 2),
(12, 46, 2),
(12, 47, 2),
(12, 48, 2),
(12, 49, 2),
(12, 50, 2),
(12, 51, 2),
(12, 52, 2),
(12, 53, 2),
(12, 54, 2),
(12, 55, 2),
(12, 56, 2),
(12, 57, 2),
(12, 58, 2),
(12, 59, 2),
(12, 60, 2),
(12, 61, 2),
(12, 62, 2),
(12, 63, 2),
(12, 64, 2),
(13, 1, 1),
(13, 2, 1),
(13, 3, 1),
(13, 4, 1),
(13, 5, 1),
(13, 6, 1),
(13, 7, 1),
(13, 8, 1),
(13, 9, 1),
(13, 10, 1),
(13, 11, 1),
(13, 12, 1),
(13, 13, 1),
(13, 14, 1),
(13, 15, 1),
(13, 16, 1),
(13, 17, 1),
(13, 18, 1),
(13, 19, 1),
(13, 20, 1),
(13, 21, 1),
(13, 22, 1),
(13, 23, 1),
(13, 24, 1),
(13, 25, 1),
(13, 26, 1),
(13, 27, 1),
(13, 28, 1),
(13, 29, 1),
(13, 30, 1),
(13, 31, 1),
(13, 32, 1),
(13, 33, 1),
(13, 34, 1),
(13, 35, 1),
(13, 36, 1),
(13, 37, 1),
(13, 38, 1),
(13, 39, 1),
(13, 40, 1),
(13, 41, 1),
(13, 42, 1),
(13, 43, 1),
(13, 44, 1),
(13, 45, 1),
(13, 46, 1),
(13, 47, 1),
(13, 48, 1),
(13, 49, 1),
(13, 50, 1),
(13, 51, 1),
(13, 52, 1),
(13, 53, 1),
(13, 54, 1),
(13, 55, 1),
(13, 56, 1),
(13, 57, 1),
(13, 58, 1),
(13, 59, 1),
(13, 60, 1),
(13, 61, 1),
(13, 62, 1),
(13, 63, 1),
(13, 64, 1),
(14, 1, 2),
(14, 2, 2),
(14, 3, 2),
(14, 4, 2),
(14, 5, 2),
(14, 6, 2),
(14, 7, 2),
(14, 8, 2),
(14, 9, 2),
(14, 10, 2),
(14, 11, 2),
(14, 12, 2),
(14, 13, 2),
(14, 14, 2),
(14, 15, 2),
(14, 16, 2),
(14, 17, 2),
(14, 18, 2),
(14, 19, 2),
(14, 20, 2),
(14, 21, 2),
(14, 22, 2),
(14, 23, 2),
(14, 24, 2),
(14, 25, 2),
(14, 26, 2),
(14, 27, 2),
(14, 28, 2),
(14, 29, 2),
(14, 30, 2),
(14, 31, 2),
(14, 32, 2),
(14, 33, 2),
(14, 34, 2),
(14, 35, 2),
(14, 36, 2),
(14, 37, 2),
(14, 38, 2),
(14, 39, 2),
(14, 40, 2),
(14, 41, 2),
(14, 42, 2),
(14, 43, 2),
(14, 44, 2),
(14, 45, 2),
(14, 46, 2),
(14, 47, 2),
(14, 48, 2),
(14, 49, 2),
(14, 50, 2),
(14, 51, 2),
(14, 52, 2),
(14, 53, 2),
(14, 54, 2),
(14, 55, 2),
(14, 56, 2),
(14, 57, 2),
(14, 58, 2),
(14, 59, 2),
(14, 60, 2),
(14, 61, 2),
(14, 62, 2),
(14, 63, 2),
(14, 64, 2),
(15, 1, 1),
(15, 2, 1),
(15, 3, 1),
(15, 4, 1),
(15, 5, 1),
(15, 6, 1),
(15, 7, 1),
(15, 8, 1),
(15, 9, 1),
(15, 10, 1),
(15, 11, 1),
(15, 12, 1),
(15, 13, 1),
(15, 14, 1),
(15, 15, 1),
(15, 16, 1),
(15, 17, 1),
(15, 18, 1),
(15, 19, 1),
(15, 20, 1),
(15, 21, 1),
(15, 22, 1),
(15, 23, 1),
(15, 24, 1),
(15, 25, 1),
(15, 26, 1),
(15, 27, 1),
(15, 28, 1),
(15, 29, 1),
(15, 30, 1),
(15, 31, 1),
(15, 32, 1),
(15, 33, 1),
(15, 34, 1),
(15, 35, 1),
(15, 36, 1),
(15, 37, 1),
(15, 38, 1),
(15, 39, 1),
(15, 40, 1),
(15, 41, 1),
(15, 42, 1),
(15, 43, 1),
(15, 44, 1),
(15, 45, 1),
(15, 46, 1),
(15, 47, 1),
(15, 48, 1),
(15, 49, 1),
(15, 50, 1),
(15, 51, 1),
(15, 52, 1),
(15, 53, 1),
(15, 54, 1),
(15, 55, 1),
(15, 56, 1),
(15, 57, 1),
(15, 58, 1),
(15, 59, 1),
(15, 60, 1),
(15, 61, 1),
(15, 62, 1),
(15, 63, 1),
(15, 64, 1),
(16, 1, 1),
(16, 4, 1),
(16, 5, 1),
(16, 6, 1),
(16, 7, 1),
(16, 8, 1),
(16, 9, 1),
(16, 10, 1),
(16, 11, 1),
(16, 12, 1),
(16, 13, 1),
(16, 19, 1),
(16, 20, 1),
(16, 21, 1),
(16, 22, 1),
(16, 23, 1),
(16, 24, 1),
(16, 25, 1),
(16, 26, 1),
(16, 27, 1),
(16, 28, 1),
(16, 29, 1),
(16, 31, 1),
(16, 32, 1),
(16, 33, 1),
(16, 34, 1),
(16, 35, 1),
(16, 36, 1),
(16, 37, 1),
(16, 38, 1),
(16, 39, 1),
(16, 40, 1),
(16, 41, 1),
(16, 42, 1),
(16, 43, 1),
(16, 49, 1),
(16, 50, 1),
(16, 51, 1),
(16, 54, 1),
(16, 55, 1),
(16, 56, 1),
(16, 57, 1),
(16, 58, 1),
(16, 59, 1),
(16, 60, 1),
(16, 62, 1),
(16, 63, 1),
(16, 64, 1),
(17, 1, 1),
(17, 4, 1),
(17, 5, 1),
(17, 6, 1),
(17, 7, 1),
(17, 8, 1),
(17, 9, 1),
(17, 10, 1),
(17, 11, 1),
(17, 12, 1),
(17, 13, 1),
(17, 19, 1),
(17, 20, 1),
(17, 21, 1),
(17, 22, 1),
(17, 23, 1),
(17, 24, 1),
(17, 25, 1),
(17, 26, 1),
(17, 27, 1),
(17, 28, 1),
(17, 29, 1),
(17, 31, 1),
(17, 32, 1),
(17, 33, 1),
(17, 34, 1),
(17, 35, 1),
(17, 36, 1),
(17, 37, 1),
(17, 38, 1),
(17, 39, 1),
(17, 40, 1),
(17, 41, 1),
(17, 42, 1),
(17, 43, 1),
(17, 49, 1),
(17, 50, 1),
(17, 51, 1),
(17, 54, 1),
(17, 55, 1),
(17, 56, 1),
(17, 57, 1),
(17, 58, 1),
(17, 59, 1),
(17, 60, 1),
(17, 62, 1),
(17, 63, 1),
(17, 64, 1),
(18, 1, 1),
(31, 23, 2),
(31, 22, 2),
(18, 4, 1),
(18, 5, 1),
(18, 6, 1),
(18, 7, 1),
(18, 8, 1),
(18, 9, 1),
(18, 10, 1),
(18, 11, 1),
(18, 12, 1),
(18, 13, 1),
(31, 21, 2),
(31, 20, 2),
(31, 19, 2),
(31, 13, 1),
(31, 12, 2),
(18, 19, 1),
(18, 20, 1),
(18, 21, 1),
(18, 22, 1),
(18, 23, 1),
(18, 24, 1),
(18, 25, 1),
(18, 26, 1),
(18, 27, 1),
(18, 28, 1),
(18, 29, 1),
(31, 11, 2),
(18, 31, 1),
(18, 32, 1),
(18, 33, 1),
(18, 34, 1),
(18, 35, 1),
(18, 36, 1),
(18, 37, 1),
(18, 38, 1),
(18, 39, 1),
(18, 40, 1),
(18, 41, 1),
(18, 42, 1),
(18, 43, 1),
(31, 10, 2),
(31, 9, 2),
(31, 8, 2),
(31, 7, 2),
(31, 6, 2),
(18, 49, 1),
(18, 50, 1),
(18, 51, 1),
(31, 5, 2),
(31, 4, 2),
(18, 54, 1),
(18, 55, 1),
(18, 56, 1),
(18, 57, 1),
(18, 58, 1),
(18, 59, 1),
(18, 60, 1),
(31, 1, 1),
(18, 62, 1),
(18, 63, 1),
(18, 64, 1),
(19, 1, 1),
(19, 2, 1),
(19, 3, 1),
(19, 4, 1),
(19, 5, 1),
(19, 6, 1),
(19, 7, 1),
(19, 8, 1),
(19, 9, 1),
(19, 10, 1),
(19, 11, 1),
(19, 12, 1),
(19, 13, 1),
(19, 14, 1),
(19, 15, 1),
(19, 16, 1),
(19, 17, 1),
(19, 18, 1),
(19, 19, 1),
(19, 20, 1),
(19, 21, 1),
(19, 22, 1),
(19, 23, 1),
(19, 24, 1),
(19, 25, 1),
(19, 26, 1),
(19, 27, 1),
(19, 28, 1),
(19, 29, 1),
(19, 30, 1),
(19, 31, 1),
(19, 32, 1),
(19, 33, 1),
(19, 34, 1),
(19, 35, 1),
(19, 36, 1),
(19, 37, 1),
(19, 38, 1),
(19, 39, 1),
(19, 40, 1),
(19, 41, 1),
(19, 42, 1),
(19, 43, 1),
(19, 44, 1),
(19, 45, 1),
(19, 46, 1),
(19, 47, 1),
(19, 48, 1),
(19, 49, 1),
(19, 50, 1),
(19, 51, 1),
(19, 52, 1),
(19, 53, 1),
(19, 54, 1),
(19, 55, 1),
(19, 56, 1),
(19, 57, 1),
(19, 58, 1),
(19, 59, 1),
(19, 60, 1),
(19, 61, 1),
(19, 62, 1),
(19, 63, 1),
(19, 64, 1),
(20, 1, 1),
(20, 4, 1),
(20, 5, 1),
(20, 6, 1),
(20, 7, 1),
(20, 8, 1),
(20, 9, 1),
(20, 10, 1),
(20, 11, 1),
(20, 12, 1),
(20, 13, 1),
(20, 19, 1),
(20, 20, 1),
(20, 21, 1),
(20, 22, 1),
(20, 23, 1),
(20, 24, 1),
(20, 25, 1),
(20, 26, 1),
(20, 27, 1),
(20, 28, 1),
(20, 29, 1),
(20, 31, 1),
(20, 32, 1),
(20, 33, 1),
(20, 34, 1),
(20, 35, 1),
(20, 36, 1),
(20, 37, 1),
(20, 38, 1),
(20, 39, 1),
(20, 40, 1),
(20, 41, 1),
(20, 42, 1),
(20, 43, 1),
(20, 49, 1),
(20, 50, 1),
(20, 51, 1),
(20, 54, 1),
(20, 55, 1),
(20, 56, 1),
(20, 57, 1),
(20, 58, 1),
(20, 59, 1),
(20, 60, 1),
(20, 62, 1),
(20, 63, 1),
(20, 64, 1),
(22, 1, 1),
(22, 2, 1),
(22, 3, 1),
(22, 4, 1),
(22, 5, 1),
(22, 6, 1),
(22, 7, 1),
(22, 8, 1),
(22, 9, 1),
(22, 10, 1),
(22, 11, 1),
(22, 12, 1),
(22, 13, 1),
(22, 14, 1),
(22, 15, 1),
(22, 16, 1),
(22, 17, 1),
(22, 18, 1),
(22, 19, 1),
(22, 20, 1),
(22, 21, 1),
(22, 22, 1),
(22, 23, 1),
(22, 24, 1),
(22, 25, 1),
(22, 26, 1),
(22, 27, 1),
(22, 28, 1),
(22, 29, 1),
(22, 30, 1),
(22, 31, 1),
(22, 32, 1),
(22, 33, 1),
(22, 34, 1),
(22, 35, 1),
(22, 36, 1),
(22, 37, 1),
(22, 38, 1),
(22, 39, 1),
(22, 40, 1),
(22, 41, 1),
(22, 42, 1),
(22, 43, 1),
(22, 44, 1),
(22, 45, 1),
(22, 46, 1),
(22, 47, 1),
(22, 48, 1),
(22, 49, 1),
(22, 50, 1),
(22, 51, 1),
(22, 52, 1),
(22, 53, 1),
(22, 54, 1),
(22, 55, 1),
(22, 56, 1),
(22, 57, 1),
(22, 58, 1),
(22, 59, 1),
(22, 60, 1),
(22, 61, 1),
(22, 62, 1),
(22, 63, 1),
(22, 64, 1),
(23, 1, 2),
(23, 2, 2),
(23, 3, 2),
(23, 4, 2),
(23, 5, 2),
(23, 6, 2),
(23, 7, 2),
(23, 8, 2),
(23, 9, 2),
(23, 10, 2),
(23, 11, 2),
(23, 12, 2),
(23, 13, 2),
(23, 14, 2),
(23, 15, 2),
(23, 16, 2),
(23, 17, 2),
(23, 18, 2),
(23, 19, 2),
(23, 20, 2),
(23, 21, 2),
(23, 22, 2),
(23, 23, 2),
(23, 24, 2),
(23, 25, 2),
(23, 26, 2),
(23, 27, 2),
(23, 28, 2),
(23, 29, 2),
(23, 30, 2),
(23, 31, 2),
(23, 32, 2),
(23, 33, 2),
(23, 34, 2),
(23, 35, 2),
(23, 36, 2),
(23, 37, 2),
(23, 38, 2),
(23, 39, 2),
(23, 40, 2),
(23, 41, 2),
(23, 42, 2),
(23, 43, 2),
(23, 44, 2),
(23, 45, 2),
(23, 46, 2),
(23, 47, 2),
(23, 48, 2),
(23, 49, 2),
(23, 50, 2),
(23, 51, 2),
(23, 52, 2),
(23, 53, 2),
(23, 54, 2),
(23, 55, 2),
(23, 56, 2),
(23, 57, 2),
(23, 58, 2),
(23, 59, 2),
(23, 60, 2),
(23, 61, 2),
(23, 62, 2),
(23, 63, 2),
(23, 64, 2),
(24, 1, 1),
(24, 2, 1),
(24, 3, 1),
(24, 4, 1),
(24, 5, 1),
(24, 6, 1),
(24, 7, 1),
(24, 8, 1),
(24, 9, 1),
(24, 10, 1),
(24, 11, 1),
(24, 12, 1),
(24, 13, 1),
(24, 14, 1),
(24, 15, 1),
(24, 16, 1),
(24, 17, 1),
(24, 18, 1),
(24, 19, 1),
(24, 20, 1),
(24, 21, 1),
(24, 22, 1),
(24, 23, 1),
(24, 24, 1),
(24, 25, 1),
(24, 26, 1),
(24, 27, 1),
(24, 28, 1),
(24, 29, 1),
(24, 30, 1),
(24, 31, 1),
(24, 32, 1),
(24, 33, 1),
(24, 34, 1),
(24, 35, 1),
(24, 36, 1),
(24, 37, 1),
(24, 38, 1),
(24, 39, 1),
(24, 40, 1),
(24, 41, 1),
(24, 42, 1),
(24, 43, 1),
(24, 44, 1),
(24, 45, 1),
(24, 46, 1),
(24, 47, 1),
(24, 48, 1),
(24, 49, 1),
(24, 50, 1),
(24, 51, 1),
(24, 52, 1),
(24, 53, 1),
(24, 54, 1),
(24, 55, 1),
(24, 56, 1),
(24, 57, 1),
(24, 58, 1),
(24, 59, 1),
(24, 60, 1),
(24, 61, 1),
(24, 62, 1),
(24, 63, 1),
(24, 64, 1),
(25, 1, 2),
(25, 2, 2),
(25, 3, 2),
(25, 4, 2),
(25, 5, 2),
(25, 6, 2),
(25, 7, 2),
(25, 8, 2),
(25, 9, 2),
(25, 10, 2),
(25, 11, 2),
(25, 12, 2),
(25, 13, 2),
(25, 14, 2),
(25, 15, 2),
(25, 16, 2),
(25, 17, 2),
(25, 18, 2),
(25, 19, 2),
(25, 20, 2),
(25, 21, 2),
(25, 22, 2),
(25, 23, 2),
(25, 24, 2),
(25, 25, 2),
(25, 26, 2),
(25, 27, 2),
(25, 28, 2),
(25, 29, 2),
(25, 30, 2),
(25, 31, 2),
(25, 32, 2),
(25, 33, 2),
(25, 34, 2),
(25, 35, 2),
(25, 36, 2),
(25, 37, 2),
(25, 38, 2),
(25, 39, 2),
(25, 40, 2),
(25, 41, 2),
(25, 42, 2),
(25, 43, 2),
(25, 44, 2),
(25, 45, 2),
(25, 46, 2),
(25, 47, 2),
(25, 48, 2),
(25, 49, 2),
(25, 50, 2),
(25, 51, 2),
(25, 52, 2),
(25, 53, 2),
(25, 54, 2),
(25, 55, 2),
(25, 56, 2),
(25, 57, 2),
(25, 58, 2),
(25, 59, 2),
(25, 60, 2),
(25, 61, 2),
(25, 62, 2),
(25, 63, 2),
(25, 64, 2),
(26, 1, 3),
(26, 2, 3),
(26, 3, 3),
(26, 4, 3),
(26, 5, 3),
(26, 6, 3),
(26, 7, 3),
(26, 8, 3),
(26, 9, 3),
(26, 10, 3),
(26, 11, 3),
(26, 12, 3),
(26, 13, 3),
(26, 14, 3),
(26, 15, 3),
(26, 16, 3),
(26, 17, 3),
(26, 18, 3),
(26, 19, 3),
(26, 20, 3),
(26, 21, 3),
(26, 22, 3),
(26, 23, 3),
(26, 24, 3),
(26, 25, 3),
(26, 26, 3),
(26, 27, 3),
(26, 28, 3),
(26, 29, 3),
(26, 30, 3),
(26, 31, 3),
(26, 32, 3),
(26, 33, 3),
(26, 34, 3),
(26, 35, 3),
(26, 36, 3),
(26, 37, 3),
(26, 38, 3),
(26, 39, 3),
(26, 40, 3),
(26, 41, 3),
(26, 42, 3),
(26, 43, 3),
(26, 44, 3),
(26, 45, 3),
(26, 46, 3),
(26, 47, 3),
(26, 48, 3),
(26, 49, 3),
(26, 50, 3),
(26, 51, 3),
(26, 52, 3),
(26, 53, 3),
(26, 54, 3),
(26, 55, 3),
(26, 56, 3),
(26, 57, 3),
(26, 58, 3),
(26, 59, 3),
(26, 60, 3),
(26, 61, 3),
(26, 62, 3),
(26, 63, 3),
(26, 64, 3),
(27, 1, 4),
(27, 2, 4),
(27, 3, 4),
(27, 4, 4),
(27, 5, 4),
(27, 6, 4),
(27, 7, 4),
(27, 8, 4),
(27, 9, 4),
(27, 10, 4),
(27, 11, 4),
(27, 12, 4),
(27, 13, 4),
(27, 14, 4),
(27, 15, 4),
(27, 16, 4),
(27, 17, 4),
(27, 18, 4),
(27, 19, 4),
(27, 20, 4),
(27, 21, 4),
(27, 22, 4),
(27, 23, 4),
(27, 24, 4),
(27, 25, 4),
(27, 26, 4),
(27, 27, 4),
(27, 28, 4),
(27, 29, 4),
(27, 30, 4),
(27, 31, 4),
(27, 32, 4),
(27, 33, 4),
(27, 34, 4),
(27, 35, 4),
(27, 36, 4),
(27, 37, 4),
(27, 38, 4),
(27, 39, 4),
(27, 40, 4),
(27, 41, 4),
(27, 42, 4),
(27, 43, 4),
(27, 44, 4),
(27, 45, 4),
(27, 46, 4),
(27, 47, 4),
(27, 48, 4),
(27, 49, 4),
(27, 50, 4),
(27, 51, 4),
(27, 52, 4),
(27, 53, 4),
(27, 54, 4),
(27, 55, 4),
(27, 56, 4),
(27, 57, 4),
(27, 58, 4),
(27, 59, 4),
(27, 60, 4),
(27, 61, 4),
(27, 62, 4),
(27, 63, 4),
(27, 64, 4),
(28, 1, 1),
(28, 2, 1),
(28, 3, 1),
(28, 4, 1),
(28, 5, 1),
(28, 6, 1),
(28, 7, 1),
(28, 8, 1),
(28, 9, 1),
(28, 10, 1),
(28, 11, 1),
(28, 12, 1),
(28, 13, 1),
(28, 14, 1),
(28, 15, 1),
(28, 16, 1),
(28, 17, 1),
(28, 18, 1),
(28, 19, 1),
(28, 20, 1),
(28, 21, 1),
(28, 22, 1),
(28, 23, 1),
(28, 24, 1),
(28, 25, 1),
(28, 26, 1),
(28, 27, 1),
(28, 28, 1),
(28, 29, 1),
(28, 30, 1),
(28, 31, 1),
(28, 32, 1),
(28, 33, 1),
(28, 34, 1),
(28, 35, 1),
(28, 36, 1),
(28, 37, 1),
(28, 38, 1),
(28, 39, 1),
(28, 40, 1),
(28, 41, 1),
(28, 42, 1),
(28, 43, 1),
(28, 44, 1),
(28, 45, 1),
(28, 46, 1),
(28, 47, 1),
(28, 48, 1),
(28, 49, 1),
(28, 50, 1),
(28, 51, 1),
(28, 52, 1),
(28, 53, 1),
(28, 54, 1),
(28, 55, 1),
(28, 56, 1),
(28, 57, 1),
(28, 58, 1),
(28, 59, 1),
(28, 60, 1),
(28, 61, 1),
(28, 62, 1),
(28, 63, 1),
(28, 64, 1),
(29, 1, 1),
(29, 2, 1),
(29, 3, 1),
(29, 4, 1),
(29, 5, 1),
(29, 6, 1),
(29, 7, 1),
(29, 8, 1),
(29, 9, 1),
(29, 10, 1),
(29, 11, 1),
(29, 12, 1),
(29, 13, 1),
(29, 14, 1),
(29, 15, 1),
(29, 16, 1),
(29, 17, 1),
(29, 18, 1),
(29, 19, 1),
(29, 20, 1),
(29, 21, 1),
(29, 22, 1),
(29, 23, 1),
(29, 24, 1),
(29, 25, 1),
(29, 26, 1),
(29, 27, 1),
(29, 28, 1),
(29, 29, 1),
(29, 30, 1),
(29, 31, 1),
(29, 32, 1),
(29, 33, 1),
(29, 34, 1),
(29, 35, 1),
(29, 36, 1),
(29, 37, 1),
(29, 38, 1),
(29, 39, 1),
(29, 40, 1),
(29, 41, 1),
(29, 42, 1),
(29, 43, 1),
(29, 44, 1),
(29, 45, 1),
(29, 46, 1),
(29, 47, 1),
(29, 48, 1),
(29, 49, 1),
(29, 50, 1),
(29, 51, 1),
(29, 52, 1),
(29, 53, 1),
(29, 54, 1),
(29, 55, 1),
(29, 56, 1),
(29, 57, 1),
(29, 58, 1),
(29, 59, 1),
(29, 60, 1),
(29, 61, 1),
(29, 62, 1),
(29, 63, 1),
(29, 64, 1),
(30, 1, 1),
(30, 2, 1),
(30, 3, 1),
(30, 4, 1),
(30, 5, 1),
(30, 6, 1),
(30, 7, 1),
(30, 8, 1),
(30, 9, 1),
(30, 10, 1),
(30, 11, 1),
(30, 12, 1),
(30, 13, 1),
(30, 14, 1),
(30, 15, 1),
(30, 16, 1),
(30, 17, 1),
(30, 18, 1),
(30, 19, 1),
(30, 20, 1),
(30, 21, 1),
(30, 22, 1),
(30, 23, 1),
(30, 24, 1),
(30, 25, 1),
(30, 26, 1),
(30, 27, 1),
(30, 28, 1),
(30, 29, 1),
(30, 30, 1),
(30, 31, 1),
(30, 32, 1),
(30, 33, 1),
(30, 34, 1),
(30, 35, 1),
(30, 36, 1),
(30, 37, 1),
(30, 38, 1),
(30, 39, 1),
(30, 40, 1),
(30, 41, 1),
(30, 42, 1),
(30, 43, 1),
(30, 44, 1),
(30, 45, 1),
(30, 46, 1),
(30, 47, 1),
(30, 48, 1),
(30, 49, 1),
(30, 50, 1),
(30, 51, 1),
(30, 52, 1),
(30, 53, 1),
(30, 54, 1),
(30, 55, 1),
(30, 56, 1),
(30, 57, 1),
(30, 58, 1),
(30, 59, 1),
(30, 60, 1),
(30, 61, 1),
(30, 62, 1),
(30, 63, 1),
(30, 64, 1),
(16, 76, 1),
(16, 91, 1),
(16, 71, 1),
(16, 85, 1),
(16, 67, 1),
(16, 77, 1),
(16, 78, 1),
(16, 74, 1),
(16, 73, 1),
(16, 69, 1),
(16, 92, 1),
(16, 90, 1),
(16, 79, 1),
(16, 88, 1),
(16, 72, 1),
(16, 66, 1),
(16, 65, 1),
(18, 76, 1),
(18, 91, 1),
(18, 71, 1),
(18, 85, 1),
(18, 67, 1),
(18, 77, 1),
(18, 78, 1),
(18, 74, 1),
(18, 73, 1),
(18, 69, 1),
(18, 92, 1),
(18, 90, 1),
(18, 79, 1),
(18, 88, 1),
(18, 72, 1),
(18, 66, 1),
(18, 65, 1),
(11, 76, 1),
(11, 91, 1),
(11, 71, 1),
(11, 85, 1),
(11, 67, 1),
(11, 77, 1),
(11, 78, 1),
(11, 74, 1),
(11, 73, 1),
(11, 69, 1),
(11, 92, 1),
(11, 90, 1),
(11, 79, 1),
(11, 88, 1),
(11, 72, 1),
(11, 66, 1),
(11, 65, 1),
(12, 76, 2),
(12, 91, 2),
(12, 71, 2),
(12, 85, 2),
(12, 67, 2),
(12, 77, 2),
(12, 78, 2),
(12, 74, 2),
(12, 73, 2),
(12, 69, 2),
(12, 92, 2),
(12, 90, 2),
(12, 79, 2),
(12, 88, 2),
(12, 72, 2),
(12, 66, 2),
(12, 65, 2),
(20, 76, 1),
(20, 91, 1),
(20, 71, 1),
(20, 85, 1),
(20, 67, 1),
(20, 77, 1),
(20, 78, 1),
(20, 74, 1),
(20, 73, 1),
(20, 69, 1),
(20, 92, 1),
(20, 90, 1),
(20, 79, 1),
(20, 88, 1),
(20, 72, 1),
(20, 66, 1),
(20, 65, 1),
(17, 76, 1),
(17, 91, 1),
(17, 71, 1),
(17, 85, 1),
(17, 67, 1),
(17, 77, 1),
(17, 78, 1),
(17, 74, 1),
(17, 73, 1),
(17, 69, 1),
(17, 92, 1),
(17, 90, 1),
(17, 79, 1),
(17, 88, 1),
(17, 72, 1),
(17, 66, 1),
(17, 65, 1),
(15, 76, 1),
(15, 91, 1),
(15, 71, 1),
(15, 85, 1),
(15, 67, 1),
(15, 77, 1),
(15, 78, 1),
(15, 74, 1),
(15, 73, 1),
(15, 69, 1),
(15, 92, 1),
(15, 90, 1),
(15, 79, 1),
(15, 88, 1),
(15, 72, 1),
(15, 66, 1),
(15, 65, 1),
(13, 76, 1),
(13, 91, 1),
(13, 71, 1),
(13, 85, 1),
(13, 67, 1),
(13, 77, 1),
(13, 78, 1),
(13, 74, 1),
(13, 73, 1),
(13, 69, 1),
(13, 92, 1),
(13, 90, 1),
(13, 79, 1),
(13, 88, 1),
(13, 72, 1),
(13, 66, 1),
(13, 65, 1),
(14, 76, 2),
(14, 91, 2),
(14, 71, 2),
(14, 85, 2),
(14, 67, 2),
(14, 77, 2),
(14, 78, 2),
(14, 74, 2),
(14, 73, 2),
(14, 69, 2),
(14, 92, 2),
(14, 90, 2),
(14, 79, 2),
(14, 88, 2),
(14, 72, 2),
(14, 66, 2),
(14, 65, 2),
(19, 76, 1),
(19, 91, 1),
(19, 71, 1),
(19, 85, 1),
(19, 67, 1),
(19, 77, 1),
(19, 78, 1),
(19, 74, 1),
(19, 73, 1),
(19, 69, 1),
(19, 92, 1),
(19, 90, 1),
(19, 79, 1),
(19, 88, 1),
(19, 72, 1),
(19, 66, 1),
(19, 65, 1),
(30, 76, 1),
(30, 91, 1),
(30, 71, 1),
(30, 85, 1),
(30, 67, 1),
(30, 77, 1),
(30, 78, 1),
(30, 74, 1),
(30, 73, 1),
(30, 69, 1),
(30, 92, 1),
(30, 90, 1),
(30, 79, 1),
(30, 88, 1),
(30, 72, 1),
(30, 66, 1),
(30, 65, 1),
(28, 76, 1),
(28, 91, 1),
(28, 71, 1),
(28, 85, 1),
(28, 67, 1),
(28, 77, 1),
(28, 78, 1),
(28, 74, 1),
(28, 73, 1),
(28, 69, 1),
(28, 92, 1),
(28, 90, 1),
(28, 79, 1),
(28, 88, 1),
(28, 72, 1),
(28, 66, 1),
(28, 65, 1),
(29, 76, 1),
(29, 91, 1),
(29, 71, 1),
(29, 85, 1),
(29, 67, 1),
(29, 77, 1),
(29, 78, 1),
(29, 74, 1),
(29, 73, 1),
(29, 69, 1),
(29, 92, 1),
(29, 90, 1),
(29, 79, 1),
(29, 88, 1),
(29, 72, 1),
(29, 66, 1),
(29, 65, 1),
(22, 76, 1),
(22, 91, 1),
(22, 71, 1),
(22, 85, 1),
(22, 67, 1),
(22, 77, 1),
(22, 78, 1),
(22, 74, 1),
(22, 73, 1),
(22, 69, 1),
(22, 92, 1),
(22, 90, 1),
(22, 79, 1),
(22, 88, 1),
(22, 72, 1),
(22, 66, 1),
(22, 65, 1),
(23, 76, 2),
(23, 91, 2),
(23, 71, 2),
(23, 85, 2),
(23, 67, 2),
(23, 77, 2),
(23, 78, 2),
(23, 74, 2),
(23, 73, 2),
(23, 69, 2),
(23, 92, 2),
(23, 90, 2),
(23, 79, 2),
(23, 88, 2),
(23, 72, 2),
(23, 66, 2),
(23, 65, 2),
(24, 76, 1),
(24, 91, 1),
(24, 71, 1),
(24, 85, 1),
(24, 67, 1),
(24, 77, 1),
(24, 78, 1),
(24, 74, 1),
(24, 73, 1),
(24, 69, 1),
(24, 92, 1),
(24, 90, 1),
(24, 79, 1),
(24, 88, 1),
(24, 72, 1),
(24, 66, 1),
(24, 65, 1),
(25, 76, 2),
(25, 91, 2),
(25, 71, 2),
(25, 85, 2),
(25, 67, 2),
(25, 77, 2),
(25, 78, 2),
(25, 74, 2),
(25, 73, 2),
(25, 69, 2),
(25, 92, 2),
(25, 90, 2),
(25, 79, 2),
(25, 88, 2),
(25, 72, 2),
(25, 66, 2),
(25, 65, 2),
(26, 76, 3),
(26, 91, 3),
(26, 71, 3),
(26, 85, 3),
(26, 67, 3),
(26, 77, 3),
(26, 78, 3),
(26, 74, 3),
(26, 73, 3),
(26, 69, 3),
(26, 92, 3),
(26, 90, 3),
(26, 79, 3),
(26, 88, 3),
(26, 72, 3),
(26, 66, 3),
(26, 65, 3),
(27, 76, 4),
(27, 91, 4),
(27, 71, 4),
(27, 85, 4),
(27, 67, 4),
(27, 77, 4),
(27, 78, 4),
(27, 74, 4),
(27, 73, 4),
(27, 69, 4),
(27, 92, 4),
(27, 90, 4),
(27, 79, 4),
(27, 88, 4),
(27, 72, 4),
(27, 66, 4),
(27, 65, 4),
(16, 94, 1),
(18, 94, 1),
(11, 94, 1),
(12, 94, 2),
(20, 94, 1),
(17, 94, 1),
(15, 94, 1),
(13, 94, 1),
(14, 94, 2),
(19, 94, 1),
(30, 94, 1),
(28, 94, 1),
(29, 94, 1),
(22, 94, 1),
(23, 94, 2),
(24, 94, 1),
(25, 94, 2),
(26, 94, 3),
(27, 94, 4),
(31, 24, 2),
(31, 25, 2),
(31, 26, 2),
(31, 27, 2),
(31, 28, 2),
(31, 29, 2),
(31, 31, 1),
(31, 32, 2),
(31, 33, 2),
(31, 34, 2),
(31, 35, 2),
(31, 36, 2),
(31, 37, 2),
(31, 38, 2),
(31, 39, 1),
(31, 40, 1),
(31, 41, 1),
(31, 42, 1),
(31, 43, 1),
(31, 49, 1),
(31, 50, 1),
(31, 51, 1),
(31, 54, 1),
(31, 55, 1),
(31, 56, 1),
(31, 57, 1),
(31, 58, 1),
(31, 59, 1),
(31, 60, 1),
(31, 62, 1),
(31, 63, 1),
(31, 64, 1),
(31, 76, 1),
(31, 91, 1),
(31, 71, 1),
(31, 85, 1),
(31, 67, 1),
(31, 77, 1),
(31, 78, 1),
(31, 74, 1),
(31, 73, 1),
(31, 69, 1),
(31, 92, 1),
(31, 90, 1),
(31, 79, 1),
(31, 88, 1),
(31, 72, 1),
(31, 66, 1),
(31, 65, 1),
(31, 94, 1),
(34, 1, 1),
(34, 4, 1),
(34, 5, 1),
(34, 6, 1),
(34, 7, 1),
(34, 8, 1),
(34, 9, 1),
(34, 10, 1),
(34, 11, 1),
(34, 12, 1),
(34, 13, 1),
(34, 19, 1),
(34, 20, 1),
(34, 21, 1),
(34, 22, 1),
(34, 23, 1),
(34, 24, 1),
(34, 25, 1),
(34, 26, 1),
(34, 27, 1),
(34, 28, 1),
(34, 29, 1),
(34, 31, 1),
(34, 32, 1),
(34, 33, 1),
(34, 34, 1),
(34, 35, 1),
(34, 36, 1),
(34, 37, 1),
(34, 38, 1),
(34, 39, 1),
(34, 40, 1),
(34, 41, 1),
(34, 42, 1),
(34, 43, 1),
(34, 49, 1),
(34, 50, 1),
(34, 51, 1),
(34, 54, 1),
(34, 55, 1),
(34, 56, 1),
(34, 57, 1),
(34, 58, 1),
(34, 59, 1),
(34, 60, 1),
(34, 62, 1),
(34, 63, 1),
(34, 64, 1),
(34, 76, 1),
(34, 91, 1),
(34, 71, 1),
(34, 85, 1),
(34, 67, 1),
(34, 77, 1),
(34, 78, 1),
(34, 74, 1),
(34, 73, 1),
(34, 69, 1),
(34, 92, 1),
(34, 90, 1),
(34, 79, 1),
(34, 88, 1),
(34, 72, 1),
(34, 66, 1),
(34, 65, 1),
(34, 94, 1),
(35, 1, 2),
(35, 4, 3),
(35, 5, 3),
(35, 6, 3),
(35, 7, 3),
(35, 8, 3),
(35, 9, 3),
(35, 10, 3),
(35, 11, 3),
(35, 12, 3),
(35, 13, 2),
(35, 31, 2),
(35, 76, 2),
(35, 91, 2),
(35, 71, 2),
(35, 85, 2),
(35, 67, 2),
(35, 77, 2),
(35, 78, 2),
(35, 74, 2),
(35, 73, 2),
(35, 69, 2),
(35, 92, 2),
(35, 90, 2),
(35, 79, 2),
(35, 88, 2),
(35, 72, 2),
(35, 66, 2),
(35, 65, 2),
(16, 95, 1),
(18, 95, 1),
(34, 95, 1),
(11, 95, 1),
(12, 95, 2),
(31, 95, 1),
(20, 95, 1),
(17, 95, 1),
(15, 95, 1),
(13, 95, 1),
(14, 95, 2),
(19, 95, 1),
(30, 95, 1),
(28, 95, 1),
(29, 95, 1),
(22, 95, 1),
(23, 95, 2),
(24, 95, 1),
(25, 95, 2),
(26, 95, 3),
(27, 95, 4),
(16, 96, 1),
(18, 96, 1),
(34, 96, 1),
(11, 96, 1),
(12, 96, 2),
(31, 96, 1),
(20, 96, 1),
(17, 96, 1),
(15, 96, 1),
(13, 96, 1),
(14, 96, 2),
(19, 96, 1),
(30, 96, 1),
(28, 96, 1),
(29, 96, 1),
(22, 96, 1),
(23, 96, 2),
(24, 96, 1),
(25, 96, 2),
(26, 96, 3),
(27, 96, 4),
(16, 97, 1),
(18, 97, 1),
(34, 97, 1),
(11, 97, 1),
(12, 97, 2),
(31, 97, 1),
(20, 97, 1),
(17, 97, 1),
(15, 97, 1),
(13, 97, 1),
(14, 97, 2),
(19, 97, 1),
(30, 97, 1),
(28, 97, 1),
(29, 97, 1),
(22, 97, 1),
(23, 97, 2),
(24, 97, 1),
(25, 97, 2),
(26, 97, 3),
(27, 97, 4);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_vi_comment`
--

CREATE TABLE `nv4_vi_comment` (
  `cid` mediumint(8) UNSIGNED NOT NULL,
  `module` varchar(55) NOT NULL,
  `area` int(11) NOT NULL DEFAULT 0,
  `id` mediumint(8) UNSIGNED NOT NULL DEFAULT 0,
  `pid` mediumint(8) UNSIGNED NOT NULL DEFAULT 0,
  `content` text NOT NULL,
  `attach` varchar(255) NOT NULL DEFAULT '',
  `post_time` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `userid` mediumint(8) UNSIGNED NOT NULL DEFAULT 0,
  `post_name` varchar(100) NOT NULL,
  `post_email` varchar(100) NOT NULL,
  `post_ip` varchar(39) NOT NULL DEFAULT '',
  `status` tinyint(1) UNSIGNED NOT NULL DEFAULT 0,
  `likes` mediumint(9) NOT NULL DEFAULT 0,
  `dislikes` mediumint(9) NOT NULL DEFAULT 0
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_vi_contact_department`
--

CREATE TABLE `nv4_vi_contact_department` (
  `id` smallint(5) UNSIGNED NOT NULL,
  `full_name` varchar(250) NOT NULL,
  `alias` varchar(250) NOT NULL,
  `image` varchar(255) NOT NULL DEFAULT '',
  `phone` varchar(255) NOT NULL,
  `fax` varchar(255) NOT NULL,
  `email` varchar(100) NOT NULL,
  `address` varchar(255) NOT NULL,
  `note` text NOT NULL,
  `others` text NOT NULL,
  `cats` text NOT NULL,
  `admins` text NOT NULL,
  `act` tinyint(1) UNSIGNED NOT NULL DEFAULT 0,
  `weight` smallint(5) NOT NULL,
  `is_default` tinyint(1) UNSIGNED NOT NULL DEFAULT 0
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `nv4_vi_contact_department`
--

INSERT INTO `nv4_vi_contact_department` (`id`, `full_name`, `alias`, `image`, `phone`, `fax`, `email`, `address`, `note`, `others`, `cats`, `admins`, `act`, `weight`, `is_default`) VALUES
(1, 'Phòng Chăm sóc khách hàng', 'Cham-soc-khach-hang', '', '0976370125', '0123456789', 'laptopvn@gmail.com', '', '<p>Bộ phận tiếp nhận và giải quyết các yêu cầu, đề nghị, ý kiến liên quan đến hoạt động chính của doanh nghiệp</p>', '{\"viber\":\"myViber\",\"skype\":\"mySkype\",\"yahoo\":\"myYahoo\"}', 'Tư vấn|Khiếu nại, phản ánh|Đề nghị hợp tác', '1/1/1/0', 1, 1, 1),
(2, 'Phòng Kỹ thuật', 'Ky-thuat', '', '(08) 38.000.002[+84838000002]', '08 38.000.003', 'technical@mysite.com', '', 'Bộ phận tiếp nhận và giải quyết các câu hỏi liên quan đến kỹ thuật', '{\"viber\":\"myViber2\",\"skype\":\"mySkype2\",\"yahoo\":\"myYahoo2\"}', 'Thông báo lỗi|Góp ý cải tiến', '1/1/1/0;', 1, 2, 0);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_vi_contact_reply`
--

CREATE TABLE `nv4_vi_contact_reply` (
  `rid` mediumint(8) UNSIGNED NOT NULL,
  `id` mediumint(8) UNSIGNED NOT NULL DEFAULT 0,
  `reply_content` text DEFAULT NULL,
  `reply_time` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `reply_aid` mediumint(8) UNSIGNED NOT NULL DEFAULT 0
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_vi_contact_send`
--

CREATE TABLE `nv4_vi_contact_send` (
  `id` mediumint(8) UNSIGNED NOT NULL,
  `cid` smallint(5) UNSIGNED NOT NULL DEFAULT 0,
  `cat` varchar(255) NOT NULL,
  `title` varchar(255) NOT NULL,
  `content` text NOT NULL,
  `send_time` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `sender_id` mediumint(8) UNSIGNED NOT NULL DEFAULT 0,
  `sender_name` varchar(100) NOT NULL,
  `sender_address` varchar(250) NOT NULL,
  `sender_email` varchar(100) NOT NULL,
  `sender_phone` varchar(20) DEFAULT '',
  `sender_ip` varchar(39) NOT NULL DEFAULT '',
  `is_read` tinyint(1) UNSIGNED NOT NULL DEFAULT 0,
  `is_reply` tinyint(1) UNSIGNED NOT NULL DEFAULT 0,
  `is_processed` tinyint(1) UNSIGNED NOT NULL DEFAULT 0,
  `processed_by` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `processed_time` int(11) UNSIGNED NOT NULL DEFAULT 0
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_vi_contact_supporter`
--

CREATE TABLE `nv4_vi_contact_supporter` (
  `id` smallint(5) UNSIGNED NOT NULL,
  `departmentid` smallint(5) UNSIGNED NOT NULL,
  `full_name` varchar(255) NOT NULL,
  `image` varchar(255) NOT NULL DEFAULT '',
  `phone` varchar(255) NOT NULL,
  `email` varchar(100) NOT NULL,
  `others` text NOT NULL,
  `act` tinyint(1) UNSIGNED NOT NULL DEFAULT 1,
  `weight` smallint(5) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_vi_freecontent_blocks`
--

CREATE TABLE `nv4_vi_freecontent_blocks` (
  `bid` mediumint(8) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL DEFAULT '',
  `description` mediumtext NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `nv4_vi_freecontent_blocks`
--

INSERT INTO `nv4_vi_freecontent_blocks` (`bid`, `title`, `description`) VALUES
(1, 'Sản phẩm', 'Sản phẩm của công ty cổ phần phát triển nguồn mở Việt Nam - VINADES.,JSC');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_vi_freecontent_rows`
--

CREATE TABLE `nv4_vi_freecontent_rows` (
  `id` mediumint(8) UNSIGNED NOT NULL,
  `bid` mediumint(8) UNSIGNED NOT NULL DEFAULT 0,
  `title` varchar(255) NOT NULL DEFAULT '',
  `description` mediumtext NOT NULL,
  `link` varchar(255) NOT NULL DEFAULT '',
  `target` varchar(10) NOT NULL DEFAULT '' COMMENT '_blank|_self|_parent|_top',
  `image` varchar(255) NOT NULL DEFAULT '',
  `start_time` int(11) NOT NULL DEFAULT 0,
  `end_time` int(11) NOT NULL DEFAULT 0,
  `status` tinyint(1) UNSIGNED NOT NULL DEFAULT 0 COMMENT '0: In-Active, 1: Active, 2: Expired'
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `nv4_vi_freecontent_rows`
--

INSERT INTO `nv4_vi_freecontent_rows` (`id`, `bid`, `title`, `description`, `link`, `target`, `image`, `start_time`, `end_time`, `status`) VALUES
(1, 1, 'Hệ quản trị nội dung NukeViet', '<ul>\n	<li>Giải thưởng Nhân tài đất Việt 2011, 10.000+ website đang sử dụng</li>\n	<li>Được Bộ GD&amp;ĐT khuyến khích sử dụng trong các cơ sở giáo dục</li>\n	<li>Bộ TT&amp;TT quy định ưu tiên sử dụng trong cơ quan nhà nước</li>\n</ul>', 'https://vinades.vn/vi/san-pham/nukeviet/', '_blank', 'cms.jpg', 1795017340, 0, 1),
(2, 1, 'Cổng thông tin doanh nghiệp', '<ul>\n	<li>Tích hợp bán hàng trực tuyến</li>\n	<li>Tích hợp các nghiệp vụ quản lý (quản lý khách hàng, quản lý nhân sự, quản lý tài liệu)</li>\n</ul>', 'https://vinades.vn/vi/san-pham/Cong-thong-tin-doanh-nghiep-NukeViet-portal/', '_blank', 'portal.jpg', 1795017340, 0, 1),
(3, 1, 'Cổng thông tin Phòng giáo dục, Sở giáo dục', '<ul>\n	<li>Tích hợp chung website hàng trăm trường</li>\n	<li>Tích hợp các ứng dụng trực tuyến (Tra điểm SMS, Tra cứu văn bằng, Học bạ điện tử ...)</li>\n</ul>', 'https://vinades.vn/vi/san-pham/Cong-thong-tin-giao-duc-NukeViet-Edugate/', '_blank', 'edugate.jpg', 1795017340, 0, 1),
(4, 1, 'Tòa soạn báo điện tử chuyên nghiệp', '<ul>\n	<li>Bảo mật đa tầng, phân quyền linh hoạt</li>\n	<li>Hệ thống bóc tin tự động, đăng bài tự động, cùng nhiều chức năng tiên tiến khác...</li>\n</ul>', 'https://vinades.vn/vi/san-pham/Toa-soan-bao-dien-tu/', '_blank', 'toa-soan-dien-tu.jpg', 1795017340, 0, 1),
(5, 1, 'Giải pháp bán hàng trực tuyến', '<ul><li>Tích hợp các tính năng cơ bản bán hàng trực tuyến</li><li>Tích hợp với các cổng thanh toán, ví điện tử trên toàn quốc</li></ul>', 'https://vinades.vn', '_blank', 'shop.jpg', 1795017340, 0, 1);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_vi_menu`
--

CREATE TABLE `nv4_vi_menu` (
  `id` smallint(5) UNSIGNED NOT NULL,
  `title` varchar(50) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `nv4_vi_menu`
--

INSERT INTO `nv4_vi_menu` (`id`, `title`) VALUES
(2, 'Top menu');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_vi_menu_rows`
--

CREATE TABLE `nv4_vi_menu_rows` (
  `id` mediumint(5) NOT NULL,
  `parentid` mediumint(5) UNSIGNED NOT NULL,
  `mid` smallint(5) NOT NULL DEFAULT 0,
  `title` varchar(255) NOT NULL,
  `link` text NOT NULL,
  `icon` varchar(255) DEFAULT '',
  `image` varchar(255) DEFAULT '',
  `note` varchar(255) DEFAULT '',
  `weight` int(11) NOT NULL,
  `sort` int(11) NOT NULL DEFAULT 0,
  `lev` int(11) NOT NULL DEFAULT 0,
  `subitem` text DEFAULT NULL,
  `groups_view` varchar(255) DEFAULT '',
  `module_name` varchar(255) DEFAULT '',
  `op` varchar(255) DEFAULT '',
  `target` tinyint(4) DEFAULT 0,
  `css` varchar(255) DEFAULT '',
  `active_type` tinyint(1) UNSIGNED NOT NULL DEFAULT 0,
  `status` tinyint(1) UNSIGNED NOT NULL DEFAULT 0
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `nv4_vi_menu_rows`
--

INSERT INTO `nv4_vi_menu_rows` (`id`, `parentid`, `mid`, `title`, `link`, `icon`, `image`, `note`, `weight`, `sort`, `lev`, `subitem`, `groups_view`, `module_name`, `op`, `target`, `css`, `active_type`, `status`) VALUES
(401, 0, 2, 'Giỏ hàng', 'http://localhost/LaptopStore/LaptopStore/vi/shops/cart/', '', '', '', 8, 8, 0, '', '6', 'shops', 'cart', 1, '', 0, 0),
(396, 0, 2, 'Sản phẩm', '/LaptopStore/LaptopStore/index.php?language=vi&nv=shops', '', '', '', 2, 2, 0, '', '6', 'shops', '', 1, '', 1, 1),
(395, 0, 2, 'Xác thực hai bước', '/LaptopStore/LaptopStore/index.php?language=vi&nv=two-step-verification', '', '', '', 19, 19, 0, '', '6', 'two-step-verification', '', 1, '', 1, 0),
(394, 0, 2, 'Giới thiệu sản phẩm', '/LaptopStore/LaptopStore/index.php?language=vi&nv=freecontent', '', '', '', 18, 18, 0, '', '6', 'freecontent', '', 1, '', 1, 0),
(393, 0, 2, 'Điều khoản sử dụng', '/LaptopStore/LaptopStore/index.php?language=vi&nv=siteterms', '', '', '', 17, 17, 0, '', '6', 'siteterms', '', 1, '', 1, 0),
(392, 0, 2, 'Page', '/LaptopStore/LaptopStore/index.php?language=vi&nv=page', '', '', '', 16, 16, 0, '', '6', 'page', '', 1, '', 1, 0),
(391, 0, 2, 'RSS-feeds', '/LaptopStore/LaptopStore/index.php?language=vi&nv=feeds', '', '', '', 15, 15, 0, '', '6', 'feeds', '', 1, '', 1, 0),
(390, 0, 2, 'Tìm kiếm', '/LaptopStore/LaptopStore/index.php?language=vi&nv=seek', '', '', '', 14, 14, 0, '', '6', 'seek', '', 1, '', 1, 0),
(389, 0, 2, 'Quảng cáo', '/LaptopStore/LaptopStore/index.php?language=vi&nv=banners', '', '', '', 13, 13, 0, '', '6', 'banners', '', 1, '', 1, 0),
(388, 0, 2, 'Thăm dò ý kiến', '/LaptopStore/LaptopStore/index.php?language=vi&nv=voting', '', '', '', 12, 12, 0, '', '6', 'voting', '', 1, '', 1, 0),
(387, 0, 2, 'Thống kê', '/LaptopStore/LaptopStore/index.php?language=vi&nv=statistics', '', '', '', 11, 11, 0, '', '6', 'statistics', '', 1, '', 1, 0),
(386, 0, 2, 'Liên hệ', '/LaptopStore/LaptopStore/index.php?language=vi&nv=contact', '', '', '', 7, 7, 0, '', '6', 'contact', '', 1, '', 1, 1),
(385, 0, 2, 'Thành viên', '/LaptopStore/LaptopStore/index.php?language=vi&nv=users', '', '', '', 10, 10, 0, '', '6', 'users', '', 1, '', 1, 0),
(384, 0, 2, 'Tin Tức', '/LaptopStore/LaptopStore/index.php?language=vi&nv=news', '', '', '', 9, 9, 0, '', '6', 'news', '', 1, '', 1, 0),
(383, 0, 2, 'Giới thiệu', '/LaptopStore/LaptopStore/index.php?language=vi&nv=about', '', '', '', 1, 1, 0, '', '6', 'about', '', 1, '', 1, 1),
(397, 0, 2, 'Dự toán trả góp', '/LaptopStore/LaptopStore/index.php?language=vi&nv=tragop', '', '', '', 5, 5, 0, '', '6', 'tragop', '', 1, '', 1, 1),
(398, 0, 2, 'Tư vấn mua hàng', '/LaptopStore/LaptopStore/index.php?language=vi&nv=tuvan', '', '', '', 3, 3, 0, '', '6', 'tuvan', '', 1, '', 1, 1),
(399, 0, 2, 'Bảo Hành', '/LaptopStore/LaptopStore/index.php?language=vi&nv=baohanh', '', '', '', 6, 6, 0, '', '6', 'baohanh', '', 1, '', 1, 1),
(400, 0, 2, 'So sánh laptop', '/LaptopStore/LaptopStore/index.php?language=vi&nv=sosanh', '', '', '', 4, 4, 0, '', '6', 'sosanh', '', 1, '', 1, 1);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_vi_modblocks`
--

CREATE TABLE `nv4_vi_modblocks` (
  `module_name` varchar(50) NOT NULL COMMENT 'Tên module',
  `tag` varchar(100) NOT NULL COMMENT 'Tag của khối block',
  `ini_tag` varchar(160) NOT NULL COMMENT 'Tag tương đương trong config ini',
  `title` varchar(250) NOT NULL DEFAULT '' COMMENT 'Tên gọi nếu có'
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Vị trí block tùy chỉnh theo từng module';

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_vi_modfuncs`
--

CREATE TABLE `nv4_vi_modfuncs` (
  `func_id` mediumint(8) UNSIGNED NOT NULL,
  `func_name` varchar(55) NOT NULL,
  `alias` varchar(55) NOT NULL DEFAULT '',
  `func_custom_name` varchar(255) NOT NULL,
  `func_site_title` varchar(255) NOT NULL DEFAULT '',
  `in_module` varchar(50) NOT NULL,
  `show_func` tinyint(4) NOT NULL DEFAULT 0,
  `in_submenu` tinyint(1) UNSIGNED NOT NULL DEFAULT 0,
  `subweight` smallint(2) UNSIGNED NOT NULL DEFAULT 1,
  `setting` varchar(255) NOT NULL DEFAULT ''
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `nv4_vi_modfuncs`
--

INSERT INTO `nv4_vi_modfuncs` (`func_id`, `func_name`, `alias`, `func_custom_name`, `func_site_title`, `in_module`, `show_func`, `in_submenu`, `subweight`, `setting`) VALUES
(1, 'main', 'main', 'Main', '', 'about', 1, 0, 1, ''),
(2, 'sitemap', 'sitemap', 'Sitemap', '', 'about', 0, 0, 0, ''),
(3, 'rss', 'rss', 'Rss', '', 'about', 0, 0, 0, ''),
(4, 'main', 'main', 'Main', '', 'news', 1, 0, 1, ''),
(5, 'viewcat', 'viewcat', 'Viewcat', '', 'news', 1, 0, 2, ''),
(6, 'topic', 'topic', 'Topic', '', 'news', 1, 0, 3, ''),
(7, 'content', 'content', 'Content', '', 'news', 1, 1, 4, ''),
(8, 'detail', 'detail', 'Detail', '', 'news', 1, 0, 5, ''),
(9, 'tag', 'tag', 'Tag', '', 'news', 1, 0, 6, ''),
(10, 'rss', 'rss', 'Rss', '', 'news', 1, 1, 7, ''),
(11, 'search', 'search', 'Search', '', 'news', 1, 1, 8, ''),
(12, 'groups', 'groups', 'Groups', '', 'news', 1, 0, 9, ''),
(13, 'author', 'author', 'Author', '', 'news', 1, 0, 10, ''),
(14, 'sitemap', 'sitemap', 'Sitemap', '', 'news', 0, 0, 0, ''),
(15, 'print', 'print', 'Print', '', 'news', 0, 0, 0, ''),
(16, 'rating', 'rating', 'Rating', '', 'news', 0, 0, 0, ''),
(17, 'savefile', 'savefile', 'Savefile', '', 'news', 0, 0, 0, ''),
(18, 'sendmail', 'sendmail', 'Sendmail', '', 'news', 0, 0, 0, ''),
(19, 'main', 'main', 'Main', '', 'users', 1, 0, 1, ''),
(20, 'login', 'login', 'Đăng nhập', '', 'users', 1, 1, 2, ''),
(21, 'register', 'register', 'Đăng ký', '', 'users', 1, 1, 3, ''),
(22, 'lostpass', 'lostpass', 'Khôi phục mật khẩu', '', 'users', 1, 1, 4, ''),
(23, 'active', 'active', 'Kích hoạt tài khoản', '', 'users', 1, 0, 5, ''),
(24, 'lostactivelink', 'lostactivelink', 'Lostactivelink', '', 'users', 1, 0, 6, ''),
(25, 'editinfo', 'editinfo', 'Thiết lập tài khoản', '', 'users', 1, 1, 7, ''),
(26, 'memberlist', 'memberlist', 'Danh sách thành viên', '', 'users', 1, 1, 8, ''),
(27, 'groups', 'groups', 'Quản lý nhóm', '', 'users', 1, 1, 9, ''),
(28, 'avatar', 'avatar', 'Avatar', '', 'users', 1, 0, 10, ''),
(29, 'logout', 'logout', 'Thoát', '', 'users', 1, 1, 11, ''),
(30, 'oauth', 'oauth', 'Oauth', '', 'users', 0, 0, 0, ''),
(31, 'main', 'main', 'Main', '', 'contact', 1, 0, 1, ''),
(32, 'main', 'main', 'Main', '', 'statistics', 1, 0, 1, ''),
(33, 'allreferers', 'allreferers', 'Theo đường dẫn đến site', '', 'statistics', 1, 1, 2, ''),
(34, 'allcountries', 'allcountries', 'Theo quốc gia', '', 'statistics', 1, 1, 3, ''),
(35, 'allbrowsers', 'allbrowsers', 'Theo trình duyệt', '', 'statistics', 1, 1, 4, ''),
(36, 'allos', 'allos', 'Theo hệ điều hành', '', 'statistics', 1, 1, 5, ''),
(37, 'allbots', 'allbots', 'Theo máy chủ tìm kiếm', '', 'statistics', 1, 1, 6, ''),
(38, 'referer', 'referer', 'Đường dẫn đến site theo tháng', '', 'statistics', 1, 0, 7, ''),
(39, 'main', 'main', 'Main', '', 'voting', 1, 0, 1, ''),
(40, 'main', 'main', 'Main', '', 'banners', 1, 0, 1, ''),
(41, 'addads', 'addads', 'Addads', '', 'banners', 1, 0, 2, ''),
(42, 'clientinfo', 'clientinfo', 'Clientinfo', '', 'banners', 1, 0, 3, ''),
(43, 'stats', 'stats', 'Stats', '', 'banners', 1, 0, 4, ''),
(44, 'cledit', 'cledit', 'Cledit', '', 'banners', 0, 0, 0, ''),
(45, 'click', 'click', 'Click', '', 'banners', 0, 0, 0, ''),
(46, 'clinfo', 'clinfo', 'Clinfo', '', 'banners', 0, 0, 0, ''),
(47, 'logininfo', 'logininfo', 'Logininfo', '', 'banners', 0, 0, 0, ''),
(48, 'viewmap', 'viewmap', 'Viewmap', '', 'banners', 0, 0, 0, ''),
(49, 'main', 'main', 'Main', '', 'seek', 1, 0, 1, ''),
(50, 'main', 'main', 'Main', '', 'feeds', 1, 0, 1, ''),
(51, 'main', 'main', 'Main', '', 'page', 1, 0, 1, ''),
(52, 'sitemap', 'sitemap', 'Sitemap', '', 'page', 0, 0, 0, ''),
(53, 'rss', 'rss', 'Rss', '', 'page', 0, 0, 0, ''),
(54, 'main', 'main', 'Main', '', 'comment', 1, 0, 1, ''),
(55, 'post', 'post', 'Post', '', 'comment', 1, 0, 2, ''),
(56, 'like', 'like', 'Like', '', 'comment', 1, 0, 3, ''),
(57, 'delete', 'delete', 'Delete', '', 'comment', 1, 0, 4, ''),
(58, 'down', 'down', 'Down', '', 'comment', 1, 0, 5, ''),
(59, 'main', 'main', 'Main', '', 'siteterms', 1, 0, 1, ''),
(60, 'rss', 'rss', 'Rss', '', 'siteterms', 1, 0, 2, ''),
(61, 'sitemap', 'sitemap', 'Sitemap', '', 'siteterms', 0, 0, 0, ''),
(62, 'main', 'main', 'Main', '', 'two-step-verification', 1, 0, 1, ''),
(63, 'confirm', 'confirm', 'Confirm', '', 'two-step-verification', 1, 0, 2, ''),
(64, 'setup', 'setup', 'Setup', '', 'two-step-verification', 1, 0, 3, ''),
(65, 'ajax', 'ajax', 'Ajax', '', 'shops', 1, 0, 17, ''),
(66, 'blockcat', 'blockcat', 'Blockcat', '', 'shops', 1, 0, 16, ''),
(67, 'cart', 'cart', 'Cart', '', 'shops', 1, 0, 5, ''),
(68, 'checkorder', 'checkorder', 'Checkorder', '', 'shops', 0, 0, 0, ''),
(69, 'compare', 'compare', 'Compare', '', 'shops', 1, 0, 10, ''),
(70, 'delhis', 'delhis', 'Delhis', '', 'shops', 0, 0, 0, ''),
(71, 'detail', 'detail', 'Detail', '', 'shops', 1, 0, 3, ''),
(72, 'download', 'download', 'Download', '', 'shops', 1, 0, 15, ''),
(73, 'group', 'group', 'Group', '', 'shops', 1, 0, 9, ''),
(74, 'history', 'history', 'History', '', 'shops', 1, 0, 8, ''),
(75, 'loadcart', 'loadcart', 'Loadcart', '', 'shops', 0, 0, 0, ''),
(76, 'main', 'main', 'Main', '', 'shops', 1, 0, 1, ''),
(77, 'order', 'order', 'Order', '', 'shops', 1, 0, 6, ''),
(78, 'payment', 'payment', 'Payment', '', 'shops', 1, 0, 7, ''),
(79, 'point', 'point', 'Point', '', 'shops', 1, 0, 13, ''),
(80, 'print', 'print', 'Print', '', 'shops', 0, 0, 0, ''),
(81, 'print_pro', 'print_pro', 'Print_pro', '', 'shops', 0, 0, 0, ''),
(82, 'remove', 'remove', 'Remove', '', 'shops', 0, 0, 0, ''),
(83, 'review', 'review', 'Review', '', 'shops', 0, 0, 0, ''),
(84, 'rss', 'rss', 'Rss', '', 'shops', 0, 0, 0, ''),
(85, 'search', 'search', 'Search', '', 'shops', 1, 0, 4, ''),
(86, 'sendmail', 'sendmail', 'Sendmail', '', 'shops', 0, 0, 0, ''),
(87, 'setcart', 'setcart', 'Setcart', '', 'shops', 0, 0, 0, ''),
(88, 'shippingajax', 'shippingajax', 'Shippingajax', '', 'shops', 1, 0, 14, ''),
(89, 'sitemap', 'sitemap', 'Sitemap', '', 'shops', 0, 0, 0, ''),
(90, 'tag', 'tag', 'Tag', '', 'shops', 1, 0, 12, ''),
(91, 'viewcat', 'viewcat', 'Viewcat', '', 'shops', 1, 0, 2, ''),
(92, 'wishlist', 'wishlist', 'Wishlist', '', 'shops', 1, 0, 11, ''),
(93, 'wishlist_update', 'wishlist_update', 'Wishlist_update', '', 'shops', 0, 0, 0, ''),
(94, 'main', 'main', 'Main', '', 'tragop', 1, 0, 1, ''),
(95, 'main', 'main', 'Main', '', 'tuvan', 1, 1, 1, ''),
(96, 'main', 'main', 'Main', '', 'baohanh', 1, 1, 1, ''),
(97, 'main', 'main', 'Main', '', 'sosanh', 1, 1, 1, '');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_vi_modthemes`
--

CREATE TABLE `nv4_vi_modthemes` (
  `func_id` mediumint(8) DEFAULT NULL,
  `layout` varchar(100) DEFAULT NULL,
  `theme` varchar(100) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `nv4_vi_modthemes`
--

INSERT INTO `nv4_vi_modthemes` (`func_id`, `layout`, `theme`) VALUES
(0, 'left-main-right', 'default'),
(0, 'main', 'mobile_default'),
(1, 'left-main', 'default'),
(1, 'main', 'mobile_default'),
(4, 'left-main', 'default'),
(4, 'main', 'mobile_default'),
(5, 'left-main', 'default'),
(5, 'main', 'mobile_default'),
(6, 'left-main', 'default'),
(6, 'main', 'mobile_default'),
(7, 'left-main', 'default'),
(7, 'main', 'mobile_default'),
(8, 'left-main', 'default'),
(8, 'main', 'mobile_default'),
(9, 'left-main', 'default'),
(9, 'main', 'mobile_default'),
(10, 'left-main', 'default'),
(11, 'left-main', 'default'),
(11, 'main', 'mobile_default'),
(12, 'left-main', 'default'),
(12, 'main', 'mobile_default'),
(13, 'left-main', 'default'),
(13, 'main', 'mobile_default'),
(19, 'left-main', 'default'),
(19, 'main', 'mobile_default'),
(20, 'left-main', 'default'),
(20, 'main', 'mobile_default'),
(21, 'left-main', 'default'),
(21, 'main', 'mobile_default'),
(22, 'left-main', 'default'),
(22, 'main', 'mobile_default'),
(23, 'left-main', 'default'),
(23, 'main', 'mobile_default'),
(24, 'left-main', 'default'),
(24, 'main', 'mobile_default'),
(25, 'left-main', 'default'),
(25, 'main', 'mobile_default'),
(26, 'left-main', 'default'),
(26, 'main', 'mobile_default'),
(27, 'left-main', 'default'),
(27, 'main', 'mobile_default'),
(28, 'left-main', 'default'),
(29, 'left-main', 'default'),
(29, 'main', 'mobile_default'),
(31, 'left-main', 'default'),
(31, 'main', 'mobile_default'),
(32, 'left-main', 'default'),
(32, 'main', 'mobile_default'),
(33, 'left-main', 'default'),
(33, 'main', 'mobile_default'),
(34, 'left-main', 'default'),
(34, 'main', 'mobile_default'),
(35, 'left-main', 'default'),
(35, 'main', 'mobile_default'),
(36, 'left-main', 'default'),
(36, 'main', 'mobile_default'),
(37, 'left-main', 'default'),
(37, 'main', 'mobile_default'),
(38, 'left-main', 'default'),
(38, 'main', 'mobile_default'),
(39, 'left-main', 'default'),
(39, 'main', 'mobile_default'),
(40, 'left-main', 'default'),
(40, 'main', 'mobile_default'),
(41, 'left-main', 'default'),
(41, 'main', 'mobile_default'),
(42, 'left-main', 'default'),
(42, 'main', 'mobile_default'),
(43, 'left-main', 'default'),
(43, 'main', 'mobile_default'),
(49, 'left-main', 'default'),
(49, 'main', 'mobile_default'),
(50, 'left-main', 'default'),
(50, 'main', 'mobile_default'),
(51, 'left-main', 'default'),
(51, 'main', 'mobile_default'),
(54, 'left-main', 'default'),
(54, 'main', 'mobile_default'),
(55, 'left-main', 'default'),
(55, 'main', 'mobile_default'),
(56, 'left-main', 'default'),
(56, 'main', 'mobile_default'),
(57, 'left-main', 'default'),
(57, 'main', 'mobile_default'),
(58, 'left-main', 'default'),
(59, 'left-main', 'default'),
(59, 'main', 'mobile_default'),
(60, 'left-main', 'default'),
(60, 'main', 'mobile_default'),
(62, 'left-main', 'default'),
(62, 'main', 'mobile_default'),
(63, 'left-main', 'default'),
(63, 'main', 'mobile_default'),
(64, 'left-main', 'default'),
(64, 'main', 'mobile_default'),
(65, 'left-main', 'default'),
(65, 'main', 'mobile_default'),
(66, 'left-main', 'default'),
(66, 'main', 'mobile_default'),
(67, 'left-main', 'default'),
(67, 'main', 'mobile_default'),
(68, 'left-main-right', 'default'),
(69, 'left-main', 'default'),
(69, 'main', 'mobile_default'),
(70, 'left-main-right', 'default'),
(71, 'left-main', 'default'),
(71, 'main', 'mobile_default'),
(72, 'left-main', 'default'),
(72, 'main', 'mobile_default'),
(73, 'left-main', 'default'),
(73, 'main', 'mobile_default'),
(74, 'left-main', 'default'),
(74, 'main', 'mobile_default'),
(75, 'left-main-right', 'default'),
(76, 'left-main', 'default'),
(76, 'main', 'mobile_default'),
(77, 'left-main', 'default'),
(77, 'main', 'mobile_default'),
(78, 'left-main', 'default'),
(78, 'main', 'mobile_default'),
(79, 'left-main', 'default'),
(79, 'main', 'mobile_default'),
(80, 'left-main-right', 'default'),
(81, 'left-main-right', 'default'),
(82, 'left-main-right', 'default'),
(83, 'left-main-right', 'default'),
(84, 'left-main-right', 'default'),
(85, 'left-main', 'default'),
(85, 'main', 'mobile_default'),
(86, 'left-main-right', 'default'),
(87, 'left-main-right', 'default'),
(88, 'left-main', 'default'),
(88, 'main', 'mobile_default'),
(89, 'left-main-right', 'default'),
(90, 'left-main', 'default'),
(90, 'main', 'mobile_default'),
(91, 'left-main', 'default'),
(91, 'main', 'mobile_default'),
(92, 'left-main', 'default'),
(92, 'main', 'mobile_default'),
(93, 'left-main-right', 'default'),
(94, 'main', 'default'),
(94, 'main', 'mobile_default'),
(95, 'left-main-right', 'default'),
(95, 'main', 'mobile_default'),
(96, 'left-main-right', 'default'),
(97, 'left-main-right', 'default'),
(97, 'main', 'mobile_default');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_vi_modules`
--

CREATE TABLE `nv4_vi_modules` (
  `title` varchar(50) NOT NULL,
  `module_file` varchar(50) NOT NULL DEFAULT '',
  `module_data` varchar(50) NOT NULL DEFAULT '',
  `module_upload` varchar(50) NOT NULL DEFAULT '',
  `module_theme` varchar(50) NOT NULL DEFAULT '',
  `custom_title` varchar(255) NOT NULL,
  `site_title` varchar(255) NOT NULL DEFAULT '',
  `admin_title` varchar(255) NOT NULL DEFAULT '',
  `set_time` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `main_file` tinyint(1) UNSIGNED NOT NULL DEFAULT 0,
  `admin_file` tinyint(1) UNSIGNED NOT NULL DEFAULT 0,
  `theme` varchar(100) DEFAULT '',
  `mobile` varchar(100) DEFAULT '',
  `description` varchar(255) DEFAULT '',
  `keywords` text DEFAULT NULL,
  `groups_view` varchar(255) NOT NULL,
  `weight` tinyint(3) UNSIGNED NOT NULL DEFAULT 1,
  `act` tinyint(1) UNSIGNED NOT NULL DEFAULT 0,
  `admins` varchar(4000) DEFAULT '',
  `rss` tinyint(4) NOT NULL DEFAULT 1,
  `sitemap` tinyint(4) NOT NULL DEFAULT 1
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `nv4_vi_modules`
--

INSERT INTO `nv4_vi_modules` (`title`, `module_file`, `module_data`, `module_upload`, `module_theme`, `custom_title`, `site_title`, `admin_title`, `set_time`, `main_file`, `admin_file`, `theme`, `mobile`, `description`, `keywords`, `groups_view`, `weight`, `act`, `admins`, `rss`, `sitemap`) VALUES
('about', 'page', 'about', 'about', 'page', 'Giới thiệu', '', '', 1795017340, 1, 1, '', '', '', '', '6', 1, 1, '', 1, 1),
('news', 'news', 'news', 'news', 'news', 'Tin Tức', '', '', 1795017340, 1, 1, '', '', '', '', '6', 2, 1, '', 1, 1),
('users', 'users', 'users', 'users', 'users', 'Thành viên', '', 'Tài khoản', 1795017340, 1, 1, '', '', '', '', '6', 3, 1, '', 0, 1),
('contact', 'contact', 'contact', 'contact', 'contact', 'Liên hệ', '', '', 1795017340, 1, 1, '', '', '', '', '6', 4, 1, '', 0, 1),
('statistics', 'statistics', 'statistics', 'statistics', 'statistics', 'Thống kê', '', '', 1795017340, 1, 1, '', '', '', 'online, statistics', '6', 5, 1, '', 0, 1),
('voting', 'voting', 'voting', 'voting', 'voting', 'Thăm dò ý kiến', '', '', 1795017340, 1, 1, '', '', '', '', '6', 6, 1, '', 1, 1),
('banners', 'banners', 'banners', 'banners', 'banners', 'Quảng cáo', '', '', 1795017340, 1, 1, '', '', '', '', '6', 7, 1, '', 0, 1),
('seek', 'seek', 'seek', 'seek', 'seek', 'Tìm kiếm', '', '', 1795017340, 1, 0, '', '', '', '', '6', 8, 1, '', 0, 1),
('menu', 'menu', 'menu', 'menu', 'menu', 'Menu Site', '', '', 1795017340, 0, 1, '', '', '', '', '6', 9, 1, '', 0, 1),
('feeds', 'feeds', 'feeds', 'feeds', 'feeds', 'RSS-feeds', '', '', 1795017340, 1, 1, '', '', '', '', '6', 10, 1, '', 0, 1),
('page', 'page', 'page', 'page', 'page', 'Page', '', '', 1795017340, 1, 1, '', '', '', '', '6', 11, 1, '', 1, 0),
('comment', 'comment', 'comment', 'comment', 'comment', 'Bình luận', '', 'Quản lý bình luận', 1795017340, 0, 1, '', '', '', '', '6', 12, 1, '', 0, 1),
('siteterms', 'page', 'siteterms', 'siteterms', 'page', 'Điều khoản sử dụng', '', '', 1795017340, 1, 1, '', '', '', '', '6', 13, 1, '', 1, 1),
('freecontent', 'freecontent', 'freecontent', 'freecontent', 'freecontent', 'Giới thiệu sản phẩm', '', '', 1795017340, 0, 1, '', '', '', '', '6', 14, 1, '', 0, 1),
('two-step-verification', 'two-step-verification', 'two_step_verification', 'two_step_verification', 'two-step-verification', 'Xác thực hai bước', '', '', 1795017340, 1, 0, '', '', '', '', '6', 15, 1, '', 0, 1),
('shops', 'shops', 'shops', 'shops', 'shops', 'Sản phẩm', 'Danh sách sản phẩm Laptop', 'Quản lý sản phẩm', 1795018154, 1, 1, '', '', '', '', '6', 16, 1, '', 1, 1),
('tragop', 'tragop', 'tragop', 'tragop', 'tragop', 'Dự toán trả góp', '', 'Quản lý trả góp', 1795020902, 1, 1, '', '', '', '', '6', 17, 1, '', 0, 0),
('tuvan', 'tuvan', 'tuvan', 'tuvan', 'tuvan', 'Tư vấn mua hàng', '', 'Tư vấn mua hàng', 1796032837, 1, 1, '', '', '', '', '6', 18, 1, '', 0, 0),
('baohanh', 'baohanh', 'baohanh', 'baohanh', 'baohanh', 'Bảo Hành', '', '', 1796536766, 1, 1, '', '', '', '', '6', 19, 1, '', 1, 1),
('sosanh', 'sosanh', 'sosanh', 'sosanh', 'sosanh', 'So sánh laptop', '', 'So sánh Laptop', 1796536772, 1, 0, '', '', '', '', '6', 20, 1, '', 0, 0);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_vi_news_1`
--

CREATE TABLE `nv4_vi_news_1` (
  `id` int(11) UNSIGNED NOT NULL,
  `catid` smallint(5) UNSIGNED NOT NULL DEFAULT 0,
  `listcatid` varchar(255) NOT NULL DEFAULT '',
  `topicid` smallint(5) UNSIGNED NOT NULL DEFAULT 0,
  `admin_id` mediumint(8) UNSIGNED NOT NULL DEFAULT 0,
  `author` varchar(250) DEFAULT '',
  `sourceid` mediumint(8) NOT NULL DEFAULT 0,
  `addtime` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `edittime` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `status` tinyint(4) NOT NULL DEFAULT 1,
  `weight` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `publtime` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `exptime` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `archive` tinyint(1) UNSIGNED NOT NULL DEFAULT 0,
  `title` varchar(250) NOT NULL DEFAULT '',
  `alias` varchar(250) NOT NULL DEFAULT '',
  `hometext` text NOT NULL,
  `homeimgfile` varchar(255) DEFAULT '',
  `homeimgalt` varchar(255) DEFAULT '',
  `homeimgthumb` tinyint(4) NOT NULL DEFAULT 0,
  `inhome` tinyint(1) UNSIGNED NOT NULL DEFAULT 0,
  `allowed_comm` varchar(255) DEFAULT '',
  `allowed_rating` tinyint(1) UNSIGNED NOT NULL DEFAULT 0,
  `external_link` tinyint(1) UNSIGNED NOT NULL DEFAULT 0,
  `hitstotal` mediumint(8) UNSIGNED NOT NULL DEFAULT 0,
  `hitscm` mediumint(8) UNSIGNED NOT NULL DEFAULT 0,
  `total_rating` int(11) NOT NULL DEFAULT 0,
  `click_rating` int(11) NOT NULL DEFAULT 0
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `nv4_vi_news_1`
--

INSERT INTO `nv4_vi_news_1` (`id`, `catid`, `listcatid`, `topicid`, `admin_id`, `author`, `sourceid`, `addtime`, `edittime`, `status`, `weight`, `publtime`, `exptime`, `archive`, `title`, `alias`, `hometext`, `homeimgfile`, `homeimgalt`, `homeimgthumb`, `inhome`, `allowed_comm`, `allowed_rating`, `external_link`, `hitstotal`, `hitscm`, `total_rating`, `click_rating`) VALUES
(1, 1, '1,5,7', 0, 1, 'LaptopStore', 1, 1274989177, 1275318126, 1, 1, 1274989140, 0, 2, 'LaptopStore khai trương showroom trải nghiệm Laptop Gaming & Văn phòng mới', 'laptopstore-khai-truong-showroom-moi', 'Không gian trải nghiệm hàng trăm mẫu laptop mới nhất từ ASUS, Acer, Dell, Lenovo, HP, MSI và Apple chính thức đi vào hoạt động.', 'laptops/asus-rog-strix-g16.jpg', 'LaptopStore khai trương showroom trải nghiệm Laptop Gaming & Văn phòng mới', 2, 1, '6', 1, 0, 2, 0, 0, 0),
(6, 1, '1,6', 0, 1, 'LaptopStore', 3, 1322685920, 1322686042, 1, 2, 1322685920, 0, 2, 'Top 5 Laptop Gaming bán chạy nhất tháng tại LaptopStore', 'top-5-laptop-gaming-ban-chay-nhat', 'ASUS ROG Strix G16, Acer Nitro 5 Tiger, Lenovo Legion 5 Pro và MSI Katana 15 dẫn đầu doanh số nhờ hiệu năng RTX vượt trội.', 'laptops/acer-nitro-5-tiger.jpg', 'Top 5 Laptop Gaming bán chạy nhất tháng tại LaptopStore', 2, 1, '6', 1, 0, 1, 0, 0, 0),
(7, 1, '1', 0, 1, 'LaptopStore', 4, 1445309676, 1445309676, 1, 3, 1445309520, 0, 2, 'Hướng dẫn chọn mua Laptop theo đúng nhu cầu học tập và đồ họa', 'huong-dan-chon-mua-laptop-theo-nhu-cau', 'Phân biệt nhanh cấu hình CPU Intel Gen 13, AMD Ryzen 7000 và Apple M3 giúp bạn chọn đúng mẫu máy tối ưu chi phí.', 'laptops/lenovo-ideapad-slim-5-14.jpg', 'Hướng dẫn chọn mua Laptop theo đúng nhu cầu học tập và đồ họa', 2, 1, '4', 1, 0, 2, 0, 0, 0),
(9, 1, '1,4', 0, 1, 'LaptopStore', 0, 1445391118, 1445394180, 1, 7, 1445391060, 0, 2, 'Chương trình vệ sinh Laptop & tra keo tản nhiệt miễn phí cuối tuần', 've-sinh-laptop-mien-phi-cuoi-tuan', 'Khách hàng mang máy đến hệ thống LaptopStore vào thứ 7 và Chủ nhật hàng tuần sẽ được vệ sinh, kiểm tra máy hoàn toàn miễn phí.', 'laptops/asus-tuf-gaming-a15-fa507.jpg', 'Chương trình vệ sinh Laptop & tra keo tản nhiệt miễn phí cuối tuần', 2, 1, '4', 1, 0, 0, 0, 0, 0),
(11, 1, '1', 0, 1, 'LaptopStore', 0, 1445391182, 1445394133, 1, 9, 1445391120, 0, 2, 'Mẹo kéo dài tuổi thọ pin Laptop và sử dụng sạc đúng cách', 'meo-keo-dai-tuoi-tho-pin-laptop', 'Những thói quen đơn giản giúp hạn chế chai pin và giữ hiệu năng ổn định lâu dài cho chiếc laptop của bạn.', 'laptops/lg-gram-14-2023.jpg', 'Mẹo kéo dài tuổi thọ pin Laptop và sử dụng sạc đúng cách', 2, 1, '4', 1, 0, 0, 0, 0, 0),
(12, 1, '1,3', 0, 1, 'LaptopStore', 0, 1445391217, 1445393997, 1, 10, 1445391180, 0, 2, 'So sánh màn hình OLED và IPS trên các dòng Ultrabook thế hệ mới', 'so-sanh-man-hinh-oled-va-ips-tren-laptop', 'Độ phủ màu DCI-P3, độ tương phản và trải nghiệm thực tế trên ASUS Vivobook OLED, Zenbook OLED và Dell XPS.', 'laptops/asus-vivobook-15-oled.jpg', 'So sánh màn hình OLED và IPS trên các dòng Ultrabook thế hệ mới', 2, 1, '4', 1, 0, 1, 0, 0, 0),
(2, 7, '1,7', 0, 1, 'LaptopStore', 7, 1453192444, 1453192444, 1, 12, 1453192444, 0, 2, 'Ưu đãi trả góp 0% lãi suất dành cho sinh viên và nhân viên văn phòng', 'uu-dai-tra-gop-0-phan-tram-cho-sinh-vien', 'Sở hữu ngay laptop học tập và làm việc chỉ từ 20% trả trước, duyệt hồ sơ nhanh trong 15 phút tại LaptopStore.', 'laptops/macbook-air-m3-2024.jpg', 'Ưu đãi trả góp 0% lãi suất dành cho sinh viên và nhân viên văn phòng', 2, 1, '6', 1, 0, 13, 0, 0, 0);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_vi_news_2`
--

CREATE TABLE `nv4_vi_news_2` (
  `id` int(11) UNSIGNED NOT NULL,
  `catid` smallint(5) UNSIGNED NOT NULL DEFAULT 0,
  `listcatid` varchar(255) NOT NULL DEFAULT '',
  `topicid` smallint(5) UNSIGNED NOT NULL DEFAULT 0,
  `admin_id` mediumint(8) UNSIGNED NOT NULL DEFAULT 0,
  `author` varchar(250) DEFAULT '',
  `sourceid` mediumint(8) NOT NULL DEFAULT 0,
  `addtime` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `edittime` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `status` tinyint(4) NOT NULL DEFAULT 1,
  `weight` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `publtime` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `exptime` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `archive` tinyint(1) UNSIGNED NOT NULL DEFAULT 0,
  `title` varchar(250) NOT NULL DEFAULT '',
  `alias` varchar(250) NOT NULL DEFAULT '',
  `hometext` text NOT NULL,
  `homeimgfile` varchar(255) DEFAULT '',
  `homeimgalt` varchar(255) DEFAULT '',
  `homeimgthumb` tinyint(4) NOT NULL DEFAULT 0,
  `inhome` tinyint(1) UNSIGNED NOT NULL DEFAULT 0,
  `allowed_comm` varchar(255) DEFAULT '',
  `allowed_rating` tinyint(1) UNSIGNED NOT NULL DEFAULT 0,
  `external_link` tinyint(1) UNSIGNED NOT NULL DEFAULT 0,
  `hitstotal` mediumint(8) UNSIGNED NOT NULL DEFAULT 0,
  `hitscm` mediumint(8) UNSIGNED NOT NULL DEFAULT 0,
  `total_rating` int(11) NOT NULL DEFAULT 0,
  `click_rating` int(11) NOT NULL DEFAULT 0
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `nv4_vi_news_2`
--

INSERT INTO `nv4_vi_news_2` (`id`, `catid`, `listcatid`, `topicid`, `admin_id`, `author`, `sourceid`, `addtime`, `edittime`, `status`, `weight`, `publtime`, `exptime`, `archive`, `title`, `alias`, `hometext`, `homeimgfile`, `homeimgalt`, `homeimgthumb`, `inhome`, `allowed_comm`, `allowed_rating`, `external_link`, `hitstotal`, `hitscm`, `total_rating`, `click_rating`) VALUES
(13, 2, '2', 0, 1, 'LaptopStore', 0, 1453194455, 1453194455, 1, 13, 1453194455, 0, 2, 'Đánh giá nhanh MacBook Air M3 2024: Mỏng nhẹ, pin bền cả ngày', 'danh-gia-nhanh-macbook-air-m3-2024', 'Chip Apple M3 mang lại hiệu năng mượt mà cho công việc văn phòng, chỉnh sửa ảnh nhẹ cùng thiết kế nhôm nguyên khối sang trọng.', 'laptops/macbook-air-m3-2024.jpg', 'Đánh giá nhanh MacBook Air M3 2024: Mỏng nhẹ, pin bền cả ngày', 2, 1, '4', 1, 0, 2, 0, 0, 0),
(14, 2, '2', 0, 1, 'LaptopStore', 0, 1501837620, 1501837620, 1, 14, 1501837620, 0, 2, 'Trên tay ASUS ROG Strix G16: Chiến game AAA mượt mà với RTX 4060', 'tren-tay-asus-rog-strix-g16-rtx-4060', 'Sức mạnh từ Core i7-13650HX kết hợp hệ thống tản nhiệt 3 quạt giúp ROG Strix G16 duy trì FPS ổn định trong thời gian dài.', 'laptops/asus-rog-strix-g16.jpg', 'Trên tay ASUS ROG Strix G16: Chiến game AAA mượt mà với RTX 4060', 2, 1, '4', 1, 1, 2, 0, 0, 0),
(15, 2, '2', 0, 1, 'LaptopStore', 0, 1510215907, 1510215907, 1, 15, 1510215907, 0, 2, 'Dell XPS 13 Plus 9320: Chuẩn mực Ultrabook cao cấp cho doanh nhân', 'dell-xps-13-plus-9320-ultrabook-cao-cap', 'Thiết kế viền siêu mỏng, bàn phím tràn cạnh hiện đại cùng màn hình OLED sắc nét tạo nên đẳng cấp khác biệt.', 'laptops/dell-xps-13-plus-9320.jpg', 'Dell XPS 13 Plus 9320: Chuẩn mực Ultrabook cao cấp cho doanh nhân', 2, 1, '4', 1, 1, 2, 0, 0, 0);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_vi_news_3`
--

CREATE TABLE `nv4_vi_news_3` (
  `id` int(11) UNSIGNED NOT NULL,
  `catid` smallint(5) UNSIGNED NOT NULL DEFAULT 0,
  `listcatid` varchar(255) NOT NULL DEFAULT '',
  `topicid` smallint(5) UNSIGNED NOT NULL DEFAULT 0,
  `admin_id` mediumint(8) UNSIGNED NOT NULL DEFAULT 0,
  `author` varchar(250) DEFAULT '',
  `sourceid` mediumint(8) NOT NULL DEFAULT 0,
  `addtime` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `edittime` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `status` tinyint(4) NOT NULL DEFAULT 1,
  `weight` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `publtime` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `exptime` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `archive` tinyint(1) UNSIGNED NOT NULL DEFAULT 0,
  `title` varchar(250) NOT NULL DEFAULT '',
  `alias` varchar(250) NOT NULL DEFAULT '',
  `hometext` text NOT NULL,
  `homeimgfile` varchar(255) DEFAULT '',
  `homeimgalt` varchar(255) DEFAULT '',
  `homeimgthumb` tinyint(4) NOT NULL DEFAULT 0,
  `inhome` tinyint(1) UNSIGNED NOT NULL DEFAULT 0,
  `allowed_comm` varchar(255) DEFAULT '',
  `allowed_rating` tinyint(1) UNSIGNED NOT NULL DEFAULT 0,
  `external_link` tinyint(1) UNSIGNED NOT NULL DEFAULT 0,
  `hitstotal` mediumint(8) UNSIGNED NOT NULL DEFAULT 0,
  `hitscm` mediumint(8) UNSIGNED NOT NULL DEFAULT 0,
  `total_rating` int(11) NOT NULL DEFAULT 0,
  `click_rating` int(11) NOT NULL DEFAULT 0
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `nv4_vi_news_3`
--

INSERT INTO `nv4_vi_news_3` (`id`, `catid`, `listcatid`, `topicid`, `admin_id`, `author`, `sourceid`, `addtime`, `edittime`, `status`, `weight`, `publtime`, `exptime`, `archive`, `title`, `alias`, `hometext`, `homeimgfile`, `homeimgalt`, `homeimgthumb`, `inhome`, `allowed_comm`, `allowed_rating`, `external_link`, `hitstotal`, `hitscm`, `total_rating`, `click_rating`) VALUES
(12, 1, '1,3', 0, 1, '', 0, 1445391217, 1445393997, 1, 10, 1445391180, 0, 2, 'Hỗ trợ tập huấn và triển khai NukeViet cho các Phòng, Sở GD&amp;ĐT', 'ho-tro-tap-huan-va-trien-khai-nukeviet-cho-cac-phong-so-gd-dt', 'Trên cơ sở Hướng dẫn thực hiện nhiệm vụ CNTT năm học 2015 - 2016 của Bộ Giáo dục và Đào tạo, Công ty cổ phần phát triển nguồn mở Việt Nam và các doanh nghiệp phát triển NukeViet trong cộng đồng NukeViet đang tích cực công tác hỗ trợ cho các phòng GD&ĐT, Sở GD&ĐT triển khai 2 nội dung chính: Hỗ trợ công tác đào tạo tập huấn hướng dẫn sử dụng NukeViet và Hỗ trợ triển khai NukeViet cho các trường, Phòng và Sở GD&ĐT', 'tap-huan-pgd-ha-dong-2015.jpg', 'Tập huấn triển khai NukeViet tại Phòng Giáo dục và Đào tạo Hà Đông - Hà Nội', 1, 1, '4', 1, 0, 1, 0, 0, 0);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_vi_news_4`
--

CREATE TABLE `nv4_vi_news_4` (
  `id` int(11) UNSIGNED NOT NULL,
  `catid` smallint(5) UNSIGNED NOT NULL DEFAULT 0,
  `listcatid` varchar(255) NOT NULL DEFAULT '',
  `topicid` smallint(5) UNSIGNED NOT NULL DEFAULT 0,
  `admin_id` mediumint(8) UNSIGNED NOT NULL DEFAULT 0,
  `author` varchar(250) DEFAULT '',
  `sourceid` mediumint(8) NOT NULL DEFAULT 0,
  `addtime` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `edittime` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `status` tinyint(4) NOT NULL DEFAULT 1,
  `weight` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `publtime` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `exptime` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `archive` tinyint(1) UNSIGNED NOT NULL DEFAULT 0,
  `title` varchar(250) NOT NULL DEFAULT '',
  `alias` varchar(250) NOT NULL DEFAULT '',
  `hometext` text NOT NULL,
  `homeimgfile` varchar(255) DEFAULT '',
  `homeimgalt` varchar(255) DEFAULT '',
  `homeimgthumb` tinyint(4) NOT NULL DEFAULT 0,
  `inhome` tinyint(1) UNSIGNED NOT NULL DEFAULT 0,
  `allowed_comm` varchar(255) DEFAULT '',
  `allowed_rating` tinyint(1) UNSIGNED NOT NULL DEFAULT 0,
  `external_link` tinyint(1) UNSIGNED NOT NULL DEFAULT 0,
  `hitstotal` mediumint(8) UNSIGNED NOT NULL DEFAULT 0,
  `hitscm` mediumint(8) UNSIGNED NOT NULL DEFAULT 0,
  `total_rating` int(11) NOT NULL DEFAULT 0,
  `click_rating` int(11) NOT NULL DEFAULT 0
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `nv4_vi_news_4`
--

INSERT INTO `nv4_vi_news_4` (`id`, `catid`, `listcatid`, `topicid`, `admin_id`, `author`, `sourceid`, `addtime`, `edittime`, `status`, `weight`, `publtime`, `exptime`, `archive`, `title`, `alias`, `hometext`, `homeimgfile`, `homeimgalt`, `homeimgthumb`, `inhome`, `allowed_comm`, `allowed_rating`, `external_link`, `hitstotal`, `hitscm`, `total_rating`, `click_rating`) VALUES
(8, 4, '4', 0, 1, 'LaptopStore', 0, 1445391061, 1445394203, 1, 4, 1445391000, 0, 2, 'LaptopStore tuyển dụng Nhân viên Chăm sóc khách hàng & Bảo hành', 'tuyen-dung-nhan-vien-cham-soc-khach-hang', 'Tiếp nhận, hỗ trợ tra cứu bảo hành và đồng hành cùng khách hàng trong suốt quá trình sử dụng sản phẩm.', 'laptops/hp-15s-fq5.jpg', 'LaptopStore tuyển dụng Nhân viên Chăm sóc khách hàng & Bảo hành', 2, 1, '4', 1, 0, 0, 0, 0, 0),
(4, 4, '4', 0, 1, 'LaptopStore', 0, 1445391089, 1445394192, 1, 5, 1445391060, 0, 2, 'LaptopStore tuyển dụng Chuyên viên tư vấn bán hàng Laptop', 'tuyen-dung-chuyen-vien-tu-van-ban-hang', 'Đam mê công nghệ và yêu thích các dòng laptop mới nhất? Hãy gia nhập đội ngũ tư vấn chuyên nghiệp của LaptopStore.', 'laptops/dell-xps-13-plus-9320.jpg', 'LaptopStore tuyển dụng Chuyên viên tư vấn bán hàng Laptop', 2, 1, '6', 1, 0, 0, 0, 0, 0),
(5, 4, '4', 0, 1, 'LaptopStore', 0, 1445391090, 1445394193, 1, 6, 1445391060, 0, 2, 'LaptopStore tuyển dụng Nhân viên Marketing & Content Công nghệ', 'tuyen-dung-nhan-vien-marketing-cong-nghe', 'Cùng LaptopStore xây dựng các bài đánh giá sản phẩm, video trên tay và chiến dịch truyền thông sáng tạo.', 'laptops/asus-zenbook-14-oled.jpg', 'LaptopStore tuyển dụng Nhân viên Marketing & Content Công nghệ', 2, 1, '6', 1, 0, 0, 0, 0, 0),
(9, 1, '1,4', 0, 1, 'LaptopStore', 0, 1445391118, 1445394180, 1, 7, 1445391060, 0, 2, 'Chương trình vệ sinh Laptop & tra keo tản nhiệt miễn phí cuối tuần', 've-sinh-laptop-mien-phi-cuoi-tuan', 'Khách hàng mang máy đến hệ thống LaptopStore vào thứ 7 và Chủ nhật hàng tuần sẽ được vệ sinh, kiểm tra máy hoàn toàn miễn phí.', 'laptops/asus-tuf-gaming-a15-fa507.jpg', 'Chương trình vệ sinh Laptop & tra keo tản nhiệt miễn phí cuối tuần', 2, 1, '4', 1, 0, 0, 0, 0, 0),
(10, 4, '4', 0, 1, 'LaptopStore', 0, 1445391135, 1445394444, 1, 8, 1445391120, 0, 2, 'Chương trình thực tập sinh Kinh doanh & Kỹ thuật tại LaptopStore', 'chuong-trinh-thuc-tap-sinh-tai-laptopstore', 'Cơ hội cho các bạn sinh viên trải nghiệm thực tế quy trình kiểm định phần cứng và tư vấn giải pháp công nghệ.', 'laptops/lenovo-ideapad-slim-3-15iru8.jpg', 'Chương trình thực tập sinh Kinh doanh & Kỹ thuật tại LaptopStore', 2, 1, '4', 1, 0, 0, 0, 0, 0),
(3, 4, '4', 0, 1, 'LaptopStore', 2, 1453192400, 1453192400, 1, 11, 1453192400, 0, 2, 'LaptopStore tuyển dụng Kỹ thuật viên phần cứng & cài đặt phần mềm', 'tuyen-dung-ky-thuat-vien-phan-cung-laptop', 'Cơ hội làm việc trong môi trường công nghệ năng động, thu nhập hấp dẫn cùng nhiều chế độ đãi ngộ tại LaptopStore.', 'laptops/lenovo-thinkpad-e14-gen-5.jpg', 'LaptopStore tuyển dụng Kỹ thuật viên phần cứng & cài đặt phần mềm', 2, 1, '6', 1, 0, 0, 0, 0, 0);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_vi_news_5`
--

CREATE TABLE `nv4_vi_news_5` (
  `id` int(11) UNSIGNED NOT NULL,
  `catid` smallint(5) UNSIGNED NOT NULL DEFAULT 0,
  `listcatid` varchar(255) NOT NULL DEFAULT '',
  `topicid` smallint(5) UNSIGNED NOT NULL DEFAULT 0,
  `admin_id` mediumint(8) UNSIGNED NOT NULL DEFAULT 0,
  `author` varchar(250) DEFAULT '',
  `sourceid` mediumint(8) NOT NULL DEFAULT 0,
  `addtime` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `edittime` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `status` tinyint(4) NOT NULL DEFAULT 1,
  `weight` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `publtime` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `exptime` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `archive` tinyint(1) UNSIGNED NOT NULL DEFAULT 0,
  `title` varchar(250) NOT NULL DEFAULT '',
  `alias` varchar(250) NOT NULL DEFAULT '',
  `hometext` text NOT NULL,
  `homeimgfile` varchar(255) DEFAULT '',
  `homeimgalt` varchar(255) DEFAULT '',
  `homeimgthumb` tinyint(4) NOT NULL DEFAULT 0,
  `inhome` tinyint(1) UNSIGNED NOT NULL DEFAULT 0,
  `allowed_comm` varchar(255) DEFAULT '',
  `allowed_rating` tinyint(1) UNSIGNED NOT NULL DEFAULT 0,
  `external_link` tinyint(1) UNSIGNED NOT NULL DEFAULT 0,
  `hitstotal` mediumint(8) UNSIGNED NOT NULL DEFAULT 0,
  `hitscm` mediumint(8) UNSIGNED NOT NULL DEFAULT 0,
  `total_rating` int(11) NOT NULL DEFAULT 0,
  `click_rating` int(11) NOT NULL DEFAULT 0
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `nv4_vi_news_5`
--

INSERT INTO `nv4_vi_news_5` (`id`, `catid`, `listcatid`, `topicid`, `admin_id`, `author`, `sourceid`, `addtime`, `edittime`, `status`, `weight`, `publtime`, `exptime`, `archive`, `title`, `alias`, `hometext`, `homeimgfile`, `homeimgalt`, `homeimgthumb`, `inhome`, `allowed_comm`, `allowed_rating`, `external_link`, `hitstotal`, `hitscm`, `total_rating`, `click_rating`) VALUES
(1, 1, '1,5,7', 0, 1, 'Quỳnh Nhi', 1, 1274989177, 1275318126, 1, 1, 1274989140, 0, 2, 'Ra mắt công ty mã nguồn mở đầu tiên tại Việt Nam', 'Ra-mat-cong-ty-ma-nguon-mo-dau-tien-tai-Viet-Nam', 'Mã nguồn mở NukeViet vốn đã quá quen thuộc với cộng đồng CNTT Việt Nam trong mấy năm qua. Tuy chưa hoạt động chính thức, nhưng chỉ trong khoảng 5 năm gần đây, mã nguồn mở NukeViet đã được dùng phổ biến ở Việt Nam, áp dụng ở hầu hết các lĩnh vực, từ tin tức đến thương mại điện tử, từ các website cá nhân cho tới những hệ thống website doanh nghiệp.', 'nangly.jpg', 'Thành lập VINADES.,JSC', 1, 1, '6', 1, 0, 2, 0, 0, 0);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_vi_news_6`
--

CREATE TABLE `nv4_vi_news_6` (
  `id` int(11) UNSIGNED NOT NULL,
  `catid` smallint(5) UNSIGNED NOT NULL DEFAULT 0,
  `listcatid` varchar(255) NOT NULL DEFAULT '',
  `topicid` smallint(5) UNSIGNED NOT NULL DEFAULT 0,
  `admin_id` mediumint(8) UNSIGNED NOT NULL DEFAULT 0,
  `author` varchar(250) DEFAULT '',
  `sourceid` mediumint(8) NOT NULL DEFAULT 0,
  `addtime` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `edittime` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `status` tinyint(4) NOT NULL DEFAULT 1,
  `weight` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `publtime` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `exptime` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `archive` tinyint(1) UNSIGNED NOT NULL DEFAULT 0,
  `title` varchar(250) NOT NULL DEFAULT '',
  `alias` varchar(250) NOT NULL DEFAULT '',
  `hometext` text NOT NULL,
  `homeimgfile` varchar(255) DEFAULT '',
  `homeimgalt` varchar(255) DEFAULT '',
  `homeimgthumb` tinyint(4) NOT NULL DEFAULT 0,
  `inhome` tinyint(1) UNSIGNED NOT NULL DEFAULT 0,
  `allowed_comm` varchar(255) DEFAULT '',
  `allowed_rating` tinyint(1) UNSIGNED NOT NULL DEFAULT 0,
  `external_link` tinyint(1) UNSIGNED NOT NULL DEFAULT 0,
  `hitstotal` mediumint(8) UNSIGNED NOT NULL DEFAULT 0,
  `hitscm` mediumint(8) UNSIGNED NOT NULL DEFAULT 0,
  `total_rating` int(11) NOT NULL DEFAULT 0,
  `click_rating` int(11) NOT NULL DEFAULT 0
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `nv4_vi_news_6`
--

INSERT INTO `nv4_vi_news_6` (`id`, `catid`, `listcatid`, `topicid`, `admin_id`, `author`, `sourceid`, `addtime`, `edittime`, `status`, `weight`, `publtime`, `exptime`, `archive`, `title`, `alias`, `hometext`, `homeimgfile`, `homeimgalt`, `homeimgthumb`, `inhome`, `allowed_comm`, `allowed_rating`, `external_link`, `hitstotal`, `hitscm`, `total_rating`, `click_rating`) VALUES
(6, 1, '1,6', 0, 1, '', 3, 1322685920, 1322686042, 1, 2, 1322685920, 0, 2, 'Mã nguồn mở NukeViet giành giải ba Nhân tài đất Việt 2011', 'Ma-nguon-mo-NukeViet-gianh-giai-ba-Nhan-tai-dat-Viet-2011', 'Không có giải nhất và giải nhì, sản phẩm Mã nguồn mở NukeViet của VINADES.,JSC là một trong ba sản phẩm đã đoạt giải ba Nhân tài đất Việt 2011 - Lĩnh vực Công nghệ thông tin (Sản phẩm đã ứng dụng rộng rãi).', 'nukeviet-nhantaidatviet2011.jpg', 'Mã nguồn mở NukeViet giành giải ba Nhân tài đất Việt 2011', 1, 1, '6', 1, 0, 1, 0, 0, 0);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_vi_news_7`
--

CREATE TABLE `nv4_vi_news_7` (
  `id` int(11) UNSIGNED NOT NULL,
  `catid` smallint(5) UNSIGNED NOT NULL DEFAULT 0,
  `listcatid` varchar(255) NOT NULL DEFAULT '',
  `topicid` smallint(5) UNSIGNED NOT NULL DEFAULT 0,
  `admin_id` mediumint(8) UNSIGNED NOT NULL DEFAULT 0,
  `author` varchar(250) DEFAULT '',
  `sourceid` mediumint(8) NOT NULL DEFAULT 0,
  `addtime` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `edittime` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `status` tinyint(4) NOT NULL DEFAULT 1,
  `weight` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `publtime` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `exptime` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `archive` tinyint(1) UNSIGNED NOT NULL DEFAULT 0,
  `title` varchar(250) NOT NULL DEFAULT '',
  `alias` varchar(250) NOT NULL DEFAULT '',
  `hometext` text NOT NULL,
  `homeimgfile` varchar(255) DEFAULT '',
  `homeimgalt` varchar(255) DEFAULT '',
  `homeimgthumb` tinyint(4) NOT NULL DEFAULT 0,
  `inhome` tinyint(1) UNSIGNED NOT NULL DEFAULT 0,
  `allowed_comm` varchar(255) DEFAULT '',
  `allowed_rating` tinyint(1) UNSIGNED NOT NULL DEFAULT 0,
  `external_link` tinyint(1) UNSIGNED NOT NULL DEFAULT 0,
  `hitstotal` mediumint(8) UNSIGNED NOT NULL DEFAULT 0,
  `hitscm` mediumint(8) UNSIGNED NOT NULL DEFAULT 0,
  `total_rating` int(11) NOT NULL DEFAULT 0,
  `click_rating` int(11) NOT NULL DEFAULT 0
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `nv4_vi_news_7`
--

INSERT INTO `nv4_vi_news_7` (`id`, `catid`, `listcatid`, `topicid`, `admin_id`, `author`, `sourceid`, `addtime`, `edittime`, `status`, `weight`, `publtime`, `exptime`, `archive`, `title`, `alias`, `hometext`, `homeimgfile`, `homeimgalt`, `homeimgthumb`, `inhome`, `allowed_comm`, `allowed_rating`, `external_link`, `hitstotal`, `hitscm`, `total_rating`, `click_rating`) VALUES
(1, 1, '1,5,7', 0, 1, 'LaptopStore', 1, 1274989177, 1275318126, 1, 1, 1274989140, 0, 2, 'LaptopStore khai trương showroom trải nghiệm Laptop Gaming & Văn phòng mới', 'laptopstore-khai-truong-showroom-moi', 'Không gian trải nghiệm hàng trăm mẫu laptop mới nhất từ ASUS, Acer, Dell, Lenovo, HP, MSI và Apple chính thức đi vào hoạt động.', 'laptops/asus-rog-strix-g16.jpg', 'LaptopStore khai trương showroom trải nghiệm Laptop Gaming & Văn phòng mới', 2, 1, '6', 1, 0, 2, 0, 0, 0),
(2, 7, '1,7', 0, 1, 'LaptopStore', 7, 1453192444, 1453192444, 1, 12, 1453192444, 0, 2, 'Ưu đãi trả góp 0% lãi suất dành cho sinh viên và nhân viên văn phòng', 'uu-dai-tra-gop-0-phan-tram-cho-sinh-vien', 'Sở hữu ngay laptop học tập và làm việc chỉ từ 20% trả trước, duyệt hồ sơ nhanh trong 15 phút tại LaptopStore.', 'laptops/macbook-air-m3-2024.jpg', 'Ưu đãi trả góp 0% lãi suất dành cho sinh viên và nhân viên văn phòng', 2, 1, '6', 1, 0, 13, 0, 0, 0);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_vi_news_admins`
--

CREATE TABLE `nv4_vi_news_admins` (
  `userid` mediumint(8) UNSIGNED NOT NULL DEFAULT 0,
  `catid` smallint(5) NOT NULL DEFAULT 0,
  `admin` tinyint(4) NOT NULL DEFAULT 0,
  `add_content` tinyint(4) NOT NULL DEFAULT 0,
  `pub_content` tinyint(4) NOT NULL DEFAULT 0,
  `edit_content` tinyint(4) NOT NULL DEFAULT 0,
  `del_content` tinyint(4) NOT NULL DEFAULT 0,
  `app_content` tinyint(4) NOT NULL DEFAULT 0
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_vi_news_author`
--

CREATE TABLE `nv4_vi_news_author` (
  `id` mediumint(8) UNSIGNED NOT NULL,
  `uid` int(11) UNSIGNED NOT NULL,
  `alias` varchar(100) NOT NULL DEFAULT '',
  `pseudonym` varchar(100) NOT NULL DEFAULT '',
  `image` varchar(255) DEFAULT '',
  `description` text DEFAULT NULL,
  `add_time` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `edit_time` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `active` tinyint(1) UNSIGNED NOT NULL DEFAULT 1,
  `numnews` mediumint(8) NOT NULL DEFAULT 0
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_vi_news_authorlist`
--

CREATE TABLE `nv4_vi_news_authorlist` (
  `id` int(11) NOT NULL,
  `aid` mediumint(8) NOT NULL,
  `alias` varchar(100) NOT NULL DEFAULT '',
  `pseudonym` varchar(100) NOT NULL DEFAULT ''
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_vi_news_block`
--

CREATE TABLE `nv4_vi_news_block` (
  `bid` smallint(5) UNSIGNED NOT NULL,
  `id` int(11) UNSIGNED NOT NULL,
  `weight` int(11) UNSIGNED NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `nv4_vi_news_block`
--

INSERT INTO `nv4_vi_news_block` (`bid`, `id`, `weight`) VALUES
(1, 1, 1),
(2, 12, 1),
(2, 11, 2),
(2, 10, 3),
(2, 9, 4),
(2, 8, 5),
(2, 7, 6),
(2, 1, 7),
(2, 2, 8);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_vi_news_block_cat`
--

CREATE TABLE `nv4_vi_news_block_cat` (
  `bid` smallint(5) UNSIGNED NOT NULL,
  `adddefault` tinyint(4) NOT NULL DEFAULT 0,
  `numbers` smallint(5) NOT NULL DEFAULT 10,
  `title` varchar(250) NOT NULL DEFAULT '',
  `alias` varchar(250) NOT NULL DEFAULT '',
  `image` varchar(255) DEFAULT '',
  `description` varchar(255) DEFAULT '',
  `weight` smallint(5) NOT NULL DEFAULT 0,
  `keywords` text DEFAULT NULL,
  `add_time` int(11) NOT NULL DEFAULT 0,
  `edit_time` int(11) NOT NULL DEFAULT 0
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `nv4_vi_news_block_cat`
--

INSERT INTO `nv4_vi_news_block_cat` (`bid`, `adddefault`, `numbers`, `title`, `alias`, `image`, `description`, `weight`, `keywords`, `add_time`, `edit_time`) VALUES
(1, 0, 4, 'Tin tiêu điểm', 'Tin-tieu-diem', '', 'Tin tiêu điểm', 1, '', 1279945710, 1279956943),
(2, 1, 4, 'Tin mới nhất', 'Tin-moi-nhat', '', 'Tin mới nhất', 2, '', 1279945725, 1279956445);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_vi_news_cat`
--

CREATE TABLE `nv4_vi_news_cat` (
  `catid` smallint(5) UNSIGNED NOT NULL,
  `parentid` smallint(5) UNSIGNED NOT NULL DEFAULT 0,
  `title` varchar(250) NOT NULL,
  `titlesite` varchar(250) DEFAULT '',
  `alias` varchar(250) NOT NULL DEFAULT '',
  `description` text DEFAULT NULL,
  `descriptionhtml` text DEFAULT NULL,
  `image` varchar(255) DEFAULT '',
  `viewdescription` tinyint(2) NOT NULL DEFAULT 0,
  `weight` smallint(5) UNSIGNED NOT NULL DEFAULT 0,
  `sort` smallint(5) NOT NULL DEFAULT 0,
  `lev` smallint(5) NOT NULL DEFAULT 0,
  `viewcat` varchar(50) NOT NULL DEFAULT 'viewcat_page_new',
  `numsubcat` smallint(5) NOT NULL DEFAULT 0,
  `subcatid` varchar(255) DEFAULT '',
  `numlinks` tinyint(2) UNSIGNED NOT NULL DEFAULT 3,
  `newday` tinyint(2) UNSIGNED NOT NULL DEFAULT 2,
  `featured` int(11) NOT NULL DEFAULT 0,
  `ad_block_cat` varchar(255) NOT NULL DEFAULT '',
  `layout_func` varchar(100) NOT NULL DEFAULT '' COMMENT 'Layout khi xem chuyên mục',
  `keywords` text DEFAULT NULL,
  `admins` text DEFAULT NULL,
  `add_time` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `edit_time` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `groups_view` varchar(255) DEFAULT '',
  `status` smallint(4) NOT NULL DEFAULT 1
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `nv4_vi_news_cat`
--

INSERT INTO `nv4_vi_news_cat` (`catid`, `parentid`, `title`, `titlesite`, `alias`, `description`, `descriptionhtml`, `image`, `viewdescription`, `weight`, `sort`, `lev`, `viewcat`, `numsubcat`, `subcatid`, `numlinks`, `newday`, `featured`, `ad_block_cat`, `layout_func`, `keywords`, `admins`, `add_time`, `edit_time`, `groups_view`, `status`) VALUES
(1, 0, 'Tin tức', '', 'Tin-tuc', '', '', '', 0, 1, 1, 0, 'viewcat_main_right', 3, '5,6,7', 4, 2, 0, '', '', '', '', 1274986690, 1274986690, '6', 1),
(2, 0, 'Sản phẩm', '', 'San-pham', '', '', '', 0, 2, 5, 0, 'viewcat_page_new', 0, '', 4, 2, 0, '', '', '', '', 1274986705, 1274986705, '6', 1),
(3, 0, 'Đối tác', '', 'Doi-tac', '', '', '', 0, 3, 9, 0, 'viewcat_page_new', 0, '', 4, 2, 0, '', '', '', '', 1274987460, 1274987460, '6', 1),
(4, 0, 'Tuyển dụng', '', 'Tuyen-dung', '', '', '', 0, 4, 12, 0, 'viewcat_page_new', 0, '', 4, 2, 0, '', '', '', '', 1274987538, 1274987538, '6', 1),
(5, 1, 'Thông cáo báo chí', '', 'thong-cao-bao-chi', '', '', '', 0, 1, 2, 1, 'viewcat_page_new', 0, '', 4, 2, 0, '', '', '', '', 1274987105, 1274987244, '6', 1),
(6, 1, 'Tin công nghệ', '', 'Tin-cong-nghe', '', '', '', 0, 3, 4, 1, 'viewcat_page_new', 0, '', 4, 2, 0, '', '', '', '', 1274987212, 1274987212, '6', 1),
(7, 1, 'Bản tin nội bộ', '', 'Ban-tin-noi-bo', '', '', '', 0, 2, 3, 1, 'viewcat_page_new', 0, '', 4, 2, 0, '', '', '', '', 1274987902, 1274987902, '6', 1);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_vi_news_config_post`
--

CREATE TABLE `nv4_vi_news_config_post` (
  `group_id` smallint(5) NOT NULL,
  `addcontent` tinyint(4) NOT NULL,
  `postcontent` tinyint(4) NOT NULL,
  `editcontent` tinyint(4) NOT NULL,
  `delcontent` tinyint(4) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_vi_news_detail`
--

CREATE TABLE `nv4_vi_news_detail` (
  `id` int(11) UNSIGNED NOT NULL,
  `titlesite` varchar(255) NOT NULL DEFAULT '',
  `description` text NOT NULL,
  `bodyhtml` longtext NOT NULL,
  `voicedata` text DEFAULT NULL COMMENT 'Data giọng đọc json',
  `keywords` varchar(255) DEFAULT '',
  `sourcetext` varchar(255) DEFAULT '',
  `files` text DEFAULT NULL,
  `reject_reason` text DEFAULT NULL COMMENT 'Nguyên nhân từ chối',
  `imgposition` tinyint(1) NOT NULL DEFAULT 1,
  `layout_func` varchar(100) DEFAULT '',
  `copyright` tinyint(1) NOT NULL DEFAULT 0,
  `allowed_send` tinyint(1) NOT NULL DEFAULT 0,
  `allowed_print` tinyint(1) NOT NULL DEFAULT 0,
  `allowed_save` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `nv4_vi_news_detail`
--

INSERT INTO `nv4_vi_news_detail` (`id`, `titlesite`, `description`, `bodyhtml`, `voicedata`, `keywords`, `sourcetext`, `files`, `reject_reason`, `imgposition`, `layout_func`, `copyright`, `allowed_send`, `allowed_print`, `allowed_save`) VALUES
(1, 'LaptopStore khai trương showroom trải nghiệm Laptop Gaming & Văn phòng mới', 'Không gian trải nghiệm hàng trăm mẫu laptop mới nhất từ ASUS, Acer, Dell, Lenovo, HP, MSI và Apple chính thức đi vào hoạt động.', '<p>Không gian trải nghiệm hàng trăm mẫu laptop mới nhất từ ASUS, Acer, Dell, Lenovo, HP, MSI và Apple chính thức đi vào hoạt động.</p><p>Quý khách có thể trải nghiệm trực tiếp sản phẩm và nhận tư vấn cấu hình phù hợp nhất tại hệ thống <strong>LaptopStore</strong> hoặc sử dụng công cụ <strong>So sánh laptop</strong> và <strong>Dự toán trả góp</strong> ngay trên website.</p>', NULL, 'LaptopStore, laptop, tin công nghệ', 'LaptopStore', NULL, NULL, 2, '', 0, 1, 1, 1),
(2, 'Ưu đãi trả góp 0% lãi suất dành cho sinh viên và nhân viên văn phòng', 'Sở hữu ngay laptop học tập và làm việc chỉ từ 20% trả trước, duyệt hồ sơ nhanh trong 15 phút tại LaptopStore.', '<p>Sở hữu ngay laptop học tập và làm việc chỉ từ 20% trả trước, duyệt hồ sơ nhanh trong 15 phút tại LaptopStore.</p><p>Quý khách có thể trải nghiệm trực tiếp sản phẩm và nhận tư vấn cấu hình phù hợp nhất tại hệ thống <strong>LaptopStore</strong> hoặc sử dụng công cụ <strong>So sánh laptop</strong> và <strong>Dự toán trả góp</strong> ngay trên website.</p>', NULL, 'LaptopStore, laptop, tin công nghệ', 'LaptopStore', NULL, NULL, 2, '', 0, 1, 1, 1),
(3, 'LaptopStore tuyển dụng Kỹ thuật viên phần cứng & cài đặt phần mềm', 'Cơ hội làm việc trong môi trường công nghệ năng động, thu nhập hấp dẫn cùng nhiều chế độ đãi ngộ tại LaptopStore.', '<p>Cơ hội làm việc trong môi trường công nghệ năng động, thu nhập hấp dẫn cùng nhiều chế độ đãi ngộ tại LaptopStore.</p><p>Quý khách có thể trải nghiệm trực tiếp sản phẩm và nhận tư vấn cấu hình phù hợp nhất tại hệ thống <strong>LaptopStore</strong> hoặc sử dụng công cụ <strong>So sánh laptop</strong> và <strong>Dự toán trả góp</strong> ngay trên website.</p>', NULL, 'LaptopStore, laptop, tin công nghệ', 'LaptopStore', NULL, NULL, 2, '', 0, 1, 1, 1),
(4, 'LaptopStore tuyển dụng Chuyên viên tư vấn bán hàng Laptop', 'Đam mê công nghệ và yêu thích các dòng laptop mới nhất? Hãy gia nhập đội ngũ tư vấn chuyên nghiệp của LaptopStore.', '<p>Đam mê công nghệ và yêu thích các dòng laptop mới nhất? Hãy gia nhập đội ngũ tư vấn chuyên nghiệp của LaptopStore.</p><p>Quý khách có thể trải nghiệm trực tiếp sản phẩm và nhận tư vấn cấu hình phù hợp nhất tại hệ thống <strong>LaptopStore</strong> hoặc sử dụng công cụ <strong>So sánh laptop</strong> và <strong>Dự toán trả góp</strong> ngay trên website.</p>', NULL, 'LaptopStore, laptop, tin công nghệ', 'LaptopStore', NULL, NULL, 2, '', 0, 1, 1, 1),
(5, 'LaptopStore tuyển dụng Nhân viên Marketing & Content Công nghệ', 'Cùng LaptopStore xây dựng các bài đánh giá sản phẩm, video trên tay và chiến dịch truyền thông sáng tạo.', '<p>Cùng LaptopStore xây dựng các bài đánh giá sản phẩm, video trên tay và chiến dịch truyền thông sáng tạo.</p><p>Quý khách có thể trải nghiệm trực tiếp sản phẩm và nhận tư vấn cấu hình phù hợp nhất tại hệ thống <strong>LaptopStore</strong> hoặc sử dụng công cụ <strong>So sánh laptop</strong> và <strong>Dự toán trả góp</strong> ngay trên website.</p>', NULL, 'LaptopStore, laptop, tin công nghệ', 'LaptopStore', NULL, NULL, 2, '', 0, 1, 1, 1),
(6, 'Top 5 Laptop Gaming bán chạy nhất tháng tại LaptopStore', 'ASUS ROG Strix G16, Acer Nitro 5 Tiger, Lenovo Legion 5 Pro và MSI Katana 15 dẫn đầu doanh số nhờ hiệu năng RTX vượt trội.', '<p>ASUS ROG Strix G16, Acer Nitro 5 Tiger, Lenovo Legion 5 Pro và MSI Katana 15 dẫn đầu doanh số nhờ hiệu năng RTX vượt trội.</p><p>Quý khách có thể trải nghiệm trực tiếp sản phẩm và nhận tư vấn cấu hình phù hợp nhất tại hệ thống <strong>LaptopStore</strong> hoặc sử dụng công cụ <strong>So sánh laptop</strong> và <strong>Dự toán trả góp</strong> ngay trên website.</p>', NULL, 'LaptopStore, laptop, tin công nghệ', 'LaptopStore', NULL, NULL, 2, '', 0, 1, 1, 1),
(7, 'Hướng dẫn chọn mua Laptop theo đúng nhu cầu học tập và đồ họa', 'Phân biệt nhanh cấu hình CPU Intel Gen 13, AMD Ryzen 7000 và Apple M3 giúp bạn chọn đúng mẫu máy tối ưu chi phí.', '<p>Phân biệt nhanh cấu hình CPU Intel Gen 13, AMD Ryzen 7000 và Apple M3 giúp bạn chọn đúng mẫu máy tối ưu chi phí.</p><p>Quý khách có thể trải nghiệm trực tiếp sản phẩm và nhận tư vấn cấu hình phù hợp nhất tại hệ thống <strong>LaptopStore</strong> hoặc sử dụng công cụ <strong>So sánh laptop</strong> và <strong>Dự toán trả góp</strong> ngay trên website.</p>', NULL, 'LaptopStore, laptop, tin công nghệ', 'LaptopStore', NULL, NULL, 2, '', 0, 1, 1, 1),
(8, 'LaptopStore tuyển dụng Nhân viên Chăm sóc khách hàng & Bảo hành', 'Tiếp nhận, hỗ trợ tra cứu bảo hành và đồng hành cùng khách hàng trong suốt quá trình sử dụng sản phẩm.', '<p>Tiếp nhận, hỗ trợ tra cứu bảo hành và đồng hành cùng khách hàng trong suốt quá trình sử dụng sản phẩm.</p><p>Quý khách có thể trải nghiệm trực tiếp sản phẩm và nhận tư vấn cấu hình phù hợp nhất tại hệ thống <strong>LaptopStore</strong> hoặc sử dụng công cụ <strong>So sánh laptop</strong> và <strong>Dự toán trả góp</strong> ngay trên website.</p>', NULL, 'LaptopStore, laptop, tin công nghệ', 'LaptopStore', NULL, NULL, 2, '', 0, 1, 1, 1),
(9, 'Chương trình vệ sinh Laptop & tra keo tản nhiệt miễn phí cuối tuần', 'Khách hàng mang máy đến hệ thống LaptopStore vào thứ 7 và Chủ nhật hàng tuần sẽ được vệ sinh, kiểm tra máy hoàn toàn miễn phí.', '<p>Khách hàng mang máy đến hệ thống LaptopStore vào thứ 7 và Chủ nhật hàng tuần sẽ được vệ sinh, kiểm tra máy hoàn toàn miễn phí.</p><p>Quý khách có thể trải nghiệm trực tiếp sản phẩm và nhận tư vấn cấu hình phù hợp nhất tại hệ thống <strong>LaptopStore</strong> hoặc sử dụng công cụ <strong>So sánh laptop</strong> và <strong>Dự toán trả góp</strong> ngay trên website.</p>', NULL, 'LaptopStore, laptop, tin công nghệ', 'LaptopStore', NULL, NULL, 2, '', 0, 1, 1, 1),
(10, 'Chương trình thực tập sinh Kinh doanh & Kỹ thuật tại LaptopStore', 'Cơ hội cho các bạn sinh viên trải nghiệm thực tế quy trình kiểm định phần cứng và tư vấn giải pháp công nghệ.', '<p>Cơ hội cho các bạn sinh viên trải nghiệm thực tế quy trình kiểm định phần cứng và tư vấn giải pháp công nghệ.</p><p>Quý khách có thể trải nghiệm trực tiếp sản phẩm và nhận tư vấn cấu hình phù hợp nhất tại hệ thống <strong>LaptopStore</strong> hoặc sử dụng công cụ <strong>So sánh laptop</strong> và <strong>Dự toán trả góp</strong> ngay trên website.</p>', NULL, 'LaptopStore, laptop, tin công nghệ', 'LaptopStore', NULL, NULL, 2, '', 0, 1, 1, 1),
(11, 'Mẹo kéo dài tuổi thọ pin Laptop và sử dụng sạc đúng cách', 'Những thói quen đơn giản giúp hạn chế chai pin và giữ hiệu năng ổn định lâu dài cho chiếc laptop của bạn.', '<p>Những thói quen đơn giản giúp hạn chế chai pin và giữ hiệu năng ổn định lâu dài cho chiếc laptop của bạn.</p><p>Quý khách có thể trải nghiệm trực tiếp sản phẩm và nhận tư vấn cấu hình phù hợp nhất tại hệ thống <strong>LaptopStore</strong> hoặc sử dụng công cụ <strong>So sánh laptop</strong> và <strong>Dự toán trả góp</strong> ngay trên website.</p>', NULL, 'LaptopStore, laptop, tin công nghệ', 'LaptopStore', NULL, NULL, 2, '', 0, 1, 1, 1),
(12, 'So sánh màn hình OLED và IPS trên các dòng Ultrabook thế hệ mới', 'Độ phủ màu DCI-P3, độ tương phản và trải nghiệm thực tế trên ASUS Vivobook OLED, Zenbook OLED và Dell XPS.', '<p>Độ phủ màu DCI-P3, độ tương phản và trải nghiệm thực tế trên ASUS Vivobook OLED, Zenbook OLED và Dell XPS.</p><p>Quý khách có thể trải nghiệm trực tiếp sản phẩm và nhận tư vấn cấu hình phù hợp nhất tại hệ thống <strong>LaptopStore</strong> hoặc sử dụng công cụ <strong>So sánh laptop</strong> và <strong>Dự toán trả góp</strong> ngay trên website.</p>', NULL, 'LaptopStore, laptop, tin công nghệ', 'LaptopStore', NULL, NULL, 2, '', 0, 1, 1, 1),
(13, 'Đánh giá nhanh MacBook Air M3 2024: Mỏng nhẹ, pin bền cả ngày', 'Chip Apple M3 mang lại hiệu năng mượt mà cho công việc văn phòng, chỉnh sửa ảnh nhẹ cùng thiết kế nhôm nguyên khối sang trọng.', '<p>Chip Apple M3 mang lại hiệu năng mượt mà cho công việc văn phòng, chỉnh sửa ảnh nhẹ cùng thiết kế nhôm nguyên khối sang trọng.</p><p>Quý khách có thể trải nghiệm trực tiếp sản phẩm và nhận tư vấn cấu hình phù hợp nhất tại hệ thống <strong>LaptopStore</strong> hoặc sử dụng công cụ <strong>So sánh laptop</strong> và <strong>Dự toán trả góp</strong> ngay trên website.</p>', NULL, 'LaptopStore, laptop, tin công nghệ', 'LaptopStore', NULL, NULL, 2, '', 0, 1, 1, 1),
(14, 'Trên tay ASUS ROG Strix G16: Chiến game AAA mượt mà với RTX 4060', 'Sức mạnh từ Core i7-13650HX kết hợp hệ thống tản nhiệt 3 quạt giúp ROG Strix G16 duy trì FPS ổn định trong thời gian dài.', '<p>Sức mạnh từ Core i7-13650HX kết hợp hệ thống tản nhiệt 3 quạt giúp ROG Strix G16 duy trì FPS ổn định trong thời gian dài.</p><p>Quý khách có thể trải nghiệm trực tiếp sản phẩm và nhận tư vấn cấu hình phù hợp nhất tại hệ thống <strong>LaptopStore</strong> hoặc sử dụng công cụ <strong>So sánh laptop</strong> và <strong>Dự toán trả góp</strong> ngay trên website.</p>', NULL, 'LaptopStore, laptop, tin công nghệ', 'LaptopStore', NULL, NULL, 2, '', 0, 1, 1, 1),
(15, 'Dell XPS 13 Plus 9320: Chuẩn mực Ultrabook cao cấp cho doanh nhân', 'Thiết kế viền siêu mỏng, bàn phím tràn cạnh hiện đại cùng màn hình OLED sắc nét tạo nên đẳng cấp khác biệt.', '<p>Thiết kế viền siêu mỏng, bàn phím tràn cạnh hiện đại cùng màn hình OLED sắc nét tạo nên đẳng cấp khác biệt.</p><p>Quý khách có thể trải nghiệm trực tiếp sản phẩm và nhận tư vấn cấu hình phù hợp nhất tại hệ thống <strong>LaptopStore</strong> hoặc sử dụng công cụ <strong>So sánh laptop</strong> và <strong>Dự toán trả góp</strong> ngay trên website.</p>', NULL, 'LaptopStore, laptop, tin công nghệ', 'LaptopStore', NULL, NULL, 2, '', 0, 1, 1, 1);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_vi_news_logs`
--

CREATE TABLE `nv4_vi_news_logs` (
  `id` mediumint(8) UNSIGNED NOT NULL,
  `sid` mediumint(8) NOT NULL DEFAULT 0,
  `userid` mediumint(8) UNSIGNED NOT NULL DEFAULT 0,
  `log_key` varchar(60) NOT NULL DEFAULT '' COMMENT 'Khóa loại log, tùy vào lập trình',
  `status` tinyint(4) NOT NULL DEFAULT 0,
  `note` varchar(255) NOT NULL DEFAULT '',
  `set_time` int(11) UNSIGNED NOT NULL DEFAULT 0
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_vi_news_rows`
--

CREATE TABLE `nv4_vi_news_rows` (
  `id` int(11) UNSIGNED NOT NULL,
  `catid` smallint(5) UNSIGNED NOT NULL DEFAULT 0,
  `listcatid` varchar(255) NOT NULL DEFAULT '',
  `topicid` smallint(5) UNSIGNED NOT NULL DEFAULT 0,
  `admin_id` mediumint(8) UNSIGNED NOT NULL DEFAULT 0,
  `author` varchar(250) DEFAULT '',
  `sourceid` mediumint(8) NOT NULL DEFAULT 0,
  `addtime` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `edittime` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `status` tinyint(4) NOT NULL DEFAULT 1,
  `weight` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `publtime` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `exptime` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `archive` tinyint(1) UNSIGNED NOT NULL DEFAULT 0,
  `title` varchar(250) NOT NULL DEFAULT '',
  `alias` varchar(250) NOT NULL DEFAULT '',
  `hometext` text NOT NULL,
  `homeimgfile` varchar(255) DEFAULT '',
  `homeimgalt` varchar(255) DEFAULT '',
  `homeimgthumb` tinyint(4) NOT NULL DEFAULT 0,
  `inhome` tinyint(1) UNSIGNED NOT NULL DEFAULT 0,
  `allowed_comm` varchar(255) DEFAULT '',
  `allowed_rating` tinyint(1) UNSIGNED NOT NULL DEFAULT 0,
  `external_link` tinyint(1) UNSIGNED NOT NULL DEFAULT 0,
  `hitstotal` mediumint(8) UNSIGNED NOT NULL DEFAULT 0,
  `hitscm` mediumint(8) UNSIGNED NOT NULL DEFAULT 0,
  `total_rating` int(11) NOT NULL DEFAULT 0,
  `click_rating` int(11) NOT NULL DEFAULT 0
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `nv4_vi_news_rows`
--

INSERT INTO `nv4_vi_news_rows` (`id`, `catid`, `listcatid`, `topicid`, `admin_id`, `author`, `sourceid`, `addtime`, `edittime`, `status`, `weight`, `publtime`, `exptime`, `archive`, `title`, `alias`, `hometext`, `homeimgfile`, `homeimgalt`, `homeimgthumb`, `inhome`, `allowed_comm`, `allowed_rating`, `external_link`, `hitstotal`, `hitscm`, `total_rating`, `click_rating`) VALUES
(1, 1, '1,5,7', 0, 1, 'LaptopStore', 1, 1274989177, 1275318126, 1, 1, 1274989140, 0, 2, 'LaptopStore khai trương showroom trải nghiệm Laptop Gaming & Văn phòng mới', 'laptopstore-khai-truong-showroom-moi', 'Không gian trải nghiệm hàng trăm mẫu laptop mới nhất từ ASUS, Acer, Dell, Lenovo, HP, MSI và Apple chính thức đi vào hoạt động.', 'laptops/asus-rog-strix-g16.jpg', 'LaptopStore khai trương showroom trải nghiệm Laptop Gaming & Văn phòng mới', 2, 1, '6', 1, 0, 2, 0, 0, 0),
(2, 7, '1,7', 0, 1, 'LaptopStore', 7, 1453192444, 1453192444, 1, 12, 1453192444, 0, 2, 'Ưu đãi trả góp 0% lãi suất dành cho sinh viên và nhân viên văn phòng', 'uu-dai-tra-gop-0-phan-tram-cho-sinh-vien', 'Sở hữu ngay laptop học tập và làm việc chỉ từ 20% trả trước, duyệt hồ sơ nhanh trong 15 phút tại LaptopStore.', 'laptops/macbook-air-m3-2024.jpg', 'Ưu đãi trả góp 0% lãi suất dành cho sinh viên và nhân viên văn phòng', 2, 1, '6', 1, 0, 13, 0, 0, 0),
(3, 4, '4', 0, 1, 'LaptopStore', 2, 1453192400, 1453192400, 1, 11, 1453192400, 0, 2, 'LaptopStore tuyển dụng Kỹ thuật viên phần cứng & cài đặt phần mềm', 'tuyen-dung-ky-thuat-vien-phan-cung-laptop', 'Cơ hội làm việc trong môi trường công nghệ năng động, thu nhập hấp dẫn cùng nhiều chế độ đãi ngộ tại LaptopStore.', 'laptops/lenovo-thinkpad-e14-gen-5.jpg', 'LaptopStore tuyển dụng Kỹ thuật viên phần cứng & cài đặt phần mềm', 2, 1, '6', 1, 0, 0, 0, 0, 0),
(4, 4, '4', 0, 1, 'LaptopStore', 0, 1445391089, 1445394192, 1, 5, 1445391060, 0, 2, 'LaptopStore tuyển dụng Chuyên viên tư vấn bán hàng Laptop', 'tuyen-dung-chuyen-vien-tu-van-ban-hang', 'Đam mê công nghệ và yêu thích các dòng laptop mới nhất? Hãy gia nhập đội ngũ tư vấn chuyên nghiệp của LaptopStore.', 'laptops/dell-xps-13-plus-9320.jpg', 'LaptopStore tuyển dụng Chuyên viên tư vấn bán hàng Laptop', 2, 1, '6', 1, 0, 0, 0, 0, 0),
(5, 4, '4', 0, 1, 'LaptopStore', 0, 1445391090, 1445394193, 1, 6, 1445391060, 0, 2, 'LaptopStore tuyển dụng Nhân viên Marketing & Content Công nghệ', 'tuyen-dung-nhan-vien-marketing-cong-nghe', 'Cùng LaptopStore xây dựng các bài đánh giá sản phẩm, video trên tay và chiến dịch truyền thông sáng tạo.', 'laptops/asus-zenbook-14-oled.jpg', 'LaptopStore tuyển dụng Nhân viên Marketing & Content Công nghệ', 2, 1, '6', 1, 0, 0, 0, 0, 0),
(6, 1, '1,6', 0, 1, 'LaptopStore', 3, 1322685920, 1322686042, 1, 2, 1322685920, 0, 2, 'Top 5 Laptop Gaming bán chạy nhất tháng tại LaptopStore', 'top-5-laptop-gaming-ban-chay-nhat', 'ASUS ROG Strix G16, Acer Nitro 5 Tiger, Lenovo Legion 5 Pro và MSI Katana 15 dẫn đầu doanh số nhờ hiệu năng RTX vượt trội.', 'laptops/acer-nitro-5-tiger.jpg', 'Top 5 Laptop Gaming bán chạy nhất tháng tại LaptopStore', 2, 1, '6', 1, 0, 1, 0, 0, 0),
(7, 1, '1', 0, 1, 'LaptopStore', 4, 1445309676, 1445309676, 1, 3, 1445309520, 0, 2, 'Hướng dẫn chọn mua Laptop theo đúng nhu cầu học tập và đồ họa', 'huong-dan-chon-mua-laptop-theo-nhu-cau', 'Phân biệt nhanh cấu hình CPU Intel Gen 13, AMD Ryzen 7000 và Apple M3 giúp bạn chọn đúng mẫu máy tối ưu chi phí.', 'laptops/lenovo-ideapad-slim-5-14.jpg', 'Hướng dẫn chọn mua Laptop theo đúng nhu cầu học tập và đồ họa', 2, 1, '4', 1, 0, 2, 0, 0, 0),
(8, 4, '4', 0, 1, 'LaptopStore', 0, 1445391061, 1445394203, 1, 4, 1445391000, 0, 2, 'LaptopStore tuyển dụng Nhân viên Chăm sóc khách hàng & Bảo hành', 'tuyen-dung-nhan-vien-cham-soc-khach-hang', 'Tiếp nhận, hỗ trợ tra cứu bảo hành và đồng hành cùng khách hàng trong suốt quá trình sử dụng sản phẩm.', 'laptops/hp-15s-fq5.jpg', 'LaptopStore tuyển dụng Nhân viên Chăm sóc khách hàng & Bảo hành', 2, 1, '4', 1, 0, 0, 0, 0, 0),
(9, 1, '1,4', 0, 1, 'LaptopStore', 0, 1445391118, 1445394180, 1, 7, 1445391060, 0, 2, 'Chương trình vệ sinh Laptop & tra keo tản nhiệt miễn phí cuối tuần', 've-sinh-laptop-mien-phi-cuoi-tuan', 'Khách hàng mang máy đến hệ thống LaptopStore vào thứ 7 và Chủ nhật hàng tuần sẽ được vệ sinh, kiểm tra máy hoàn toàn miễn phí.', 'laptops/asus-tuf-gaming-a15-fa507.jpg', 'Chương trình vệ sinh Laptop & tra keo tản nhiệt miễn phí cuối tuần', 2, 1, '4', 1, 0, 0, 0, 0, 0),
(10, 4, '4', 0, 1, 'LaptopStore', 0, 1445391135, 1445394444, 1, 8, 1445391120, 0, 2, 'Chương trình thực tập sinh Kinh doanh & Kỹ thuật tại LaptopStore', 'chuong-trinh-thuc-tap-sinh-tai-laptopstore', 'Cơ hội cho các bạn sinh viên trải nghiệm thực tế quy trình kiểm định phần cứng và tư vấn giải pháp công nghệ.', 'laptops/lenovo-ideapad-slim-3-15iru8.jpg', 'Chương trình thực tập sinh Kinh doanh & Kỹ thuật tại LaptopStore', 2, 1, '4', 1, 0, 0, 0, 0, 0),
(11, 1, '1', 0, 1, 'LaptopStore', 0, 1445391182, 1445394133, 1, 9, 1445391120, 0, 2, 'Mẹo kéo dài tuổi thọ pin Laptop và sử dụng sạc đúng cách', 'meo-keo-dai-tuoi-tho-pin-laptop', 'Những thói quen đơn giản giúp hạn chế chai pin và giữ hiệu năng ổn định lâu dài cho chiếc laptop của bạn.', 'laptops/lg-gram-14-2023.jpg', 'Mẹo kéo dài tuổi thọ pin Laptop và sử dụng sạc đúng cách', 2, 1, '4', 1, 0, 0, 0, 0, 0),
(12, 1, '1,3', 0, 1, 'LaptopStore', 0, 1445391217, 1445393997, 1, 10, 1445391180, 0, 2, 'So sánh màn hình OLED và IPS trên các dòng Ultrabook thế hệ mới', 'so-sanh-man-hinh-oled-va-ips-tren-laptop', 'Độ phủ màu DCI-P3, độ tương phản và trải nghiệm thực tế trên ASUS Vivobook OLED, Zenbook OLED và Dell XPS.', 'laptops/asus-vivobook-15-oled.jpg', 'So sánh màn hình OLED và IPS trên các dòng Ultrabook thế hệ mới', 2, 1, '4', 1, 0, 1, 0, 0, 0),
(13, 2, '2', 0, 1, 'LaptopStore', 0, 1453194455, 1453194455, 1, 13, 1453194455, 0, 2, 'Đánh giá nhanh MacBook Air M3 2024: Mỏng nhẹ, pin bền cả ngày', 'danh-gia-nhanh-macbook-air-m3-2024', 'Chip Apple M3 mang lại hiệu năng mượt mà cho công việc văn phòng, chỉnh sửa ảnh nhẹ cùng thiết kế nhôm nguyên khối sang trọng.', 'laptops/macbook-air-m3-2024.jpg', 'Đánh giá nhanh MacBook Air M3 2024: Mỏng nhẹ, pin bền cả ngày', 2, 1, '4', 1, 0, 2, 0, 0, 0),
(14, 2, '2', 0, 1, 'LaptopStore', 0, 1501837620, 1501837620, 1, 14, 1501837620, 0, 2, 'Trên tay ASUS ROG Strix G16: Chiến game AAA mượt mà với RTX 4060', 'tren-tay-asus-rog-strix-g16-rtx-4060', 'Sức mạnh từ Core i7-13650HX kết hợp hệ thống tản nhiệt 3 quạt giúp ROG Strix G16 duy trì FPS ổn định trong thời gian dài.', 'laptops/asus-rog-strix-g16.jpg', 'Trên tay ASUS ROG Strix G16: Chiến game AAA mượt mà với RTX 4060', 2, 1, '4', 1, 1, 2, 0, 0, 0),
(15, 2, '2', 0, 1, 'LaptopStore', 0, 1510215907, 1510215907, 1, 15, 1510215907, 0, 2, 'Dell XPS 13 Plus 9320: Chuẩn mực Ultrabook cao cấp cho doanh nhân', 'dell-xps-13-plus-9320-ultrabook-cao-cap', 'Thiết kế viền siêu mỏng, bàn phím tràn cạnh hiện đại cùng màn hình OLED sắc nét tạo nên đẳng cấp khác biệt.', 'laptops/dell-xps-13-plus-9320.jpg', 'Dell XPS 13 Plus 9320: Chuẩn mực Ultrabook cao cấp cho doanh nhân', 2, 1, '4', 1, 1, 2, 0, 0, 0);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_vi_news_row_histories`
--

CREATE TABLE `nv4_vi_news_row_histories` (
  `id` int(11) UNSIGNED NOT NULL,
  `new_id` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `historytime` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `catid` smallint(5) UNSIGNED NOT NULL DEFAULT 0,
  `listcatid` varchar(255) NOT NULL DEFAULT '',
  `topicid` smallint(5) UNSIGNED NOT NULL DEFAULT 0,
  `admin_id` mediumint(8) UNSIGNED NOT NULL DEFAULT 0 COMMENT 'ID người đăng',
  `author` varchar(250) NOT NULL DEFAULT '',
  `sourceid` mediumint(8) UNSIGNED NOT NULL DEFAULT 0,
  `publtime` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `exptime` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `archive` tinyint(1) UNSIGNED NOT NULL DEFAULT 0,
  `title` varchar(250) NOT NULL DEFAULT '',
  `alias` varchar(250) NOT NULL DEFAULT '',
  `hometext` text NOT NULL,
  `homeimgfile` varchar(255) DEFAULT '',
  `homeimgalt` varchar(255) DEFAULT '',
  `inhome` tinyint(1) UNSIGNED NOT NULL DEFAULT 0,
  `allowed_comm` varchar(255) DEFAULT '',
  `allowed_rating` tinyint(1) UNSIGNED NOT NULL DEFAULT 0,
  `external_link` tinyint(1) UNSIGNED NOT NULL DEFAULT 0,
  `titlesite` varchar(255) NOT NULL DEFAULT '',
  `description` text NOT NULL,
  `bodyhtml` longtext NOT NULL,
  `voicedata` text DEFAULT NULL COMMENT 'Data giọng đọc json',
  `keywords` varchar(255) DEFAULT '',
  `sourcetext` varchar(255) DEFAULT '',
  `files` text DEFAULT NULL,
  `tags` text DEFAULT NULL,
  `internal_authors` varchar(255) NOT NULL DEFAULT '',
  `imgposition` tinyint(1) NOT NULL DEFAULT 1,
  `layout_func` varchar(100) DEFAULT '',
  `copyright` tinyint(1) NOT NULL DEFAULT 0,
  `allowed_send` tinyint(1) NOT NULL DEFAULT 0,
  `allowed_print` tinyint(1) NOT NULL DEFAULT 0,
  `allowed_save` tinyint(1) NOT NULL DEFAULT 0,
  `changed_fields` text NOT NULL COMMENT 'Các field thay đổi'
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Lịch sử bài viết';

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_vi_news_sources`
--

CREATE TABLE `nv4_vi_news_sources` (
  `sourceid` mediumint(8) UNSIGNED NOT NULL,
  `title` varchar(250) NOT NULL DEFAULT '',
  `link` varchar(255) DEFAULT '',
  `logo` varchar(255) DEFAULT '',
  `weight` mediumint(8) UNSIGNED NOT NULL DEFAULT 0,
  `add_time` int(11) UNSIGNED NOT NULL,
  `edit_time` int(11) UNSIGNED NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `nv4_vi_news_sources`
--

INSERT INTO `nv4_vi_news_sources` (`sourceid`, `title`, `link`, `logo`, `weight`, `add_time`, `edit_time`) VALUES
(1, 'Báo Hà Nội Mới', 'http://hanoimoi.com.vn', '', 1, 1274989177, 1274989177),
(2, 'VINADES.,JSC', 'https://vinades.vn', '', 2, 1274989787, 1274989787),
(3, 'Báo điện tử Dân Trí', 'http://dantri.com.vn', '', 3, 1322685396, 1322685396),
(4, 'Bộ Thông tin và Truyền thông', 'http://http://mic.gov.vn', '', 4, 1445309676, 1445309676);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_vi_news_tags`
--

CREATE TABLE `nv4_vi_news_tags` (
  `tid` mediumint(8) UNSIGNED NOT NULL,
  `numnews` mediumint(8) NOT NULL DEFAULT 0,
  `title` varchar(250) NOT NULL DEFAULT '',
  `alias` varchar(250) NOT NULL DEFAULT '',
  `image` varchar(255) DEFAULT '',
  `description` text DEFAULT NULL,
  `keywords` varchar(255) DEFAULT ''
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `nv4_vi_news_tags`
--

INSERT INTO `nv4_vi_news_tags` (`tid`, `numnews`, `title`, `alias`, `image`, `description`, `keywords`) VALUES
(1, 0, '', 'nguồn-mở', '', '', 'nguồn mở'),
(2, 0, '', 'quen-thuộc', '', '', 'quen thuộc'),
(3, 0, '', 'cộng-đồng', '', '', 'cộng đồng'),
(4, 0, '', 'việt-nam', '', '', 'việt nam'),
(5, 0, '', 'hoạt-động', '', '', 'hoạt động'),
(6, 0, '', 'tin-tức', '', '', 'tin tức'),
(7, 1, '', 'thương-mại-điện', '', '', 'thương mại điện'),
(8, 0, '', 'điện-tử', '', '', 'điện tử'),
(9, 13, '', 'nukeviet', '', '', 'nukeviet'),
(10, 8, '', 'vinades', '', '', 'vinades'),
(11, 3, '', 'lập-trình-viên', '', '', 'lập trình viên'),
(12, 3, '', 'chuyên-viên-đồ-họa', '', '', 'chuyên viên đồ họa'),
(13, 3, '', 'php', '', '', 'php'),
(14, 2, '', 'mysql', '', '', 'mysql'),
(15, 1, '', 'nhân-tài-đất-việt-2011', '', '', 'nhân tài đất việt 2011'),
(16, 9, '', 'mã-nguồn-mở', '', '', 'mã nguồn mở'),
(17, 2, '', 'nukeviet4', '', '', 'nukeviet4'),
(18, 1, '', 'mail', '', '', 'mail'),
(19, 1, '', 'fpt', '', '', 'fpt'),
(20, 1, '', 'smtp', '', '', 'smtp'),
(21, 1, '', 'bootstrap', '', '', 'bootstrap'),
(22, 1, '', 'block', '', '', 'block'),
(23, 1, '', 'modules', '', '', 'modules'),
(24, 2, '', 'banner', '', '', 'banner'),
(25, 1, '', 'liên-kết', '', '', 'liên kết'),
(26, 2, '', 'hosting', '', '', 'hosting'),
(27, 1, '', 'hỗ-trợ', '', '', 'hỗ trợ'),
(28, 1, '', 'hợp-tác', '', '', 'hợp tác'),
(29, 1, '', 'tốc-độ', '', '', 'tốc độ'),
(30, 2, '', 'website', '', '', 'website'),
(31, 1, '', 'bảo-mật', '', '', 'bảo mật'),
(32, 4, '', 'giáo-dục', '', '', 'giáo dục'),
(33, 1, '', 'edu-gate', '', '', 'edu gate'),
(34, 2, '', 'lập-trình', '', '', 'lập trình'),
(35, 1, '', 'logo', '', '', 'logo'),
(36, 1, '', 'code', '', '', 'code'),
(37, 1, '', 'thực-tập', '', '', 'thực tập'),
(38, 1, '', 'kinh-doanh', '', '', 'kinh doanh'),
(39, 1, '', 'nhân-viên', '', '', 'nhân viên'),
(40, 1, '', 'bộ-gd&đt', '', '', 'Bộ GD&ĐT'),
(41, 1, '', 'module', '', '', 'module'),
(42, 1, '', 'php-nuke', '', '', 'php-nuke');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_vi_news_tags_id`
--

CREATE TABLE `nv4_vi_news_tags_id` (
  `id` int(11) NOT NULL,
  `tid` mediumint(9) NOT NULL,
  `keyword` varchar(65) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `nv4_vi_news_tags_id`
--

INSERT INTO `nv4_vi_news_tags_id` (`id`, `tid`, `keyword`) VALUES
(1, 7, 'thương mại điện'),
(1, 9, 'nukeviet'),
(1, 41, 'module'),
(1, 16, 'mã nguồn mở'),
(1, 42, 'php-nuke'),
(2, 16, 'mã nguồn mở'),
(2, 9, 'nukeviet'),
(2, 17, 'nukeviet4'),
(2, 10, 'vinades'),
(2, 24, 'banner'),
(2, 25, 'liên kết'),
(2, 26, 'hosting'),
(2, 27, 'hỗ trợ'),
(2, 28, 'hợp tác'),
(3, 10, 'vinades'),
(3, 9, 'nukeviet'),
(3, 11, 'lập trình viên'),
(3, 12, 'chuyên viên đồ họa'),
(3, 13, 'php'),
(3, 14, 'mysql'),
(4, 10, 'vinades'),
(4, 34, 'lập trình'),
(4, 35, 'logo'),
(4, 24, 'banner'),
(4, 30, 'website'),
(4, 36, 'code'),
(4, 13, 'php'),
(5, 16, 'mã nguồn mở'),
(5, 10, 'vinades'),
(5, 34, 'lập trình'),
(5, 9, 'nukeviet'),
(6, 15, 'Nhân tài đất Việt 2011'),
(6, 16, 'mã nguồn mở'),
(6, 9, 'nukeviet'),
(7, 16, 'mã nguồn mở'),
(7, 9, 'nukeviet'),
(7, 40, 'Bộ GD&ĐT'),
(7, 32, 'giáo dục'),
(8, 38, 'kinh doanh'),
(8, 9, 'nukeviet'),
(8, 32, 'giáo dục'),
(8, 39, 'nhân viên'),
(9, 37, 'thực tập'),
(9, 10, 'vinades'),
(9, 12, 'chuyên viên đồ họa'),
(9, 11, 'lập trình viên'),
(9, 9, 'nukeviet'),
(9, 16, 'mã nguồn mở'),
(10, 16, 'mã nguồn mở'),
(10, 10, 'vinades'),
(10, 9, 'nukeviet'),
(10, 11, 'lập trình viên'),
(10, 12, 'chuyên viên đồ họa'),
(11, 9, 'nukeviet'),
(11, 16, 'mã nguồn mở'),
(11, 32, 'giáo dục'),
(12, 9, 'nukeviet'),
(12, 32, 'giáo dục'),
(12, 33, 'edu gate'),
(13, 17, 'nukeviet4'),
(13, 9, 'nukeviet'),
(13, 10, 'vinades'),
(13, 13, 'php'),
(13, 14, 'mysql'),
(13, 18, 'mail'),
(13, 19, 'fpt'),
(13, 20, 'smtp'),
(13, 21, 'bootstrap'),
(13, 22, 'block'),
(13, 23, 'modules'),
(13, 16, 'mã nguồn mở');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_vi_news_tmp`
--

CREATE TABLE `nv4_vi_news_tmp` (
  `id` mediumint(8) UNSIGNED NOT NULL,
  `admin_id` int(11) NOT NULL DEFAULT 0,
  `time_edit` int(11) NOT NULL,
  `time_late` int(11) NOT NULL,
  `ip` varchar(50) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_vi_news_topics`
--

CREATE TABLE `nv4_vi_news_topics` (
  `topicid` smallint(5) UNSIGNED NOT NULL,
  `title` varchar(250) NOT NULL DEFAULT '',
  `alias` varchar(250) NOT NULL DEFAULT '',
  `image` varchar(255) DEFAULT '',
  `description` varchar(255) DEFAULT '',
  `weight` smallint(5) NOT NULL DEFAULT 0,
  `keywords` text DEFAULT NULL,
  `add_time` int(11) NOT NULL DEFAULT 0,
  `edit_time` int(11) NOT NULL DEFAULT 0
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `nv4_vi_news_topics`
--

INSERT INTO `nv4_vi_news_topics` (`topicid`, `title`, `alias`, `image`, `description`, `weight`, `keywords`, `add_time`, `edit_time`) VALUES
(1, 'NukeViet 4', 'NukeViet-4', '', 'NukeViet 4', 1, 'NukeViet 4', 1445396011, 1445396011);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_vi_news_voices`
--

CREATE TABLE `nv4_vi_news_voices` (
  `id` smallint(4) UNSIGNED NOT NULL,
  `voice_key` varchar(50) NOT NULL DEFAULT '' COMMENT 'Khóa dùng trong Api sau này',
  `title` varchar(250) NOT NULL DEFAULT '',
  `description` text NOT NULL,
  `add_time` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `edit_time` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `weight` smallint(4) UNSIGNED NOT NULL DEFAULT 0,
  `status` tinyint(4) NOT NULL DEFAULT 1 COMMENT '0: Dừng, 1: Hoạt động'
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_vi_page`
--

CREATE TABLE `nv4_vi_page` (
  `id` mediumint(8) UNSIGNED NOT NULL,
  `title` varchar(250) NOT NULL,
  `alias` varchar(250) NOT NULL,
  `image` varchar(255) DEFAULT '',
  `imagealt` varchar(255) DEFAULT '',
  `imageposition` tinyint(1) UNSIGNED NOT NULL DEFAULT 0,
  `description` text DEFAULT NULL,
  `bodytext` mediumtext NOT NULL,
  `keywords` text DEFAULT NULL,
  `socialbutton` tinyint(4) NOT NULL DEFAULT 0,
  `activecomm` varchar(255) DEFAULT '',
  `layout_func` varchar(100) DEFAULT '',
  `weight` smallint(4) NOT NULL DEFAULT 0,
  `admin_id` mediumint(8) UNSIGNED NOT NULL DEFAULT 0,
  `add_time` int(11) NOT NULL DEFAULT 0,
  `edit_time` int(11) NOT NULL DEFAULT 0,
  `status` tinyint(1) UNSIGNED NOT NULL DEFAULT 0,
  `hitstotal` mediumint(8) UNSIGNED NOT NULL DEFAULT 0,
  `hot_post` tinyint(1) UNSIGNED NOT NULL DEFAULT 0
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_vi_page_config`
--

CREATE TABLE `nv4_vi_page_config` (
  `config_name` varchar(30) NOT NULL,
  `config_value` varchar(255) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `nv4_vi_page_config`
--

INSERT INTO `nv4_vi_page_config` (`config_name`, `config_value`) VALUES
('viewtype', '0'),
('facebookapi', ''),
('per_page', '20'),
('news_first', '0'),
('related_articles', '5'),
('copy_page', '0'),
('alias_lower', '1'),
('socialbutton', 'facebook,twitter');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_vi_referer_stats`
--

CREATE TABLE `nv4_vi_referer_stats` (
  `host` varchar(250) NOT NULL,
  `total` int(11) NOT NULL DEFAULT 0,
  `month01` int(11) NOT NULL DEFAULT 0,
  `month02` int(11) NOT NULL DEFAULT 0,
  `month03` int(11) NOT NULL DEFAULT 0,
  `month04` int(11) NOT NULL DEFAULT 0,
  `month05` int(11) NOT NULL DEFAULT 0,
  `month06` int(11) NOT NULL DEFAULT 0,
  `month07` int(11) NOT NULL DEFAULT 0,
  `month08` int(11) NOT NULL DEFAULT 0,
  `month09` int(11) NOT NULL DEFAULT 0,
  `month10` int(11) NOT NULL DEFAULT 0,
  `month11` int(11) NOT NULL DEFAULT 0,
  `month12` int(11) NOT NULL DEFAULT 0,
  `last_update` int(11) NOT NULL DEFAULT 0
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_vi_searchkeys`
--

CREATE TABLE `nv4_vi_searchkeys` (
  `id` varchar(32) NOT NULL DEFAULT '',
  `skey` varchar(250) NOT NULL,
  `total` int(11) NOT NULL DEFAULT 0,
  `search_engine` varchar(50) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_vi_siteterms`
--

CREATE TABLE `nv4_vi_siteterms` (
  `id` mediumint(8) UNSIGNED NOT NULL,
  `title` varchar(250) NOT NULL,
  `alias` varchar(250) NOT NULL,
  `image` varchar(255) DEFAULT '',
  `imagealt` varchar(255) DEFAULT '',
  `imageposition` tinyint(1) UNSIGNED NOT NULL DEFAULT 0,
  `description` text DEFAULT NULL,
  `bodytext` mediumtext NOT NULL,
  `keywords` text DEFAULT NULL,
  `socialbutton` tinyint(4) NOT NULL DEFAULT 0,
  `activecomm` varchar(255) DEFAULT '',
  `layout_func` varchar(100) DEFAULT '',
  `weight` smallint(4) NOT NULL DEFAULT 0,
  `admin_id` mediumint(8) UNSIGNED NOT NULL DEFAULT 0,
  `add_time` int(11) NOT NULL DEFAULT 0,
  `edit_time` int(11) NOT NULL DEFAULT 0,
  `status` tinyint(1) UNSIGNED NOT NULL DEFAULT 0,
  `hitstotal` mediumint(8) UNSIGNED NOT NULL DEFAULT 0,
  `hot_post` tinyint(1) UNSIGNED NOT NULL DEFAULT 0
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `nv4_vi_siteterms`
--

INSERT INTO `nv4_vi_siteterms` (`id`, `title`, `alias`, `image`, `imagealt`, `imageposition`, `description`, `bodytext`, `keywords`, `socialbutton`, `activecomm`, `layout_func`, `weight`, `admin_id`, `add_time`, `edit_time`, `status`, `hitstotal`, `hot_post`) VALUES
(1, 'Chính sách bảo mật (Quyền riêng tư)', 'privacy', '', '', 0, 'Tài liệu này cung cấp cho bạn (người truy cập và sử dụng website) chính sách liên quan đến bảo mật và quyền riêng tư của bạn', '<strong><a id=\"index\" name=\"index\"></a>Danh mục</strong><br /> <a href=\"#1\">Điều 1: Thu thập thông tin</a><br /> <a href=\"#2\">Điều 2: Lưu trữ &amp; Bảo vệ thông tin</a><br /> <a href=\"#3\">Điều 3: Sử dụng thông tin </a><br /> <a href=\"#4\">Điều 4: Tiếp nhận thông tin từ các đối tác </a><br /> <a href=\"#5\">Điều 5: Chia sẻ thông tin với bên thứ ba</a><br /> <a href=\"#6\">Điều 6: Thay đổi chính sách bảo mật</a>  <hr  /> <h2><a id=\"1\" name=\"1\"></a>Điều 1: Thu thập thông tin</h2>  <h3>1.1. Thu thập tự động:</h3>  <div>Hệ thống này được xây dựng bằng mã nguồn NukeViet. Như mọi website hiện đại khác, chúng tôi sẽ thu thập địa chỉ IP và các thông tin web tiêu chuẩn khác của bạn như: loại trình duyệt, các trang bạn truy cập trong quá trình sử dụng dịch vụ, thông tin về máy tính &amp; thiết bị mạng v.v… cho mục đích phân tích thông tin phục vụ việc bảo mật và giữ an toàn cho hệ thống.</div>  <h3>1.2. Thu thập từ các khai báo của chính bạn:</h3>  <div>Các thông tin do bạn khai báo cho chúng tôi trong quá trình làm việc như: đăng ký tài khoản, liên hệ với chúng tôi... cũng sẽ được chúng tôi lưu trữ phục vụ công việc chăm sóc khách hàng sau này.</div>  <h3>1.3. Thu thập thông tin thông qua việc đặt cookies:</h3>  <p>Như mọi website hiện đại khác, khi bạn truy cập website, chúng tôi (hoặc các công cụ theo dõi hoặc thống kê hoạt động của website do các đối tác cung cấp) sẽ đặt một số File dữ liệu gọi là Cookies lên đĩa cứng hoặc bộ nhớ máy tính của bạn.</p>  <p>Một trong số những Cookies này có thể tồn tại lâu để thuận tiện cho bạn trong quá trình sử dụng, ví dụ như: lưu Email của bạn trong trang đăng nhập để bạn không phải nhập lại v.v…</p>  <h3>1.4. Thu thập và lưu trữ thông tin trong quá khứ:</h3>  <p>Bạn có thể thay đổi thông tin cá nhân của mình bất kỳ lúc nào bằng cách sử dụng chức năng tương ứng. Tuy nhiên chúng tôi sẽ lưu lại những thông tin bị thay đổi để chống các hành vi xóa dấu vết gian lận.</p>  <p style=\"text-align: right;\"><a href=\"#index\">Trở lại danh mục</a></p>  <h2><a id=\"2\" name=\"2\"></a>Điều 2: Lưu trữ &amp; Bảo vệ thông tin</h2>  <div>Hầu hết các thông tin được thu thập sẽ được lưu trữ tại cơ sở dữ liệu của chúng tôi.<br /> <br /> Chúng tôi bảo vệ dữ liệu cá nhân của các bạn bằng các hình thức như: mật khẩu, tường lửa, mã hóa cùng các hình thức thích hợp khác và chỉ cấp phép việc truy cập và xử lý dữ liệu cho các đối tượng phù hợp, ví dụ chính bạn hoặc các nhân viên có trách nhiệm xử lý thông tin với bạn thông qua các bước xác định danh tính phù hợp.<br /> <br /> Mật khẩu của bạn được lưu trữ và bảo vệ bằng phương pháp mã hoá trong cơ sở dữ liệu của hệ thống, vì thế nó rất an toàn. Tuy nhiên, chúng tôi khuyên bạn không nên dùng lại mật khẩu này trên các website khác. Mật khẩu của bạn là cách duy nhất để bạn đăng nhập vào tài khoản thành viên của mình trong website này, vì thế hãy cất giữ nó cẩn thận. Trong mọi trường hợp bạn không nên cung cấp thông tin mật khẩu cho bất kỳ người nào dù là người của chúng tôi, người của NukeViet hay bất kỳ người thứ ba nào khác trừ khi bạn hiểu rõ các rủi ro khi để lộ mật khẩu. Nếu quên mật khẩu, bạn có thể sử dụng chức năng “<a href=\"/users/lostpass/\">Quên mật khẩu</a>” trên website. Để thực hiện việc này, bạn cần phải cung cấp cho hệ thống biết tên thành viên hoặc địa chỉ Email đang sử dụng của mình trong tài khoản, sau đó hệ thống sẽ tạo ra cho bạn mật khẩu mới và gửi đến cho bạn để bạn vẫn có thể đăng nhập vào tài khoản thành viên của mình.  <p style=\"text-align: right;\"><a href=\"#index\">Trở lại danh mục</a></p> </div>  <h2><a id=\"3\" name=\"3\"></a>Điều 3: Sử dụng thông tin</h2>  <p>Thông tin thu thập được sẽ được chúng tôi sử dụng để:</p>  <div>- Cung cấp các dịch vụ hỗ trợ &amp; chăm sóc khách hàng.</div>  <div>- Thực hiện giao dịch thanh toán &amp; gửi các thông báo trong quá trình giao dịch.</div>  <div>- Xử lý khiếu nại, thu phí &amp; giải quyết sự cố.</div>  <div>- Ngăn chặn các hành vi có nguy cơ rủi ro, bị cấm hoặc bất hợp pháp và đảm bảo tuân thủ đúng chính sách “Thỏa thuận người dùng”.</div>  <div>- Đo đạc, tùy biến &amp; cải tiến dịch vụ, nội dung và hình thức của website.</div>  <div>- Gửi bạn các thông tin về chương trình Marketing, các thông báo &amp; chương trình khuyến mại.</div>  <div>- So sánh độ chính xác của thông tin cá nhân của bạn trong quá trình kiểm tra với bên thứ ba.</div>  <p style=\"text-align: right;\"><a href=\"#index\">Trở lại danh mục</a></p>  <h2><a id=\"4\" name=\"4\"></a>Điều 4: Tiếp nhận thông tin từ các đối tác</h2>  <div>Khi sử dụng các công cụ giao dịch và thanh toán thông qua internet, chúng tôi có thể tiếp nhận thêm các thông tin về bạn như địa chỉ username, Email, số tài khoản ngân hàng... Chúng tôi kiểm tra những thông tin này với cơ sở dữ liệu người dùng của mình nhằm xác nhận rằng bạn có phải là khách hàng của chúng tôi hay không nhằm giúp việc thực hiện các dịch vụ cho bạn được thuận lợi.<br /> <br /> Các thông tin tiếp nhận được sẽ được chúng tôi bảo mật như những thông tin mà chúng tôi thu thập được trực tiếp từ bạn.</div>  <p style=\"text-align: right;\"><a href=\"#index\">Trở lại danh mục</a></p>  <h2><a id=\"5\" name=\"5\"></a>Điều 5: Chia sẻ thông tin với bên thứ ba</h2>  <p>Chúng tôi sẽ không chia sẻ thông tin cá nhân, thông tin tài chính... của bạn cho các bên thứ 3 trừ khi được sự đồng ý của chính bạn hoặc khi chúng tôi buộc phải tuân thủ theo các quy định pháp luật hoặc khi có yêu cầu từ cơ quan công quyền có thẩm quyền.</p>  <p style=\"text-align: right;\"><a href=\"#index\">Trở lại danh mục</a></p>  <h2><a id=\"6\" name=\"6\"></a>Điều 6: Thay đổi chính sách bảo mật</h2>  <p>Chính sách Bảo mật này có thể thay đổi theo thời gian. Chúng tôi sẽ không giảm quyền của bạn theo Chính sách Bảo mật này mà không có sự đồng ý rõ ràng của bạn. Chúng tôi sẽ đăng bất kỳ thay đổi Chính sách Bảo mật nào trên trang này và, nếu những thay đổi này quan trọng, chúng tôi sẽ cung cấp thông báo nổi bật hơn (bao gồm, đối với một số dịch vụ nhất định, thông báo bằng email về các thay đổi của Chính sách Bảo mật).</p>  <p style=\"text-align: right;\"><a href=\"#index\">Trở lại danh mục</a></p>  <p style=\"text-align: right;\">Chính sách bảo mật mặc định này được xây dựng cho <a href=\"https://nukeviet.vn\" target=\"_blank\">NukeViet CMS</a>, được tham khảo từ website <a href=\"http://webnhanh.vn/vi/thiet-ke-web/detail/Chinh-sach-bao-mat-Quyen-rieng-tu-Privacy-Policy-2147/\">webnhanh.vn</a></p>', '', 0, '4', '', 1, 1, 1795017340, 1795017340, 1, 0, 0),
(2, 'Điều khoản và điều kiện sử dụng', 'terms-and-conditions', '', '', 0, 'Đây là các điều khoản và điều kiện áp dụng cho website này. Truy cập và sử dụng website tức là bạn đã đồng ý với các quy định này.', '<div>Cảm ơn bạn đã sử dụng. Xin vui lòng đọc các Điều khoản một cách cẩn thận, và <a href=\"/contact/\">liên hệ</a> với chúng tôi nếu bạn có bất kỳ câu hỏi. Bằng việc truy cập hoặc sử dụng website của chúng tôi, bạn đồng ý bị ràng buộc bởi các <a href=\"/siteterms/terms-and-conditions.html\">Điều khoản và điều kiện</a> sử dụng cũng như <a href=\"/siteterms/privacy.html\">Chính sách bảo mật</a> của chúng tôi. Nếu không đồng ý với các quy định này, bạn vui lòng ngưng sử dụng website.<br /> <br /> <strong><a id=\"index\" name=\"index\"></a>Danh mục</strong><br /> <a href=\"#1\">Điều 1: Điều khoản liên quan đến phần mềm vận hành website</a><br /> <a href=\"#2\">Điều 2: Giới hạn cho việc sử dụng Website và các tài liệu trên website</a><br /> <a href=\"#3\">Điều 3: Sử dụng thương hiệu</a><br /> <a href=\"#4\">Điều 4: Các hành vi bị nghiêm cấm</a><br /> <a href=\"#5\">Điều 5: Các đường liên kết đến các website khác</a><br /> <a href=\"#6\">Điều 6: Từ chối bảo đảm</a><br /> <a href=\"#7\">Điều 7: Luật áp dụng và cơ quan giải quyết tranh chấp</a><br /> <a href=\"#8\">Điều 8: Thay đổi điều khoản và điều kiện sử dụng</a></div>  <hr  /> <h2><a id=\"1\" name=\"1\"></a>Điều khoản liên quan đến phần mềm vận hành website</h2>  <p>- Website của chúng tôi sử dụng hệ thống NukeViet, là giải pháp về website/ cổng thông tin nguồn mở được phát hành theo giấy phép bản quyền phần mềm tự do nguồn mở “<a href=\"http://www.gnu.org/licenses/old-licenses/gpl-2.0.html\" target=\"_blank\">GNU General Public License</a>” (viết tắt là GNU/GPL hay GPL) và có thể tải về miễn phí tại trang web <a href=\"http://www.nukeviet.vn\" target=\"_blank\">www.nukeviet.vn</a>.<br /> - Website này do chúng tôi sở hữu, điều hành và duy trì. NukeViet (hiểu ở đây là “hệ thống NukeViet” (bao gồm nhân hệ thống NukeViet và các sản phẩm phái sinh như NukeViet CMS, NukeViet Portal, <a href=\"http://edu.nukeviet.vn\" target=\"_blank\">NukeViet Edu Gate</a>...), “www.nukeviet.vn”, “tổ chức NukeViet”, “ban điều hành NukeViet”, &quot;Ban Quản Trị NukeViet&quot; và nói chung là những gì liên quan đến NukeViet...) không liên quan gì đến việc chúng tôi điều hành website cũng như quy định bạn được phép làm và không được phép làm gì trên website này.<br /> - Hệ thống NukeViet là bộ mã nguồn được phát triển để xây dựng các website/ cổng thông tin trên mạng. Chúng tôi (chủ sở hữu, điều hành và duy trì website này) không hỗ trợ và khẳng định hay ngụ ý về việc có liên quan đến NukeViet. Để biết thêm nhiều thông tin về NukeViet, hãy ghé thăm website của NukeViet tại địa chỉ: <a href=\"https://nukeviet.vn\" target=\"_blank\">https://nukeviet.vn</a>.</p>  <p style=\"text-align: right;\"><a href=\"#index\">Trở lại danh mục</a></p>  <h2><a id=\"2\" name=\"2\"></a>Giới hạn cho việc sử dụng Website và các tài liệu trên website</h2>  <p>- Tất cả các quyền liên quan đến tất cả tài liệu và thông tin được hiển thị và/ hoặc được tạo ra sẵn cho Website này (ví dụ như những tài liệu được cung cấp để tải về) được quản lý, sở hữu hoặc được cho phép sử dụng bởi chúng tôi hoặc chủ sở hữu tương ứng với giấy phép tương ứng. Việc sử dụng các tài liệu và thông tin phải được tuân thủ theo giấy phép tương ứng được áp dụng cho chúng.<br /> - Ngoại trừ các tài liệu được cấp phép rõ ràng dưới dạng giấy phép tư liệu mở&nbsp;Creative Commons (gọi là giấy phép CC) cho phép bạn khai thác và chia sẻ theo quy định của giấy phép tư liệu mở, đối với các loại tài liệu không ghi giấy phép rõ ràng thì bạn không được phép sử dụng (bao gồm nhưng không giới hạn việc sao chép, chỉnh sửa toàn bộ hay một phần, đăng tải, phân phối, cấp phép, bán và xuất bản) bất cứ tài liệu nào mà không có sự cho phép trước bằng văn bản của chúng tôi ngoại trừ việc sử dụng cho mục đích cá nhân, nội bộ, phi thương mại.<br /> - Một số tài liệu hoặc thông tin có những điều khoản và điều kiện áp dụng riêng cho chúng không phải là giấy phép tư liệu mở, trong trường hợp như vậy, bạn được yêu cầu phải chấp nhận các điều khoản và điều kiện đó khi truy cập vào các tài liệu và thông tin này.</p>  <p style=\"text-align: right;\"><a href=\"#index\">Trở lại danh mục</a></p>  <h2><a id=\"3\" name=\"3\"></a>Sử dụng thương hiệu</h2>  <p>- VINADES.,JSC, NukeViet và thương hiệu gắn với NukeViet (ví dụ NukeViet CMS, NukeViet Portal, NukeViet Edu Gate...), logo công ty VINADES thuộc sở hữu của Công ty cổ phần phát triển nguồn mở Việt Nam.<br /> - Những tên sản phẩm, tên dịch vụ khác, logo và/ hoặc những tên công ty được sử dụng trong Website này là những tài sản đã được đăng ký độc quyền và được giữ bản quyền bởi những người sở hữu và/ hoặc người cấp phép tương ứng.</p>  <p style=\"text-align: right;\"><a href=\"#index\">Trở lại danh mục</a></p>  <h2><a id=\"4\" name=\"4\"></a>Các hành vi bị nghiêm cấm</h2>  <p>Người truy cập website này không được thực hiện những hành vi dưới đây khi sử dụng website:<br /> - Xâm phạm các quyền hợp pháp (bao gồm nhưng không giới hạn đối với các quyền riêng tư và chung) của người khác.<br /> - Gây ra sự thiệt hại hoặc bất lợi cho người khác.<br /> - Làm xáo trộn trật tự công cộng.<br /> - Hành vi liên quan đến tội phạm.<br /> - Tải lên hoặc phát tán thông tin riêng tư của tổ chức, cá nhân khác mà không được sự chấp thuận của họ.<br /> - Sử dụng Website này vào mục đích thương mại mà chưa được sự cho phép của chúng tôi.<br /> - Nói xấu, làm nhục, phỉ báng người khác.<br /> - Tải lên các tập tin chứa virus hoặc các tập tin bị hư mà có thể gây thiệt hại đến sự vận hành của máy tính khác.<br /> - Những hoạt động có khả năng ảnh hưởng đến hoạt động bình thường của website.<br /> - Những hoạt động mà chúng tôi cho là không thích hợp.<br /> - Những hoạt động bất hợp pháp hoặc bị cấm bởi pháp luật hiện hành.</p>  <p style=\"text-align: right;\"><a href=\"#index\">Trở lại danh mục</a></p>  <h2><a id=\"5\" name=\"5\"></a>Các đường liên kết đến các website khác</h2>  <p>- Các website của các bên thứ ba (không phải các trang do chúng tôi quản lý) được liên kết đến hoặc từ website này (&quot;Các website khác&quot;) được điều hành và duy trì hoàn toàn độc lập bởi các bên thứ ba đó và không nằm trong quyền điều khiển và/hoặc giám sát của chúng tôi. Việc truy cập các website khác phải được tuân thủ theo các điều khoản và điều kiện quy định bởi ban điều hành của website đó.<br /> - Chúng tôi không chịu trách nhiệm cho sự mất mát hoặc thiệt hại do việc truy cập và sử dụng các website bên ngoài, và bạn phải chịu mọi rủi ro khi truy cập các website đó.<br /> - Không có nội dung nào trong Website này thể hiện như một sự đảm bảo của chúng tôi về nội dung của các website khác và các sản phẩm và/ hoặc các dịch vụ xuất hiện và/ hoặc được cung cấp tại các website khác.</p>  <p style=\"text-align: right;\"><a href=\"#index\">Trở lại danh mục</a></p>  <h2><a id=\"6\" name=\"6\"></a>Từ chối bảo đảm</h2>  <p>NGOẠI TRỪ PHẠM VI BỊ CẤM THEO LUẬT PHÁP HIỆN HÀNH, CHÚNG TÔI SẼ:<br /> - KHÔNG CHỊU TRÁCH NHIỆM HAY BẢO ĐẢM, MỘT CÁCH RÕ RÀNG HAY NGỤ Ý, BAO GỒM SỰ BẢO ĐẢM VỀ TÍNH CHÍNH XÁC, MỨC ĐỘ TIN CẬY, HOÀN THIỆN, PHÙ HỢP CHO MỤC ĐÍCH CỤ THỂ, SỰ KHÔNG XÂM PHẠM QUYỀN CỦA BÊN THỨ 3 VÀ/HOẶC TÍNH AN TOÀN CỦA NỘI DỤNG WEBSITE NÀY, VÀ NHỮNG TUYÊN BỐ, ĐẢM BẢO CÓ LIÊN QUAN.<br /> - KHÔNG CHỊU TRÁCH NHIỆM CHO BẤT KỲ SỰ THIỆT HẠI HAY MẤT MÁT PHÁT SINH TỪ VIỆC TRUY CẬP VÀ SỬ DỤNG WEBSITE HAY VIỆC KHÔNG THỂ SỬ DỤNG WEBSITE.<br /> - CHÚNG TÔI CÓ THỂ THAY ĐỔI VÀ/HOẶC THAY THẾ NỘI DUNG CỦA WEBSITE NÀY, HOẶC TẠM HOÃN HOẶC NGƯNG CUNG CẤP CÁC DỊCH VỤ QUA WEBSITE NÀY VÀO BẤT KỲ THỜI ĐIỂM NÀO MÀ KHÔNG CẦN THÔNG BÁO TRƯỚC. CHÚNG TÔI SẼ KHÔNG CHỊU TRÁCH NHIỆM CHO BẤT CỨ THIỆT HẠI NÀO PHÁT SINH DO SỰ THAY ĐỔI HOẶC THAY THẾ NỘI DUNG CỦA WEBSITE.</p>  <p style=\"text-align: right;\"><a href=\"#index\">Trở lại danh mục</a></p>  <h2><a id=\"7\" name=\"7\"></a>Luật áp dụng và cơ quan giải quyết tranh chấp</h2>  <p>- Các Điều Khoản và Điều Kiện này được điều chỉnh và giải thích theo luật của Việt Nam trừ khi có điều khoản khác được cung cấp thêm. Tất cả tranh chấp phát sinh liên quan đến website này và các Điều Khoản và Điều Kiện sử dụng này sẽ được giải quyết tại các tòa án ở Việt Nam.<br /> - Nếu một phần nào đó của các Điều Khoản và Điều Kiện bị xem là không có giá trị, vô hiệu, hoặc không áp dụng được vì lý do nào đó, phần đó được xem như là phần riêng biệt và không ảnh hưởng đến tính hiệu lực của phần còn lại.<br /> - Trong trường hợp có sự mâu thuẫn giữa bản Tiếng Anh và bản Tiếng Việt của bản Điều Khoản và Điều Kiện này, bản Tiếng Việt sẽ được ưu tiên áp dụng.</p>  <p style=\"text-align: right;\"><a href=\"#index\">Trở lại danh mục</a></p>  <h2><a id=\"8\" name=\"8\"></a>Thay đổi điều khoản và điều kiện sử dụng</h2>  <div>Điều khoản và điều kiện sử dụng có thể thay đổi theo thời gian. Chúng tôi bảo lưu quyền thay đổi hoặc sửa đổi bất kỳ điều khoản và điều kiện cũng như các quy định khác, bất cứ lúc nào và theo ý mình. Chúng tôi sẽ có thông báo trên website khi có sự thay đổi. Tiếp tục sử dụng trang web này sau khi đăng các thay đổi tức là bạn đã chấp nhận các thay đổi đó. <p style=\"text-align: right;\"><a href=\"#index\">Trở lại danh mục</a></p> </div>', '', 0, '4', '', 2, 1, 1795017340, 1795017340, 1, 0, 0);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_vi_siteterms_config`
--

CREATE TABLE `nv4_vi_siteterms_config` (
  `config_name` varchar(30) NOT NULL,
  `config_value` varchar(255) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `nv4_vi_siteterms_config`
--

INSERT INTO `nv4_vi_siteterms_config` (`config_name`, `config_value`) VALUES
('viewtype', '0'),
('facebookapi', ''),
('per_page', '20'),
('news_first', '0'),
('related_articles', '5'),
('copy_page', '0'),
('alias_lower', '1'),
('socialbutton', 'facebook,twitter');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_vi_tragop_orders`
--

CREATE TABLE `nv4_vi_tragop_orders` (
  `id` int(11) UNSIGNED NOT NULL,
  `customer_name` varchar(255) NOT NULL DEFAULT '',
  `customer_phone` varchar(20) NOT NULL DEFAULT '',
  `laptop_name` varchar(255) NOT NULL DEFAULT '',
  `laptop_price` bigint(20) UNSIGNED NOT NULL DEFAULT 0,
  `prepay_percent` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `months` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `monthly_payment` bigint(20) UNSIGNED NOT NULL DEFAULT 0,
  `created_at` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `status` tinyint(4) NOT NULL DEFAULT 0
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `nv4_vi_tragop_orders`
--

INSERT INTO `nv4_vi_tragop_orders` (`id`, `customer_name`, `customer_phone`, `laptop_name`, `laptop_price`, `prepay_percent`, `months`, `monthly_payment`, `created_at`, `status`) VALUES
(5, 'Hieu vui ve', '0976370126', 'Laptop 100', 20000000, 30, 12, 1166667, 1795021710, 1),
(6, 'Hieu vui ve', '0976370126', 'Laptop 100', 20000000, 30, 12, 1166667, 1795022866, 1),
(8, 'Hieu vui ve', '0976370126', 'MacBook Pro 14 M3 Pro (18GB / 512GB SSD)', 47990000, 40, 9, 3199333, 1795541951, 1),
(9, 'Võ Tá Học', '0976370126', 'MacBook Pro 14 M3 Pro (18GB / 512GB SSD)', 47990000, 20, 12, 3199333, 1796054134, 0),
(10, 'Võ Tá Học', '0976370126', 'MacBook Pro 14 M3 Pro (18GB / 512GB SSD)', 47990000, 20, 12, 3199333, 1796054213, 0),
(11, 'Võ Tá Học', '0976370126', 'MacBook Pro 14 M3 Pro (18GB / 512GB SSD)', 47990000, 20, 12, 3199333, 1796054215, 0),
(12, 'Võ Tá Học', '0976370126', 'MacBook Pro 14 M3 Pro (18GB / 512GB SSD)', 47990000, 70, 6, 2399500, 1796054226, 0),
(13, 'Võ Tá Học', '0976370126', 'MacBook Pro 14 M3 Pro (18GB / 512GB SSD)', 47990000, 70, 6, 2399500, 1796054243, 0),
(14, 'Võ Tá Học', '0976370126', 'MacBook Pro 14 M3 Pro (18GB / 512GB SSD)', 47990000, 70, 6, 2399500, 1796054296, 0),
(15, 'Võ Tá Học', '123456789', 'ASUS Vivobook 15 OLED (i5-13500H / 16GB / 512GB)', 16990000, 20, 6, 2265333, 1796054312, 0);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_vi_tuvan_log`
--

CREATE TABLE `nv4_vi_tuvan_log` (
  `id` int(11) UNSIGNED NOT NULL,
  `userid` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `query` varchar(500) NOT NULL DEFAULT '',
  `parsed` text NOT NULL,
  `top_ids` varchar(100) NOT NULL DEFAULT '',
  `addtime` int(11) UNSIGNED NOT NULL DEFAULT 0
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `nv4_vi_tuvan_log`
--

INSERT INTO `nv4_vi_tuvan_log` (`id`, `userid`, `query`, `parsed`, `top_ids`, `addtime`) VALUES
(1, 1, 'Mình là sinh viên, cần máy nhẹ pin trâu đi học cả ngày, dưới 20 triệu', '{\"purposes\":{\"hoc_tap\":1},\"budget\":{\"mode\":\"max_hard\",\"min\":null,\"max\":20000000},\"priorities\":[\"nhe\",\"pin\"],\"max_weight\":null,\"screen_inch\":null,\"exclude_brands\":[],\"prefer_lines\":[],\"vague\":false}', '18,17,15,19,16', 1796033244),
(2, 1, 'Mình làm thiết kế đồ hoạ, dùng Photoshop với Premiere, ngân sách 35 củ', '{\"purposes\":{\"do_hoa\":1},\"budget\":{\"mode\":\"max\",\"min\":null,\"max\":35000000},\"priorities\":[],\"max_weight\":null,\"screen_inch\":null,\"exclude_brands\":[],\"prefer_lines\":[],\"vague\":false}', '5,26,1,29,22', 1796033363),
(3, 1, 'Em cần một chiếc máy nhẹ, pin trâu để đi học cả ngày, dưới 20 triệu.', '{\"purposes\":{\"hoc_tap\":1},\"budget\":{\"mode\":\"max_hard\",\"min\":null,\"max\":20000000},\"priorities\":[\"nhe\",\"pin\"],\"max_weight\":null,\"screen_inch\":null,\"exclude_brands\":[],\"prefer_lines\":[],\"vague\":false}', '18,17,15,19,16', 1796036729),
(4, 1, 'Ngân sách 8 triệu có máy nào không?', '{\"purposes\":[],\"budget\":{\"mode\":\"max\",\"min\":null,\"max\":8000000},\"priorities\":[],\"max_weight\":null,\"screen_inch\":null,\"exclude_brands\":[],\"prefer_lines\":[],\"vague\":false}', '10,28,5,26,9', 1796036743),
(5, 1, 'Cần laptop 2 trong 1 cảm ứng, giá tầm 17tr', '{\"purposes\":[],\"budget\":{\"mode\":\"approx\",\"min\":null,\"max\":17000000},\"priorities\":[],\"max_weight\":null,\"screen_inch\":null,\"exclude_brands\":[],\"prefer_lines\":[],\"vague\":false}', '16', 1796036779),
(6, 1, 'Cần laptop 2 trong 1 cảm ứng, giá tầm 17tr', '{\"purposes\":[],\"budget\":{\"mode\":\"approx\",\"min\":null,\"max\":17000000},\"priorities\":[],\"max_weight\":null,\"screen_inch\":null,\"exclude_brands\":[],\"prefer_lines\":[],\"vague\":false}', '16', 1796036793),
(7, 1, 'Cho em hỏi laptop nào tốt nhất ạ', '{\"purposes\":[],\"budget\":{\"mode\":\"none\",\"min\":null,\"max\":null},\"priorities\":[],\"max_weight\":null,\"screen_inch\":null,\"exclude_brands\":[],\"prefer_lines\":[],\"vague\":true}', '18,8,17,15,6', 1796036805),
(8, 1, 'Tui là lập trình viên backend, cần gõ phím sướng, tầm 20tr, ưu tiên ThinkPad', '{\"purposes\":{\"lap_trinh\":1},\"budget\":{\"mode\":\"approx\",\"min\":null,\"max\":20000000},\"priorities\":[\"ban_phim\"],\"max_weight\":null,\"screen_inch\":null,\"exclude_brands\":[],\"prefer_lines\":[\"thinkpad\"],\"vague\":false}', '18,19,15,20,8', 1796040244),
(9, 1, 'can laptop choi game dc, ngan sach khoang 20tr', '{\"purposes\":{\"gaming\":1},\"budget\":{\"mode\":\"approx\",\"min\":null,\"max\":20000000},\"priorities\":[],\"max_weight\":null,\"screen_inch\":null,\"exclude_brands\":[],\"prefer_lines\":[],\"vague\":false}', '21,2,20,22,18', 1796040541),
(10, 1, 'can laptop choi game dc, ngan sach khoang 20tr', '{\"purposes\":{\"gaming\":1},\"budget\":{\"mode\":\"approx\",\"min\":null,\"max\":20000000},\"priorities\":[],\"max_weight\":null,\"screen_inch\":null,\"exclude_brands\":[],\"prefer_lines\":[],\"vague\":false}', '21,2,20,22,18', 1796040593),
(11, 1, 'can laptop choi game dc, ngan sach khoang 20tr', '{\"purposes\":{\"gaming\":1},\"budget\":{\"mode\":\"approx\",\"min\":null,\"max\":20000000},\"priorities\":[],\"max_weight\":null,\"screen_inch\":null,\"exclude_brands\":[],\"prefer_lines\":[],\"vague\":false}', '21,2,20,22,18', 1796040601),
(12, 1, 'can laptop choi game dc, ngan sach khoang 20tr', '{\"purposes\":{\"gaming\":1},\"budget\":{\"mode\":\"approx\",\"min\":null,\"max\":20000000},\"priorities\":[],\"max_weight\":null,\"screen_inch\":null,\"exclude_brands\":[],\"prefer_lines\":[],\"vague\":false}', '21,2,20,22,18', 1796040610),
(13, 1, 'can laptop choi game dc, ngan sach khoang 20tr', '{\"purposes\":{\"gaming\":1},\"budget\":{\"mode\":\"approx\",\"min\":null,\"max\":20000000},\"priorities\":[],\"max_weight\":null,\"screen_inch\":null,\"exclude_brands\":[],\"prefer_lines\":[],\"vague\":false}', '21,2,20,22,18', 1796040629),
(14, 1, 'can laptop choi game dc, ngan sach khoang 20tr', '{\"purposes\":{\"gaming\":1},\"budget\":{\"mode\":\"approx\",\"min\":null,\"max\":20000000},\"priorities\":[],\"max_weight\":null,\"screen_inch\":null,\"exclude_brands\":[],\"prefer_lines\":[],\"vague\":false}', '21,2,20,22,18', 1796040970),
(15, 1, 'Mình là sinh viên, cần máy nhẹ pin trâu đi học cả ngày, dưới 20 triệu', '{\"purposes\":{\"hoc_tap\":1},\"budget\":{\"mode\":\"max_hard\",\"min\":null,\"max\":20000000},\"priorities\":[\"nhe\",\"pin\"],\"max_weight\":null,\"screen_inch\":null,\"exclude_brands\":[],\"prefer_lines\":[],\"vague\":false}', '18,17,15,19,16', 1796040977),
(16, 1, 'Mình là sinh viên, cần máy nhẹ pin trâu đi học cả ngày, dưới 20 triệu', '{\"purposes\":{\"hoc_tap\":1},\"budget\":{\"mode\":\"max_hard\",\"min\":null,\"max\":20000000},\"priorities\":[\"nhe\",\"pin\"],\"max_weight\":null,\"screen_inch\":null,\"exclude_brands\":[],\"prefer_lines\":[],\"vague\":false}', '18,17,15,19,16', 1796041199),
(17, 1, 'Mình làm thiết kế đồ hoạ, dùng Photoshop với Premiere, ngân sách 35 củ', '{\"purposes\":{\"do_hoa\":1},\"budget\":{\"mode\":\"max\",\"min\":null,\"max\":35000000},\"priorities\":[],\"max_weight\":null,\"screen_inch\":null,\"exclude_brands\":[],\"prefer_lines\":[],\"vague\":false}', '5,26,1,29,22', 1796041206),
(18, 1, 'Mình làm thiết kế đồ hoạ, dùng Photoshop với Premiere, ngân sách 35 củ', '{\"purposes\":{\"do_hoa\":1},\"budget\":{\"mode\":\"max\",\"min\":null,\"max\":35000000},\"priorities\":[],\"max_weight\":null,\"screen_inch\":null,\"exclude_brands\":[],\"prefer_lines\":[],\"vague\":false}', '5,26,1,29,22', 1796041216),
(19, 1, 'Mình là sinh viên, cần máy nhẹ pin trâu đi học cả ngày, dưới 20 triệu', '{\"purposes\":{\"hoc_tap\":1},\"budget\":{\"mode\":\"max_hard\",\"min\":null,\"max\":20000000},\"priorities\":[\"nhe\",\"pin\"],\"max_weight\":null,\"screen_inch\":null,\"exclude_brands\":[],\"prefer_lines\":[],\"vague\":false}', '18,17,15,19,16', 1796041349),
(20, 1, 'Mình là sinh viên, cần máy nhẹ pin trâu đi học cả ngày, dưới 20 triệu', '{\"purposes\":{\"hoc_tap\":1},\"budget\":{\"mode\":\"max_hard\",\"min\":null,\"max\":20000000},\"priorities\":[\"nhe\",\"pin\"],\"max_weight\":null,\"screen_inch\":null,\"exclude_brands\":[],\"prefer_lines\":[],\"vague\":false}', '18,17,15,19,16', 1796041397),
(21, 1, 'Mình làm thiết kế đồ hoạ, dùng Photoshop với Premiere, ngân sách 35 củ', '{\"purposes\":{\"do_hoa\":1},\"budget\":{\"mode\":\"max\",\"min\":null,\"max\":35000000},\"priorities\":[],\"max_weight\":null,\"screen_inch\":null,\"exclude_brands\":[],\"prefer_lines\":[],\"vague\":false}', '5,26,1,29,22', 1796041934),
(22, 1, 'Mình làm thiết kế đồ hoạ, dùng Photoshop với Premiere, ngân sách 35 củ', '{\"purposes\":{\"do_hoa\":1},\"budget\":{\"mode\":\"max\",\"min\":null,\"max\":35000000},\"priorities\":[],\"max_weight\":null,\"screen_inch\":null,\"exclude_brands\":[],\"prefer_lines\":[],\"vague\":false}', '5,26,1,29,22', 1796537838);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_vi_voting`
--

CREATE TABLE `nv4_vi_voting` (
  `vid` smallint(5) UNSIGNED NOT NULL,
  `question` varchar(250) NOT NULL,
  `link` varchar(255) DEFAULT '',
  `acceptcm` int(2) NOT NULL DEFAULT 1,
  `active_captcha` tinyint(1) UNSIGNED NOT NULL DEFAULT 0,
  `admin_id` mediumint(8) UNSIGNED NOT NULL DEFAULT 0,
  `groups_view` varchar(255) DEFAULT '',
  `publ_time` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `exp_time` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `act` tinyint(1) UNSIGNED NOT NULL DEFAULT 0,
  `vote_one` tinyint(1) UNSIGNED NOT NULL DEFAULT 0 COMMENT '0 cho phép vote nhiều lần 1 cho phép vote 1 lần'
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `nv4_vi_voting`
--

INSERT INTO `nv4_vi_voting` (`vid`, `question`, `link`, `acceptcm`, `active_captcha`, `admin_id`, `groups_view`, `publ_time`, `exp_time`, `act`, `vote_one`) VALUES
(2, 'Bạn biết gì về NukeViet 4?', '', 1, 0, 1, '6', 1795017340, 0, 1, 0),
(3, 'Lợi ích của phần mềm nguồn mở là gì?', '', 1, 0, 1, '6', 1795017340, 0, 1, 0);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_vi_voting_rows`
--

CREATE TABLE `nv4_vi_voting_rows` (
  `id` mediumint(8) UNSIGNED NOT NULL,
  `vid` smallint(5) UNSIGNED NOT NULL,
  `title` varchar(245) NOT NULL DEFAULT '',
  `url` varchar(255) DEFAULT '',
  `hitstotal` int(11) UNSIGNED NOT NULL DEFAULT 0
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `nv4_vi_voting_rows`
--

INSERT INTO `nv4_vi_voting_rows` (`id`, `vid`, `title`, `url`, `hitstotal`) VALUES
(5, 2, 'Một bộ sourcecode cho web hoàn toàn mới.', '', 0),
(6, 2, 'Mã nguồn mở, sử dụng miễn phí.', '', 0),
(7, 2, 'Sử dụng HTML5, CSS3 và hỗ trợ Ajax', '', 0),
(8, 2, 'Tất cả các ý kiến trên', '', 0),
(9, 3, 'Liên tục được cải tiến, sửa đổi bởi cả thế giới.', '', 0),
(10, 3, 'Được sử dụng miễn phí không mất tiền.', '', 0),
(11, 3, 'Được tự do khám phá, sửa đổi theo ý thích.', '', 0),
(12, 3, 'Phù hợp để học tập, nghiên cứu vì được tự do sửa đổi theo ý thích.', '', 0),
(13, 3, 'Tất cả các ý kiến trên', '', 0);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nv4_vi_voting_voted`
--

CREATE TABLE `nv4_vi_voting_voted` (
  `vid` smallint(5) UNSIGNED NOT NULL,
  `voted` text DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Chỉ mục cho các bảng đã đổ
--

--
-- Chỉ mục cho bảng `nv4_authors`
--
ALTER TABLE `nv4_authors`
  ADD PRIMARY KEY (`admin_id`);

--
-- Chỉ mục cho bảng `nv4_authors_api_credential`
--
ALTER TABLE `nv4_authors_api_credential`
  ADD UNIQUE KEY `credential_ident` (`credential_ident`),
  ADD UNIQUE KEY `credential_secret` (`credential_secret`),
  ADD KEY `admin_id` (`admin_id`);

--
-- Chỉ mục cho bảng `nv4_authors_api_role`
--
ALTER TABLE `nv4_authors_api_role`
  ADD PRIMARY KEY (`role_id`);

--
-- Chỉ mục cho bảng `nv4_authors_config`
--
ALTER TABLE `nv4_authors_config`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `keyname` (`keyname`);

--
-- Chỉ mục cho bảng `nv4_authors_module`
--
ALTER TABLE `nv4_authors_module`
  ADD PRIMARY KEY (`mid`),
  ADD UNIQUE KEY `module` (`module`);

--
-- Chỉ mục cho bảng `nv4_authors_oauth`
--
ALTER TABLE `nv4_authors_oauth`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `admin_id` (`admin_id`,`oauth_server`,`oauth_uid`),
  ADD KEY `oauth_email` (`oauth_email`);

--
-- Chỉ mục cho bảng `nv4_banners_click`
--
ALTER TABLE `nv4_banners_click`
  ADD PRIMARY KEY (`id`),
  ADD KEY `bid` (`bid`),
  ADD KEY `click_day` (`click_day`),
  ADD KEY `click_ip` (`click_ip`),
  ADD KEY `click_country` (`click_country`),
  ADD KEY `click_browse_key` (`click_browse_key`),
  ADD KEY `click_os_key` (`click_os_key`);

--
-- Chỉ mục cho bảng `nv4_banners_plans`
--
ALTER TABLE `nv4_banners_plans`
  ADD PRIMARY KEY (`id`),
  ADD KEY `title` (`title`);

--
-- Chỉ mục cho bảng `nv4_banners_rows`
--
ALTER TABLE `nv4_banners_rows`
  ADD PRIMARY KEY (`id`),
  ADD KEY `pid` (`pid`),
  ADD KEY `clid` (`clid`);

--
-- Chỉ mục cho bảng `nv4_config`
--
ALTER TABLE `nv4_config`
  ADD UNIQUE KEY `lang` (`lang`,`module`,`config_name`);

--
-- Chỉ mục cho bảng `nv4_cookies`
--
ALTER TABLE `nv4_cookies`
  ADD UNIQUE KEY `cookiename` (`name`,`domain`,`path`),
  ADD KEY `name` (`name`);

--
-- Chỉ mục cho bảng `nv4_counter`
--
ALTER TABLE `nv4_counter`
  ADD UNIQUE KEY `c_type` (`c_type`,`c_val`);

--
-- Chỉ mục cho bảng `nv4_cronjobs`
--
ALTER TABLE `nv4_cronjobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `is_sys` (`is_sys`);

--
-- Chỉ mục cho bảng `nv4_extension_files`
--
ALTER TABLE `nv4_extension_files`
  ADD PRIMARY KEY (`idfile`);

--
-- Chỉ mục cho bảng `nv4_ips`
--
ALTER TABLE `nv4_ips`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `ip` (`ip`,`type`);

--
-- Chỉ mục cho bảng `nv4_language`
--
ALTER TABLE `nv4_language`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `filelang` (`idfile`,`lang_key`,`langtype`);

--
-- Chỉ mục cho bảng `nv4_language_file`
--
ALTER TABLE `nv4_language_file`
  ADD PRIMARY KEY (`idfile`),
  ADD UNIQUE KEY `module` (`module`,`admin_file`);

--
-- Chỉ mục cho bảng `nv4_logs`
--
ALTER TABLE `nv4_logs`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `nv4_notification`
--
ALTER TABLE `nv4_notification`
  ADD PRIMARY KEY (`id`),
  ADD KEY `send_to` (`send_to`),
  ADD KEY `admin_view_allowed` (`admin_view_allowed`),
  ADD KEY `logic_mode` (`logic_mode`);

--
-- Chỉ mục cho bảng `nv4_plugin`
--
ALTER TABLE `nv4_plugin`
  ADD PRIMARY KEY (`pid`),
  ADD UNIQUE KEY `plugin_file` (`plugin_file`);

--
-- Chỉ mục cho bảng `nv4_sessions`
--
ALTER TABLE `nv4_sessions`
  ADD UNIQUE KEY `session_id` (`session_id`),
  ADD KEY `onl_time` (`onl_time`);

--
-- Chỉ mục cho bảng `nv4_setup_extensions`
--
ALTER TABLE `nv4_setup_extensions`
  ADD UNIQUE KEY `title` (`type`,`title`),
  ADD KEY `id` (`id`),
  ADD KEY `type` (`type`);

--
-- Chỉ mục cho bảng `nv4_setup_language`
--
ALTER TABLE `nv4_setup_language`
  ADD PRIMARY KEY (`lang`);

--
-- Chỉ mục cho bảng `nv4_shops_block`
--
ALTER TABLE `nv4_shops_block`
  ADD UNIQUE KEY `bid` (`bid`,`id`);

--
-- Chỉ mục cho bảng `nv4_shops_block_cat`
--
ALTER TABLE `nv4_shops_block_cat`
  ADD PRIMARY KEY (`bid`),
  ADD UNIQUE KEY `vi_alias` (`vi_alias`);

--
-- Chỉ mục cho bảng `nv4_shops_carrier`
--
ALTER TABLE `nv4_shops_carrier`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `nv4_shops_carrier_config`
--
ALTER TABLE `nv4_shops_carrier_config`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `nv4_shops_carrier_config_items`
--
ALTER TABLE `nv4_shops_carrier_config_items`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `nv4_shops_carrier_config_location`
--
ALTER TABLE `nv4_shops_carrier_config_location`
  ADD UNIQUE KEY `cid` (`cid`,`lid`);

--
-- Chỉ mục cho bảng `nv4_shops_catalogs`
--
ALTER TABLE `nv4_shops_catalogs`
  ADD PRIMARY KEY (`catid`),
  ADD UNIQUE KEY `vi_alias` (`vi_alias`),
  ADD KEY `parentid` (`parentid`);

--
-- Chỉ mục cho bảng `nv4_shops_coupons`
--
ALTER TABLE `nv4_shops_coupons`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `nv4_shops_coupons_history`
--
ALTER TABLE `nv4_shops_coupons_history`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `nv4_shops_coupons_product`
--
ALTER TABLE `nv4_shops_coupons_product`
  ADD UNIQUE KEY `cid` (`cid`,`pid`);

--
-- Chỉ mục cho bảng `nv4_shops_discounts`
--
ALTER TABLE `nv4_shops_discounts`
  ADD PRIMARY KEY (`did`),
  ADD KEY `begin_time` (`begin_time`,`end_time`);

--
-- Chỉ mục cho bảng `nv4_shops_field`
--
ALTER TABLE `nv4_shops_field`
  ADD PRIMARY KEY (`fid`),
  ADD UNIQUE KEY `field` (`field`);

--
-- Chỉ mục cho bảng `nv4_shops_field_value_vi`
--
ALTER TABLE `nv4_shops_field_value_vi`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `rows_id` (`rows_id`,`field_id`);

--
-- Chỉ mục cho bảng `nv4_shops_files`
--
ALTER TABLE `nv4_shops_files`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `nv4_shops_files_rows`
--
ALTER TABLE `nv4_shops_files_rows`
  ADD UNIQUE KEY `id_files` (`id_files`,`id_rows`);

--
-- Chỉ mục cho bảng `nv4_shops_group`
--
ALTER TABLE `nv4_shops_group`
  ADD PRIMARY KEY (`groupid`),
  ADD UNIQUE KEY `vi_alias` (`vi_alias`),
  ADD KEY `parentid` (`parentid`);

--
-- Chỉ mục cho bảng `nv4_shops_group_cateid`
--
ALTER TABLE `nv4_shops_group_cateid`
  ADD UNIQUE KEY `groupid` (`groupid`,`cateid`);

--
-- Chỉ mục cho bảng `nv4_shops_group_items`
--
ALTER TABLE `nv4_shops_group_items`
  ADD PRIMARY KEY (`pro_id`,`group_id`),
  ADD KEY `pro_id` (`pro_id`),
  ADD KEY `group_id` (`group_id`);

--
-- Chỉ mục cho bảng `nv4_shops_group_quantity`
--
ALTER TABLE `nv4_shops_group_quantity`
  ADD UNIQUE KEY `pro_id` (`pro_id`,`listgroup`);

--
-- Chỉ mục cho bảng `nv4_shops_location`
--
ALTER TABLE `nv4_shops_location`
  ADD PRIMARY KEY (`id`),
  ADD KEY `parentid` (`parentid`);

--
-- Chỉ mục cho bảng `nv4_shops_money_vi`
--
ALTER TABLE `nv4_shops_money_vi`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `code` (`code`);

--
-- Chỉ mục cho bảng `nv4_shops_orders`
--
ALTER TABLE `nv4_shops_orders`
  ADD PRIMARY KEY (`order_id`),
  ADD UNIQUE KEY `order_code` (`order_code`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `order_time` (`order_time`),
  ADD KEY `shop_id` (`shop_id`);

--
-- Chỉ mục cho bảng `nv4_shops_orders_id`
--
ALTER TABLE `nv4_shops_orders_id`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `orderid` (`order_id`,`id`);

--
-- Chỉ mục cho bảng `nv4_shops_orders_id_group`
--
ALTER TABLE `nv4_shops_orders_id_group`
  ADD UNIQUE KEY `orderid` (`order_i`,`group_id`);

--
-- Chỉ mục cho bảng `nv4_shops_orders_shipping`
--
ALTER TABLE `nv4_shops_orders_shipping`
  ADD PRIMARY KEY (`id`),
  ADD KEY `add_time` (`add_time`);

--
-- Chỉ mục cho bảng `nv4_shops_point`
--
ALTER TABLE `nv4_shops_point`
  ADD PRIMARY KEY (`userid`);

--
-- Chỉ mục cho bảng `nv4_shops_point_history`
--
ALTER TABLE `nv4_shops_point_history`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `nv4_shops_review`
--
ALTER TABLE `nv4_shops_review`
  ADD PRIMARY KEY (`review_id`);

--
-- Chỉ mục cho bảng `nv4_shops_rows`
--
ALTER TABLE `nv4_shops_rows`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `vi_alias` (`vi_alias`),
  ADD KEY `listcatid` (`listcatid`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `publtime` (`publtime`),
  ADD KEY `exptime` (`exptime`);

--
-- Chỉ mục cho bảng `nv4_shops_shops`
--
ALTER TABLE `nv4_shops_shops`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `nv4_shops_shops_carrier`
--
ALTER TABLE `nv4_shops_shops_carrier`
  ADD UNIQUE KEY `shops_id` (`shops_id`,`carrier_id`);

--
-- Chỉ mục cho bảng `nv4_shops_tabs`
--
ALTER TABLE `nv4_shops_tabs`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `nv4_shops_tags_id_vi`
--
ALTER TABLE `nv4_shops_tags_id_vi`
  ADD UNIQUE KEY `sid` (`id`,`tid`),
  ADD KEY `tid` (`tid`);

--
-- Chỉ mục cho bảng `nv4_shops_tags_vi`
--
ALTER TABLE `nv4_shops_tags_vi`
  ADD PRIMARY KEY (`tid`),
  ADD UNIQUE KEY `alias` (`alias`);

--
-- Chỉ mục cho bảng `nv4_shops_template`
--
ALTER TABLE `nv4_shops_template`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `alias` (`alias`);

--
-- Chỉ mục cho bảng `nv4_shops_transaction`
--
ALTER TABLE `nv4_shops_transaction`
  ADD PRIMARY KEY (`transaction_id`),
  ADD KEY `order_id` (`order_id`),
  ADD KEY `payment_id` (`payment_id`);

--
-- Chỉ mục cho bảng `nv4_shops_units`
--
ALTER TABLE `nv4_shops_units`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `nv4_shops_warehouse`
--
ALTER TABLE `nv4_shops_warehouse`
  ADD PRIMARY KEY (`wid`);

--
-- Chỉ mục cho bảng `nv4_shops_warehouse_logs`
--
ALTER TABLE `nv4_shops_warehouse_logs`
  ADD PRIMARY KEY (`logid`),
  ADD KEY `wid` (`wid`);

--
-- Chỉ mục cho bảng `nv4_shops_warehouse_logs_group`
--
ALTER TABLE `nv4_shops_warehouse_logs_group`
  ADD PRIMARY KEY (`id`),
  ADD KEY `logid` (`logid`);

--
-- Chỉ mục cho bảng `nv4_shops_weight_vi`
--
ALTER TABLE `nv4_shops_weight_vi`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `code` (`code`);

--
-- Chỉ mục cho bảng `nv4_shops_wishlist`
--
ALTER TABLE `nv4_shops_wishlist`
  ADD PRIMARY KEY (`wid`);

--
-- Chỉ mục cho bảng `nv4_tuvan_specs`
--
ALTER TABLE `nv4_tuvan_specs`
  ADD PRIMARY KEY (`product_id`);

--
-- Chỉ mục cho bảng `nv4_upload_dir`
--
ALTER TABLE `nv4_upload_dir`
  ADD PRIMARY KEY (`did`),
  ADD UNIQUE KEY `name` (`dirname`);

--
-- Chỉ mục cho bảng `nv4_upload_file`
--
ALTER TABLE `nv4_upload_file`
  ADD UNIQUE KEY `did` (`did`,`title`),
  ADD KEY `userid` (`userid`),
  ADD KEY `type` (`type`);

--
-- Chỉ mục cho bảng `nv4_users`
--
ALTER TABLE `nv4_users`
  ADD PRIMARY KEY (`userid`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `md5username` (`md5username`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `idsite` (`idsite`);

--
-- Chỉ mục cho bảng `nv4_users_backupcodes`
--
ALTER TABLE `nv4_users_backupcodes`
  ADD UNIQUE KEY `userid` (`userid`,`code`);

--
-- Chỉ mục cho bảng `nv4_users_config`
--
ALTER TABLE `nv4_users_config`
  ADD PRIMARY KEY (`config`);

--
-- Chỉ mục cho bảng `nv4_users_edit`
--
ALTER TABLE `nv4_users_edit`
  ADD PRIMARY KEY (`userid`);

--
-- Chỉ mục cho bảng `nv4_users_field`
--
ALTER TABLE `nv4_users_field`
  ADD PRIMARY KEY (`fid`),
  ADD UNIQUE KEY `field` (`field`);

--
-- Chỉ mục cho bảng `nv4_users_groups`
--
ALTER TABLE `nv4_users_groups`
  ADD PRIMARY KEY (`group_id`),
  ADD UNIQUE KEY `kalias` (`alias`,`idsite`),
  ADD KEY `exp_time` (`exp_time`);

--
-- Chỉ mục cho bảng `nv4_users_groups_detail`
--
ALTER TABLE `nv4_users_groups_detail`
  ADD UNIQUE KEY `group_id_lang` (`lang`,`group_id`);

--
-- Chỉ mục cho bảng `nv4_users_groups_users`
--
ALTER TABLE `nv4_users_groups_users`
  ADD PRIMARY KEY (`group_id`,`userid`);

--
-- Chỉ mục cho bảng `nv4_users_info`
--
ALTER TABLE `nv4_users_info`
  ADD PRIMARY KEY (`userid`);

--
-- Chỉ mục cho bảng `nv4_users_openid`
--
ALTER TABLE `nv4_users_openid`
  ADD UNIQUE KEY `opid` (`openid`,`opid`),
  ADD KEY `userid` (`userid`),
  ADD KEY `email` (`email`);

--
-- Chỉ mục cho bảng `nv4_users_question`
--
ALTER TABLE `nv4_users_question`
  ADD PRIMARY KEY (`qid`),
  ADD UNIQUE KEY `title` (`title`,`lang`);

--
-- Chỉ mục cho bảng `nv4_users_reg`
--
ALTER TABLE `nv4_users_reg`
  ADD PRIMARY KEY (`userid`),
  ADD UNIQUE KEY `login` (`username`),
  ADD UNIQUE KEY `md5username` (`md5username`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Chỉ mục cho bảng `nv4_vi_about`
--
ALTER TABLE `nv4_vi_about`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `alias` (`alias`);

--
-- Chỉ mục cho bảng `nv4_vi_about_config`
--
ALTER TABLE `nv4_vi_about_config`
  ADD UNIQUE KEY `config_name` (`config_name`);

--
-- Chỉ mục cho bảng `nv4_vi_baohanh_history`
--
ALTER TABLE `nv4_vi_baohanh_history`
  ADD PRIMARY KEY (`id`),
  ADD KEY `warranty_id` (`warranty_id`,`service_date`);

--
-- Chỉ mục cho bảng `nv4_vi_baohanh_requests`
--
ALTER TABLE `nv4_vi_baohanh_requests`
  ADD PRIMARY KEY (`id`),
  ADD KEY `serial_phone` (`serial_number`,`phone`),
  ADD KEY `status_created` (`status`,`created_at`);

--
-- Chỉ mục cho bảng `nv4_vi_baohanh_request_meta`
--
ALTER TABLE `nv4_vi_baohanh_request_meta`
  ADD PRIMARY KEY (`request_id`);

--
-- Chỉ mục cho bảng `nv4_vi_baohanh_warranties`
--
ALTER TABLE `nv4_vi_baohanh_warranties`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `machine_code` (`machine_code`);

--
-- Chỉ mục cho bảng `nv4_vi_blocks_groups`
--
ALTER TABLE `nv4_vi_blocks_groups`
  ADD PRIMARY KEY (`bid`),
  ADD KEY `theme` (`theme`),
  ADD KEY `module` (`module`),
  ADD KEY `position` (`position`),
  ADD KEY `exp_time` (`exp_time`);

--
-- Chỉ mục cho bảng `nv4_vi_blocks_weight`
--
ALTER TABLE `nv4_vi_blocks_weight`
  ADD UNIQUE KEY `bid` (`bid`,`func_id`);

--
-- Chỉ mục cho bảng `nv4_vi_comment`
--
ALTER TABLE `nv4_vi_comment`
  ADD PRIMARY KEY (`cid`),
  ADD KEY `mod_id` (`module`,`area`,`id`),
  ADD KEY `post_time` (`post_time`);

--
-- Chỉ mục cho bảng `nv4_vi_contact_department`
--
ALTER TABLE `nv4_vi_contact_department`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `full_name` (`full_name`),
  ADD UNIQUE KEY `alias` (`alias`);

--
-- Chỉ mục cho bảng `nv4_vi_contact_reply`
--
ALTER TABLE `nv4_vi_contact_reply`
  ADD PRIMARY KEY (`rid`),
  ADD KEY `id` (`id`);

--
-- Chỉ mục cho bảng `nv4_vi_contact_send`
--
ALTER TABLE `nv4_vi_contact_send`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sender_name` (`sender_name`);

--
-- Chỉ mục cho bảng `nv4_vi_contact_supporter`
--
ALTER TABLE `nv4_vi_contact_supporter`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `nv4_vi_freecontent_blocks`
--
ALTER TABLE `nv4_vi_freecontent_blocks`
  ADD PRIMARY KEY (`bid`);

--
-- Chỉ mục cho bảng `nv4_vi_freecontent_rows`
--
ALTER TABLE `nv4_vi_freecontent_rows`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `nv4_vi_menu`
--
ALTER TABLE `nv4_vi_menu`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `title` (`title`);

--
-- Chỉ mục cho bảng `nv4_vi_menu_rows`
--
ALTER TABLE `nv4_vi_menu_rows`
  ADD PRIMARY KEY (`id`),
  ADD KEY `parentid` (`parentid`,`mid`);

--
-- Chỉ mục cho bảng `nv4_vi_modblocks`
--
ALTER TABLE `nv4_vi_modblocks`
  ADD UNIQUE KEY `modblock` (`module_name`,`tag`),
  ADD KEY `module_name` (`module_name`),
  ADD KEY `tag` (`tag`);

--
-- Chỉ mục cho bảng `nv4_vi_modfuncs`
--
ALTER TABLE `nv4_vi_modfuncs`
  ADD PRIMARY KEY (`func_id`),
  ADD UNIQUE KEY `func_name` (`func_name`,`in_module`),
  ADD UNIQUE KEY `alias` (`alias`,`in_module`);

--
-- Chỉ mục cho bảng `nv4_vi_modthemes`
--
ALTER TABLE `nv4_vi_modthemes`
  ADD UNIQUE KEY `func_id` (`func_id`,`layout`,`theme`);

--
-- Chỉ mục cho bảng `nv4_vi_modules`
--
ALTER TABLE `nv4_vi_modules`
  ADD PRIMARY KEY (`title`);

--
-- Chỉ mục cho bảng `nv4_vi_news_1`
--
ALTER TABLE `nv4_vi_news_1`
  ADD PRIMARY KEY (`id`),
  ADD KEY `catid` (`catid`),
  ADD KEY `topicid` (`topicid`),
  ADD KEY `admin_id` (`admin_id`),
  ADD KEY `author` (`author`),
  ADD KEY `title` (`title`),
  ADD KEY `addtime` (`addtime`),
  ADD KEY `edittime` (`edittime`),
  ADD KEY `publtime` (`publtime`),
  ADD KEY `exptime` (`exptime`),
  ADD KEY `status` (`status`);

--
-- Chỉ mục cho bảng `nv4_vi_news_2`
--
ALTER TABLE `nv4_vi_news_2`
  ADD PRIMARY KEY (`id`),
  ADD KEY `catid` (`catid`),
  ADD KEY `topicid` (`topicid`),
  ADD KEY `admin_id` (`admin_id`),
  ADD KEY `author` (`author`),
  ADD KEY `title` (`title`),
  ADD KEY `addtime` (`addtime`),
  ADD KEY `edittime` (`edittime`),
  ADD KEY `publtime` (`publtime`),
  ADD KEY `exptime` (`exptime`),
  ADD KEY `status` (`status`);

--
-- Chỉ mục cho bảng `nv4_vi_news_3`
--
ALTER TABLE `nv4_vi_news_3`
  ADD PRIMARY KEY (`id`),
  ADD KEY `catid` (`catid`),
  ADD KEY `topicid` (`topicid`),
  ADD KEY `admin_id` (`admin_id`),
  ADD KEY `author` (`author`),
  ADD KEY `title` (`title`),
  ADD KEY `addtime` (`addtime`),
  ADD KEY `edittime` (`edittime`),
  ADD KEY `publtime` (`publtime`),
  ADD KEY `exptime` (`exptime`),
  ADD KEY `status` (`status`);

--
-- Chỉ mục cho bảng `nv4_vi_news_4`
--
ALTER TABLE `nv4_vi_news_4`
  ADD PRIMARY KEY (`id`),
  ADD KEY `catid` (`catid`),
  ADD KEY `topicid` (`topicid`),
  ADD KEY `admin_id` (`admin_id`),
  ADD KEY `author` (`author`),
  ADD KEY `title` (`title`),
  ADD KEY `addtime` (`addtime`),
  ADD KEY `edittime` (`edittime`),
  ADD KEY `publtime` (`publtime`),
  ADD KEY `exptime` (`exptime`),
  ADD KEY `status` (`status`);

--
-- Chỉ mục cho bảng `nv4_vi_news_5`
--
ALTER TABLE `nv4_vi_news_5`
  ADD PRIMARY KEY (`id`),
  ADD KEY `catid` (`catid`),
  ADD KEY `topicid` (`topicid`),
  ADD KEY `admin_id` (`admin_id`),
  ADD KEY `author` (`author`),
  ADD KEY `title` (`title`),
  ADD KEY `addtime` (`addtime`),
  ADD KEY `edittime` (`edittime`),
  ADD KEY `publtime` (`publtime`),
  ADD KEY `exptime` (`exptime`),
  ADD KEY `status` (`status`);

--
-- Chỉ mục cho bảng `nv4_vi_news_6`
--
ALTER TABLE `nv4_vi_news_6`
  ADD PRIMARY KEY (`id`),
  ADD KEY `catid` (`catid`),
  ADD KEY `topicid` (`topicid`),
  ADD KEY `admin_id` (`admin_id`),
  ADD KEY `author` (`author`),
  ADD KEY `title` (`title`),
  ADD KEY `addtime` (`addtime`),
  ADD KEY `edittime` (`edittime`),
  ADD KEY `publtime` (`publtime`),
  ADD KEY `exptime` (`exptime`),
  ADD KEY `status` (`status`);

--
-- Chỉ mục cho bảng `nv4_vi_news_7`
--
ALTER TABLE `nv4_vi_news_7`
  ADD PRIMARY KEY (`id`),
  ADD KEY `catid` (`catid`),
  ADD KEY `topicid` (`topicid`),
  ADD KEY `admin_id` (`admin_id`),
  ADD KEY `author` (`author`),
  ADD KEY `title` (`title`),
  ADD KEY `addtime` (`addtime`),
  ADD KEY `edittime` (`edittime`),
  ADD KEY `publtime` (`publtime`),
  ADD KEY `exptime` (`exptime`),
  ADD KEY `status` (`status`);

--
-- Chỉ mục cho bảng `nv4_vi_news_admins`
--
ALTER TABLE `nv4_vi_news_admins`
  ADD UNIQUE KEY `userid` (`userid`,`catid`);

--
-- Chỉ mục cho bảng `nv4_vi_news_author`
--
ALTER TABLE `nv4_vi_news_author`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uid` (`uid`),
  ADD UNIQUE KEY `alias` (`alias`);

--
-- Chỉ mục cho bảng `nv4_vi_news_authorlist`
--
ALTER TABLE `nv4_vi_news_authorlist`
  ADD UNIQUE KEY `id_aid` (`id`,`aid`),
  ADD KEY `aid` (`aid`),
  ADD KEY `alias` (`alias`);

--
-- Chỉ mục cho bảng `nv4_vi_news_block`
--
ALTER TABLE `nv4_vi_news_block`
  ADD UNIQUE KEY `bid` (`bid`,`id`);

--
-- Chỉ mục cho bảng `nv4_vi_news_block_cat`
--
ALTER TABLE `nv4_vi_news_block_cat`
  ADD PRIMARY KEY (`bid`),
  ADD UNIQUE KEY `title` (`title`),
  ADD UNIQUE KEY `alias` (`alias`);

--
-- Chỉ mục cho bảng `nv4_vi_news_cat`
--
ALTER TABLE `nv4_vi_news_cat`
  ADD PRIMARY KEY (`catid`),
  ADD UNIQUE KEY `alias` (`alias`),
  ADD KEY `parentid` (`parentid`),
  ADD KEY `status` (`status`);

--
-- Chỉ mục cho bảng `nv4_vi_news_config_post`
--
ALTER TABLE `nv4_vi_news_config_post`
  ADD PRIMARY KEY (`group_id`);

--
-- Chỉ mục cho bảng `nv4_vi_news_detail`
--
ALTER TABLE `nv4_vi_news_detail`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `nv4_vi_news_logs`
--
ALTER TABLE `nv4_vi_news_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sid` (`sid`),
  ADD KEY `log_key` (`log_key`),
  ADD KEY `status` (`status`),
  ADD KEY `userid` (`userid`);

--
-- Chỉ mục cho bảng `nv4_vi_news_rows`
--
ALTER TABLE `nv4_vi_news_rows`
  ADD PRIMARY KEY (`id`),
  ADD KEY `catid` (`catid`),
  ADD KEY `topicid` (`topicid`),
  ADD KEY `admin_id` (`admin_id`),
  ADD KEY `author` (`author`),
  ADD KEY `title` (`title`),
  ADD KEY `addtime` (`addtime`),
  ADD KEY `edittime` (`edittime`),
  ADD KEY `publtime` (`publtime`),
  ADD KEY `exptime` (`exptime`),
  ADD KEY `status` (`status`);

--
-- Chỉ mục cho bảng `nv4_vi_news_row_histories`
--
ALTER TABLE `nv4_vi_news_row_histories`
  ADD PRIMARY KEY (`id`),
  ADD KEY `new_id` (`new_id`),
  ADD KEY `historytime` (`historytime`),
  ADD KEY `admin_id` (`admin_id`);

--
-- Chỉ mục cho bảng `nv4_vi_news_sources`
--
ALTER TABLE `nv4_vi_news_sources`
  ADD PRIMARY KEY (`sourceid`),
  ADD UNIQUE KEY `title` (`title`);

--
-- Chỉ mục cho bảng `nv4_vi_news_tags`
--
ALTER TABLE `nv4_vi_news_tags`
  ADD PRIMARY KEY (`tid`),
  ADD UNIQUE KEY `alias` (`alias`);

--
-- Chỉ mục cho bảng `nv4_vi_news_tags_id`
--
ALTER TABLE `nv4_vi_news_tags_id`
  ADD UNIQUE KEY `id_tid` (`id`,`tid`),
  ADD KEY `tid` (`tid`);

--
-- Chỉ mục cho bảng `nv4_vi_news_tmp`
--
ALTER TABLE `nv4_vi_news_tmp`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `nv4_vi_news_topics`
--
ALTER TABLE `nv4_vi_news_topics`
  ADD PRIMARY KEY (`topicid`),
  ADD UNIQUE KEY `title` (`title`),
  ADD UNIQUE KEY `alias` (`alias`);

--
-- Chỉ mục cho bảng `nv4_vi_news_voices`
--
ALTER TABLE `nv4_vi_news_voices`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `title` (`title`),
  ADD KEY `weight` (`weight`),
  ADD KEY `status` (`status`);

--
-- Chỉ mục cho bảng `nv4_vi_page`
--
ALTER TABLE `nv4_vi_page`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `alias` (`alias`);

--
-- Chỉ mục cho bảng `nv4_vi_page_config`
--
ALTER TABLE `nv4_vi_page_config`
  ADD UNIQUE KEY `config_name` (`config_name`);

--
-- Chỉ mục cho bảng `nv4_vi_referer_stats`
--
ALTER TABLE `nv4_vi_referer_stats`
  ADD UNIQUE KEY `host` (`host`),
  ADD KEY `total` (`total`);

--
-- Chỉ mục cho bảng `nv4_vi_searchkeys`
--
ALTER TABLE `nv4_vi_searchkeys`
  ADD KEY `id` (`id`),
  ADD KEY `skey` (`skey`),
  ADD KEY `search_engine` (`search_engine`);

--
-- Chỉ mục cho bảng `nv4_vi_siteterms`
--
ALTER TABLE `nv4_vi_siteterms`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `alias` (`alias`);

--
-- Chỉ mục cho bảng `nv4_vi_siteterms_config`
--
ALTER TABLE `nv4_vi_siteterms_config`
  ADD UNIQUE KEY `config_name` (`config_name`);

--
-- Chỉ mục cho bảng `nv4_vi_tragop_orders`
--
ALTER TABLE `nv4_vi_tragop_orders`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `nv4_vi_tuvan_log`
--
ALTER TABLE `nv4_vi_tuvan_log`
  ADD PRIMARY KEY (`id`),
  ADD KEY `addtime` (`addtime`);

--
-- Chỉ mục cho bảng `nv4_vi_voting`
--
ALTER TABLE `nv4_vi_voting`
  ADD PRIMARY KEY (`vid`),
  ADD UNIQUE KEY `question` (`question`);

--
-- Chỉ mục cho bảng `nv4_vi_voting_rows`
--
ALTER TABLE `nv4_vi_voting_rows`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `vid` (`vid`,`title`);

--
-- Chỉ mục cho bảng `nv4_vi_voting_voted`
--
ALTER TABLE `nv4_vi_voting_voted`
  ADD UNIQUE KEY `vid` (`vid`);

--
-- AUTO_INCREMENT cho các bảng đã đổ
--

--
-- AUTO_INCREMENT cho bảng `nv4_authors_api_role`
--
ALTER TABLE `nv4_authors_api_role`
  MODIFY `role_id` smallint(4) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `nv4_authors_config`
--
ALTER TABLE `nv4_authors_config`
  MODIFY `id` mediumint(8) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `nv4_authors_module`
--
ALTER TABLE `nv4_authors_module`
  MODIFY `mid` mediumint(8) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT cho bảng `nv4_authors_oauth`
--
ALTER TABLE `nv4_authors_oauth`
  MODIFY `id` mediumint(8) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `nv4_banners_click`
--
ALTER TABLE `nv4_banners_click`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT cho bảng `nv4_banners_plans`
--
ALTER TABLE `nv4_banners_plans`
  MODIFY `id` smallint(5) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT cho bảng `nv4_banners_rows`
--
ALTER TABLE `nv4_banners_rows`
  MODIFY `id` mediumint(8) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT cho bảng `nv4_cronjobs`
--
ALTER TABLE `nv4_cronjobs`
  MODIFY `id` mediumint(8) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT cho bảng `nv4_extension_files`
--
ALTER TABLE `nv4_extension_files`
  MODIFY `idfile` mediumint(8) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=285;

--
-- AUTO_INCREMENT cho bảng `nv4_ips`
--
ALTER TABLE `nv4_ips`
  MODIFY `id` mediumint(8) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT cho bảng `nv4_language`
--
ALTER TABLE `nv4_language`
  MODIFY `id` mediumint(8) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `nv4_language_file`
--
ALTER TABLE `nv4_language_file`
  MODIFY `idfile` mediumint(8) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `nv4_logs`
--
ALTER TABLE `nv4_logs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=200;

--
-- AUTO_INCREMENT cho bảng `nv4_notification`
--
ALTER TABLE `nv4_notification`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT cho bảng `nv4_plugin`
--
ALTER TABLE `nv4_plugin`
  MODIFY `pid` tinyint(4) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT cho bảng `nv4_shops_block_cat`
--
ALTER TABLE `nv4_shops_block_cat`
  MODIFY `bid` mediumint(8) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT cho bảng `nv4_shops_carrier`
--
ALTER TABLE `nv4_shops_carrier`
  MODIFY `id` tinyint(3) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `nv4_shops_carrier_config`
--
ALTER TABLE `nv4_shops_carrier_config`
  MODIFY `id` tinyint(3) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `nv4_shops_carrier_config_items`
--
ALTER TABLE `nv4_shops_carrier_config_items`
  MODIFY `id` smallint(4) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `nv4_shops_catalogs`
--
ALTER TABLE `nv4_shops_catalogs`
  MODIFY `catid` mediumint(8) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT cho bảng `nv4_shops_coupons`
--
ALTER TABLE `nv4_shops_coupons`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `nv4_shops_coupons_history`
--
ALTER TABLE `nv4_shops_coupons_history`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `nv4_shops_discounts`
--
ALTER TABLE `nv4_shops_discounts`
  MODIFY `did` smallint(6) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `nv4_shops_field`
--
ALTER TABLE `nv4_shops_field`
  MODIFY `fid` mediumint(8) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `nv4_shops_field_value_vi`
--
ALTER TABLE `nv4_shops_field_value_vi`
  MODIFY `id` mediumint(8) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `nv4_shops_files`
--
ALTER TABLE `nv4_shops_files`
  MODIFY `id` mediumint(8) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `nv4_shops_group`
--
ALTER TABLE `nv4_shops_group`
  MODIFY `groupid` mediumint(8) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=58;

--
-- AUTO_INCREMENT cho bảng `nv4_shops_location`
--
ALTER TABLE `nv4_shops_location`
  MODIFY `id` mediumint(8) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `nv4_shops_orders`
--
ALTER TABLE `nv4_shops_orders`
  MODIFY `order_id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT cho bảng `nv4_shops_orders_id`
--
ALTER TABLE `nv4_shops_orders_id`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT cho bảng `nv4_shops_orders_shipping`
--
ALTER TABLE `nv4_shops_orders_shipping`
  MODIFY `id` mediumint(8) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `nv4_shops_point_history`
--
ALTER TABLE `nv4_shops_point_history`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `nv4_shops_review`
--
ALTER TABLE `nv4_shops_review`
  MODIFY `review_id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `nv4_shops_rows`
--
ALTER TABLE `nv4_shops_rows`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=50;

--
-- AUTO_INCREMENT cho bảng `nv4_shops_shops`
--
ALTER TABLE `nv4_shops_shops`
  MODIFY `id` tinyint(3) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `nv4_shops_tabs`
--
ALTER TABLE `nv4_shops_tabs`
  MODIFY `id` int(3) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT cho bảng `nv4_shops_tags_vi`
--
ALTER TABLE `nv4_shops_tags_vi`
  MODIFY `tid` mediumint(8) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT cho bảng `nv4_shops_template`
--
ALTER TABLE `nv4_shops_template`
  MODIFY `id` mediumint(8) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `nv4_shops_transaction`
--
ALTER TABLE `nv4_shops_transaction`
  MODIFY `transaction_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT cho bảng `nv4_shops_units`
--
ALTER TABLE `nv4_shops_units`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT cho bảng `nv4_shops_warehouse`
--
ALTER TABLE `nv4_shops_warehouse`
  MODIFY `wid` int(11) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT cho bảng `nv4_shops_warehouse_logs`
--
ALTER TABLE `nv4_shops_warehouse_logs`
  MODIFY `logid` int(11) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT cho bảng `nv4_shops_warehouse_logs_group`
--
ALTER TABLE `nv4_shops_warehouse_logs_group`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT cho bảng `nv4_shops_weight_vi`
--
ALTER TABLE `nv4_shops_weight_vi`
  MODIFY `id` tinyint(2) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT cho bảng `nv4_shops_wishlist`
--
ALTER TABLE `nv4_shops_wishlist`
  MODIFY `wid` smallint(6) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `nv4_upload_dir`
--
ALTER TABLE `nv4_upload_dir`
  MODIFY `did` mediumint(8) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT cho bảng `nv4_users`
--
ALTER TABLE `nv4_users`
  MODIFY `userid` mediumint(8) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT cho bảng `nv4_users_backupcodes`
--
ALTER TABLE `nv4_users_backupcodes`
  MODIFY `userid` mediumint(8) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `nv4_users_field`
--
ALTER TABLE `nv4_users_field`
  MODIFY `fid` mediumint(8) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT cho bảng `nv4_users_groups`
--
ALTER TABLE `nv4_users_groups`
  MODIFY `group_id` smallint(5) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT cho bảng `nv4_users_question`
--
ALTER TABLE `nv4_users_question`
  MODIFY `qid` smallint(5) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT cho bảng `nv4_users_reg`
--
ALTER TABLE `nv4_users_reg`
  MODIFY `userid` mediumint(8) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT cho bảng `nv4_vi_about`
--
ALTER TABLE `nv4_vi_about`
  MODIFY `id` mediumint(8) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT cho bảng `nv4_vi_baohanh_history`
--
ALTER TABLE `nv4_vi_baohanh_history`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `nv4_vi_baohanh_requests`
--
ALTER TABLE `nv4_vi_baohanh_requests`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `nv4_vi_baohanh_warranties`
--
ALTER TABLE `nv4_vi_baohanh_warranties`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `nv4_vi_blocks_groups`
--
ALTER TABLE `nv4_vi_blocks_groups`
  MODIFY `bid` mediumint(8) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=37;

--
-- AUTO_INCREMENT cho bảng `nv4_vi_comment`
--
ALTER TABLE `nv4_vi_comment`
  MODIFY `cid` mediumint(8) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `nv4_vi_contact_department`
--
ALTER TABLE `nv4_vi_contact_department`
  MODIFY `id` smallint(5) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT cho bảng `nv4_vi_contact_reply`
--
ALTER TABLE `nv4_vi_contact_reply`
  MODIFY `rid` mediumint(8) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `nv4_vi_contact_send`
--
ALTER TABLE `nv4_vi_contact_send`
  MODIFY `id` mediumint(8) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `nv4_vi_contact_supporter`
--
ALTER TABLE `nv4_vi_contact_supporter`
  MODIFY `id` smallint(5) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `nv4_vi_freecontent_blocks`
--
ALTER TABLE `nv4_vi_freecontent_blocks`
  MODIFY `bid` mediumint(8) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT cho bảng `nv4_vi_freecontent_rows`
--
ALTER TABLE `nv4_vi_freecontent_rows`
  MODIFY `id` mediumint(8) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT cho bảng `nv4_vi_menu`
--
ALTER TABLE `nv4_vi_menu`
  MODIFY `id` smallint(5) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT cho bảng `nv4_vi_menu_rows`
--
ALTER TABLE `nv4_vi_menu_rows`
  MODIFY `id` mediumint(5) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=402;

--
-- AUTO_INCREMENT cho bảng `nv4_vi_modfuncs`
--
ALTER TABLE `nv4_vi_modfuncs`
  MODIFY `func_id` mediumint(8) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=98;

--
-- AUTO_INCREMENT cho bảng `nv4_vi_news_1`
--
ALTER TABLE `nv4_vi_news_1`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT cho bảng `nv4_vi_news_2`
--
ALTER TABLE `nv4_vi_news_2`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT cho bảng `nv4_vi_news_3`
--
ALTER TABLE `nv4_vi_news_3`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT cho bảng `nv4_vi_news_4`
--
ALTER TABLE `nv4_vi_news_4`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT cho bảng `nv4_vi_news_5`
--
ALTER TABLE `nv4_vi_news_5`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT cho bảng `nv4_vi_news_6`
--
ALTER TABLE `nv4_vi_news_6`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT cho bảng `nv4_vi_news_7`
--
ALTER TABLE `nv4_vi_news_7`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT cho bảng `nv4_vi_news_author`
--
ALTER TABLE `nv4_vi_news_author`
  MODIFY `id` mediumint(8) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `nv4_vi_news_block_cat`
--
ALTER TABLE `nv4_vi_news_block_cat`
  MODIFY `bid` smallint(5) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT cho bảng `nv4_vi_news_cat`
--
ALTER TABLE `nv4_vi_news_cat`
  MODIFY `catid` smallint(5) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT cho bảng `nv4_vi_news_logs`
--
ALTER TABLE `nv4_vi_news_logs`
  MODIFY `id` mediumint(8) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `nv4_vi_news_rows`
--
ALTER TABLE `nv4_vi_news_rows`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT cho bảng `nv4_vi_news_row_histories`
--
ALTER TABLE `nv4_vi_news_row_histories`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `nv4_vi_news_sources`
--
ALTER TABLE `nv4_vi_news_sources`
  MODIFY `sourceid` mediumint(8) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT cho bảng `nv4_vi_news_tags`
--
ALTER TABLE `nv4_vi_news_tags`
  MODIFY `tid` mediumint(8) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=43;

--
-- AUTO_INCREMENT cho bảng `nv4_vi_news_topics`
--
ALTER TABLE `nv4_vi_news_topics`
  MODIFY `topicid` smallint(5) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT cho bảng `nv4_vi_news_voices`
--
ALTER TABLE `nv4_vi_news_voices`
  MODIFY `id` smallint(4) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `nv4_vi_page`
--
ALTER TABLE `nv4_vi_page`
  MODIFY `id` mediumint(8) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `nv4_vi_siteterms`
--
ALTER TABLE `nv4_vi_siteterms`
  MODIFY `id` mediumint(8) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT cho bảng `nv4_vi_tragop_orders`
--
ALTER TABLE `nv4_vi_tragop_orders`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT cho bảng `nv4_vi_tuvan_log`
--
ALTER TABLE `nv4_vi_tuvan_log`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT cho bảng `nv4_vi_voting`
--
ALTER TABLE `nv4_vi_voting`
  MODIFY `vid` smallint(5) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT cho bảng `nv4_vi_voting_rows`
--
ALTER TABLE `nv4_vi_voting_rows`
  MODIFY `id` mediumint(8) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
