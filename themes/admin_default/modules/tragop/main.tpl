<!-- BEGIN: main -->
<div class="panel panel-default">
    <div class="panel-heading clearfix">
        <h3 class="panel-title pull-left" style="padding-top: 4px;">
            <i class="fa fa-list"></i> <strong>DANH SÁCH KHÁCH HÀNG ĐĂNG KÝ TRẢ GÓP</strong>
        </h3>
        <div class="pull-right">
            <span class="label label-primary" style="font-size: 12px;">Tổng: {TOTAL_ALL}</span>
            <span class="label label-warning" style="font-size: 12px;">Chờ liên hệ: {TOTAL_PENDING}</span>
            <span class="label label-success" style="font-size: 12px;">Đã tư vấn: {TOTAL_APPROVED}</span>
        </div>
    </div>
    <div class="table-responsive">
        <table class="table table-striped table-bordered table-hover">
            <thead>
                <tr class="bg-primary">
                    <th class="text-center" style="width: 50px;">STT</th>
                    <th>Khách hàng</th>
                    <th>Số điện thoại</th>
                    <th>Mẫu Laptop</th>
                    <th class="text-right">Giá bán</th>
                    <th class="text-center">Trả trước</th>
                    <th class="text-center">Kỳ hạn</th>
                    <th class="text-right">Góp hàng tháng</th>
                    <th class="text-center">Ngày gửi</th>
                    <th class="text-center">Trạng thái</th>
                    <th class="text-center" style="width: 150px;">Thao tác</th>
                </tr>
            </thead>
            <tbody>
                <!-- BEGIN: loop -->
                <tr class="{ROW.row_class}">
                    <td class="text-center">{ROW.stt}</td>
                    <td><strong>{ROW.customer_name}</strong></td>
                    <td><span class="label label-info">{ROW.customer_phone}</span></td>
                    <td>{ROW.laptop_name}</td>
                    <td class="text-right">{ROW.laptop_price}</td>
                    <td class="text-center">{ROW.prepay_percent}%</td>
                    <td class="text-center">{ROW.months} tháng</td>
                    <td class="text-right text-danger"><strong>{ROW.monthly_payment}</strong></td>
                    <td class="text-center">{ROW.add_time}</td>
                    <td class="text-center">{ROW.status_text}</td>
                    <td class="text-center">
                        {ROW.btn_action}
                        <a href="{ROW.url_del}" class="btn btn-danger btn-xs" onclick="return confirm('Bạn có chắc muốn xóa hồ sơ này?');"><i class="fa fa-trash"></i> Xóa</a>
                    </td>
                </tr>
                <!-- END: loop -->
                <!-- BEGIN: empty -->
                <tr>
                    <td colspan="11" class="text-center text-muted" style="padding: 20px;">Chưa có hồ sơ đăng ký trả góp nào.</td>
                </tr>
                <!-- END: empty -->
            </tbody>
        </table>
    </div>
</div>
<!-- END: main -->
