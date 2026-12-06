<?php

if (!defined('NV_IS_MOD_SOSANH')) {
    die('Stop!!!');
}

function nv_theme_sosanh_main()
{
    global $module_info, $module_file;

    $theme_template_dir = NV_ROOTDIR . '/themes/' . $module_info['template'] . '/modules/' . $module_file;
    $template_dir = is_file($theme_template_dir . '/compare.tpl') ? $theme_template_dir : NV_ROOTDIR . '/modules/' . $module_file;
    $xtpl = new XTemplate('compare.tpl', $template_dir);
    $xtpl->assign('TRAGOP_URL', NV_BASE_SITEURL . 'index.php?' . NV_LANG_VARIABLE . '=' . NV_LANG_DATA . '&amp;' . NV_NAME_VARIABLE . '=tragop');
    $xtpl->parse('main');

    return $xtpl->text('main');
}
