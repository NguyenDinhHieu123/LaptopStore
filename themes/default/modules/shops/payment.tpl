<!-- BEGIN: main -->
<div class="block clearfix">
    <div class="panel panel-default">
        <div class="panel-body">
            <div class="col-xs-14">
                <div class="row">
                    <div class="col-md-10">
                        <strong>{LANG.order_name}:</strong>
                    </div>
                    <div class="col-md-14">
                        {DATA.order_name}
                    </div>
                </div>

                <div class="row">
                    <div class="col-md-10">
                        <strong>{LANG.order_email}:</strong>
                    </div>
                    <div class="col-md-14">
                        {DATA.order_email}
                    </div>
                </div>

                <div class="row">
                    <div class="col-md-10">
                        <strong>{LANG.order_phone}:</strong>
                    </div>
                    <div class="col-md-14">
                        {DATA.order_phone}
                    </div>
                </div>

                <!-- BEGIN: order_address -->
                <div class="row">
                    <div class="col-md-10">
                        <strong>{LANG.order_address}:</strong>
                    </div>
                    <div class="col-md-14">
                        {DATA.order_address}
                    </div>
                </div>
                <!-- END: order_address -->

                <div class="row">
                    <div class="col-md-10">
                        <strong>{LANG.order_date}:</strong>
                    </div>
                    <div class="col-md-14">
                        {dateup} {LANG.order_moment} {moment}
                    </div>
                </div>
            </div>
            <div class="col-xs-10">
                <div class="text-center">
                    {LANG.order_code}
                    <br>
                    <span>{DATA.order_code}</span>
                    <br>
                    <span class="payment">{DATA.transaction_name}</span>
                    <a href="{url_print}" title="" id="click_print" class="btn btn-success hidden-xs" style="margin-top:5px" rel="nofollow"><em class="fa fa-print fa-fw"></em>{LANG.order_print}</a>
                    <!-- BEGIN: order_action -->
                    <a href="{url_action}" title="{LANG.order_edit}" class="btn btn-danger hidden-xs" style="margin-top:5px" rel="nofollow"><em class="fa fa-edit fa-fw"></em>{LANG.order_edit}</a>
                    <!-- END: order_action -->
                </div>
            </div>
        </div>
    </div>

    <!-- BEGIN: price6 -->
    <span class="text-right help-block"><strong>{LANG.product_unit_price}:</strong> {unit}</span>
    <!-- END: price6 -->
    <div class="table-responsive">
        <table class="table table-striped table-bordered table-hover">
            <thead>
                <tr>
                    <th align="center" width="30px"> {LANG.order_no_products} </th>
                    <th> {LANG.cart_products} </th>
                    <!-- BEGIN: main_group -->
                    <th>{MAIN_GROUP.title}</th>
                    <!-- END: main_group -->
                    <!-- BEGIN: price1 -->
                    <th class="price text-right">
                        {LANG.cart_price}
                        <span class="info_icon" data-toggle="tooltip" title="" data-original-title="{LANG.cart_price_note}">&nbsp;</span>
                    </th>
                    <!-- END: price1 -->
                    <th class="text-center" width="60px"> {LANG.cart_numbers} </th>
                    <th class="text-right">{LANG.cart_unit}</th>
                    <!-- BEGIN: price4 -->
                    <th class="text-right">{LANG.cart_price_total}</th>
                    <!-- END: price4 -->
                </tr>
            </thead>

            <tbody>
                <!-- BEGIN: loop -->
                <tr {bg}>
                    <td align="center"> {pro_no} </td>
                    <td><a title="{product_name}" href="{link_pro}" rel="dofollow">{product_name}</a><!-- BEGIN: display_group -->
                    <p>
                        <!-- BEGIN: group -->
                        <span class="show"><span class="text-muted">{group.parent_title}: <strong>{group.title}</strong></span></span>
                        <!-- END: group -->
                    </p><!-- END: display_group --></td>
                    <!-- BEGIN: sub_group -->
                    <td>
                        <!-- BEGIN: loop -->
                        <a href="{SUB_GROUP.link}" title="{SUB_GROUP.title}" rel="dofollow">{SUB_GROUP.title}</a>
                        <!-- END: loop -->
                    </td>
                    <!-- END: sub_group -->
                    <!-- BEGIN: price2 -->
                    <td class="money text-right"><strong>{product_price}</strong></td>
                    <!-- END: price2 -->
                    <td class="text-center" align="center"> {product_number} </td>
                    <td class="text-right">{product_unit}</td>
                    <!-- BEGIN: price5 -->
                    <td class="text-right money">{product_price_total}</td>
                    <!-- END: price5 -->
                </tr>
                <!-- END: loop -->
            </tbody>
        </table>
    </div>

    <!-- BEGIN: data_shipping -->
    <div class="table-responsive">
        <table class="table table-striped table-bordered table-hover">
            <caption>{LANG.shipping_info}</caption>
            <thead>
                <tr>
                    <th>{LANG.shipping_name}</th>
                    <th>{LANG.order_address}</th>
                    <th>{LANG.carrier}</th>
                    <th>{LANG.weights}</th>
                    <th class="text-right">{LANG.carrier_price}</th>
                </tr>
            </thead>
            <tbody>
                <tr>
                    <td>{DATA_SHIPPING.ship_name} - {DATA_SHIPPING.ship_phone}</td>
                    <td>
                        {DATA_SHIPPING.ship_location_title}
                        <span class="help-block">{DATA_SHIPPING.ship_address_extend}</span>
                    </td>
                    <td>{DATA_SHIPPING.ship_shops_title}</td>
                    <td>{DATA_SHIPPING.weight}{DATA_SHIPPING.weight_unit}</td>
                    <td class="text-right">{DATA_SHIPPING.ship_price} {DATA_SHIPPING.ship_price_unit}</td>
                </tr>
            </tbody>
        </table>
    </div>
    <!-- END: data_shipping -->
    <div class="panel panel-default">
        <div class="panel-body">
            <div class="col-xs-12">
                <!-- BEGIN: order_note -->
                <em>{LANG.cart_note} : {DATA.order_note}</em>
                <!-- END: order_note -->
            </div>
            <div class="col-xs-12 text-right">
                <!-- BEGIN: price3 -->
                <!-- BEGIN: total_coupons -->
                <p class="pull-right">
                    {LANG.coupon}: <strong>{order_coupons}</strong> {unit}
                </p>
                <div class="clear"></div>
                <!-- END: total_coupons -->
                {LANG.cart_total}: <strong id="total">{order_total}</strong> {unit} <!-- END: price3 -->
            </div>
        </div>
    </div>

    <!-- BEGIN: actpay -->
    <div role="tabpanel" id="paytab">
        <ul class="nav nav-tabs" role="tablist">
            <li role="presentation" class="active">
                <a href="#payport" aria-controls="payport" role="tab" data-toggle="tab">{LANG.payport}</a>
            </li>
            <!-- BEGIN: payment_point1 -->
            <li role="presentation">
                <a href="#point" aria-controls="point" role="tab" data-toggle="tab">{LANG.point_cart_text}</a>
            </li>
            <!-- END: payment_point1 -->
        </ul>

        <div class="tab-content">
            <div role="tabpanel" class="tab-pane fade in active" id="payport">
                <!-- BEGIN: payment_notsupported -->
                <div class="alert alert-danger">{LANG.order_payment_notsp}</div>
                <!-- END: payment_notsupported -->
                <!-- BEGIN: payment_supported -->
                <form method="post" action="{PAYMENT_SUPPORTED}" id="laptopstore-payment-form" class="ls-payment-box">
                    <input type="hidden" name="confirm_payment" value="1">
                    <h4 style="margin-top:0;font-weight:700;color:#111827;">Chọn phương thức thanh toán</h4>
                    <div class="ls-pay-methods">
                        <label class="ls-pay-option active">
                            <input type="radio" name="payment_method" value="cod" checked>
                            <span class="ls-pay-icon"><i class="fa fa-truck"></i></span>
                            <span class="ls-pay-text">
                                <strong>Thanh toán khi nhận hàng (COD)</strong>
                                <small>Kiểm tra máy nguyên seal trước khi thanh toán tiền mặt cho shipper</small>
                            </span>
                        </label>
                        <label class="ls-pay-option">
                            <input type="radio" name="payment_method" value="bank_qr">
                            <span class="ls-pay-icon"><i class="fa fa-university"></i></span>
                            <span class="ls-pay-text">
                                <strong>Chuyển khoản ngân hàng / VietQR</strong>
                                <small>Chuyển khoản nhanh 24/7 qua Vietcombank, MB Bank, Techcombank</small>
                            </span>
                        </label>
                        <label class="ls-pay-option">
                            <input type="radio" name="payment_method" value="momo">
                            <span class="ls-pay-icon"><i class="fa fa-mobile"></i></span>
                            <span class="ls-pay-text">
                                <strong>Ví điện tử MoMo</strong>
                                <small>Quét mã QR hoặc liên kết ví MoMo thanh toán tức thì</small>
                            </span>
                        </label>
                        <label class="ls-pay-option">
                            <input type="radio" name="payment_method" value="vnpay">
                            <span class="ls-pay-icon"><i class="fa fa-qrcode"></i></span>
                            <span class="ls-pay-text">
                                <strong>Cổng thanh toán VNPAY-QR</strong>
                                <small>Hỗ trợ hầu hết ứng dụng Mobile Banking &amp; thẻ ATM nội địa</small>
                            </span>
                        </label>
                        <label class="ls-pay-option">
                            <input type="radio" name="payment_method" value="card">
                            <span class="ls-pay-icon"><i class="fa fa-credit-card"></i></span>
                            <span class="ls-pay-text">
                                <strong>Thẻ quốc tế Visa / Mastercard / JCB</strong>
                                <small>Thanh toán an toàn qua thẻ tín dụng hoặc thẻ ghi nợ quốc tế</small>
                            </span>
                        </label>
                    </div>

                    <div id="ls-pay-detail-cod" class="ls-pay-detail alert alert-info">
                        <strong><i class="fa fa-info-circle"></i> Thanh toán COD:</strong> Quý khách thanh toán trực tiếp <strong>{order_total} {unit}</strong> cho nhân viên giao hàng sau khi kiểm tra đúng mẫu mã sản phẩm.
                    </div>
                    <div id="ls-pay-detail-bank_qr" class="ls-pay-detail alert alert-info" style="display:none;">
                        <strong><i class="fa fa-bank"></i> Thông tin chuyển khoản LaptopStore:</strong><br>
                        Ngân hàng: <strong>Vietcombank (VCB)</strong> &mdash; STK: <strong>1023456789</strong> &mdash; Chủ TK: <strong>LAPTOPSTORE</strong><br>
                        Số tiền: <strong>{order_total} {unit}</strong> &mdash; Nội dung CK: <strong>LAPTOPSTORE {DATA.order_code}</strong>
                    </div>
                    <div id="ls-pay-detail-momo" class="ls-pay-detail alert alert-info" style="display:none;">
                        <strong><i class="fa fa-mobile"></i> Ví điện tử MoMo:</strong> SĐT nhận: <strong>0976.370.125</strong> (LaptopStore) &mdash; Số tiền: <strong>{order_total} {unit}</strong> &mdash; Lời nhắn: <strong>{DATA.order_code}</strong>.
                    </div>
                    <div id="ls-pay-detail-vnpay" class="ls-pay-detail alert alert-info" style="display:none;">
                        <strong><i class="fa fa-qrcode"></i> VNPAY-QR:</strong> Hệ thống sẽ xác nhận giao dịch VNPAY-QR cho đơn hàng <strong>{DATA.order_code}</strong> với số tiền <strong>{order_total} {unit}</strong>.
                    </div>
                    <div id="ls-pay-detail-card" class="ls-pay-detail well" style="display:none;margin-top:12px;">
                        <div class="row">
                            <div class="col-sm-12">
                                <div class="form-group">
                                    <label>Số thẻ (Visa / Mastercard)</label>
                                    <input type="text" class="form-control" id="ls-card-number" placeholder="4111 1111 1111 1111" maxlength="19">
                                </div>
                            </div>
                            <div class="col-sm-6">
                                <div class="form-group">
                                    <label>Hết hạn (MM/YY)</label>
                                    <input type="text" class="form-control" id="ls-card-exp" placeholder="12/28" maxlength="5">
                                </div>
                            </div>
                            <div class="col-sm-6">
                                <div class="form-group">
                                    <label>CVV</label>
                                    <input type="password" class="form-control" id="ls-card-cvv" placeholder="123" maxlength="4">
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="text-center" style="margin-top:16px;">
                        <button type="submit" class="btn btn-primary btn-lg" style="padding:10px 28px;font-weight:700;">
                            <i class="fa fa-check-circle"></i> Xác nhận thanh toán ({order_total} {unit})
                        </button>
                    </div>
                </form>
                <style>
                    .ls-payment-box { padding: 16px; background: #fff; border: 1px solid #e5e7eb; border-radius: 8px; }
                    .ls-pay-methods { display: grid; grid-template-columns: repeat(auto-fit, minmax(240px, 1fr)); gap: 10px; margin: 12px 0; }
                    .ls-pay-option { display: flex; align-items: flex-start; gap: 10px; padding: 12px; border: 1.5px solid #e5e7eb; border-radius: 8px; cursor: pointer; margin: 0; font-weight: normal; transition: all 0.15s ease; }
                    .ls-pay-option:hover, .ls-pay-option.active { border-color: #e30019; background: #fff5f5; }
                    .ls-pay-option input[type="radio"] { margin-top: 4px; }
                    .ls-pay-icon { font-size: 20px; color: #e30019; width: 26px; text-align: center; }
                    .ls-pay-text strong { display: block; color: #111827; font-size: 13px; }
                    .ls-pay-text small { display: block; color: #6b7280; font-size: 12px; margin-top: 2px; }
                    .ls-pay-detail { margin-top: 12px; margin-bottom: 0; }
                </style>
                <script type="text/javascript" data-show="after">
                    $(function() {
                        $('input[name="payment_method"]').on('change', function() {
                            var val = $(this).val();
                            $('.ls-pay-option').removeClass('active');
                            $(this).closest('.ls-pay-option').addClass('active');
                            $('.ls-pay-detail').hide();
                            $('#ls-pay-detail-' + val).show();
                        });
                        $('#laptopstore-payment-form').on('submit', function(e) {
                            var val = $('input[name="payment_method"]:checked').val();
                            if (val === 'card') {
                                var num = $.trim($('#ls-card-number').val());
                                var exp = $.trim($('#ls-card-exp').val());
                                var cvv = $.trim($('#ls-card-cvv').val());
                                if (!num || !exp || !cvv) {
                                    e.preventDefault();
                                    alert('Vui lòng nhập đầy đủ thông tin thẻ (Số thẻ, Hết hạn, CVV).');
                                    return false;
                                }
                            }
                        });
                    });
                </script>
                <!-- END: payment_supported -->
            </div>
            <!-- BEGIN: payment_point2 -->
            <div role="tabpanel" class="tab-pane fade" id="point">
                <h3>{LANG.point_payment}</h3>
                {LANG.point_payment_info}<br /><br />
                <p class="text-center"><button class="btn btn-info" onclick="payment_point( {order_id}, '{checkss}', '{LANG.point_payment_point_confirm}' )">{LANG.point_payment_point}</button></p>
            </div>
            <!-- END: payment_point2 -->
        </div>
    </div>
    <!-- END: actpay -->

    <!-- BEGIN: intro_pay -->
    <div class="panel panel-default">
        <div class="panel-body">
            {intro_pay}
            <br />
            <!-- BEGIN: cancel_url -->
            <br />
            <p class="text-center">
                <a href="{cancel_url}" title="{LANG.product_payment_cancel}" rel="dofollow">[{LANG.product_payment_cancel}]</a>
            </p>
            <!-- END: cancel_url -->
        </div>
    </div>
    <!-- END: intro_pay -->
</div>

<form action="" method="post">
    <input type="hidden" value="{order_id}" name="order_id"><input type="hidden" value="1" name="save">
</form>
<script type="text/javascript" data-show="after">
$(function() {
    $('[data-toggle="tooltip"]').tooltip();

    $('#click_print').click(function(event) {
        var href = $(this).attr("href");
        event.preventDefault();
        nv_open_browse(href, '', 640, 500, 'resizable=no,scrollbars=yes,toolbar=no,location=no,status=no');
        return false;
    });
});
</script>
<!-- END: main -->
