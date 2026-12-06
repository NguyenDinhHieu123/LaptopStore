<!-- BEGIN: main -->
<div class="panel panel-primary laptop-compare">
    <div class="panel-heading">
        <h3 class="panel-title"><strong>SO SÁNH LAPTOP</strong></h3>
    </div>
    <div class="panel-body">
        <p>Nhập tên hai laptop và chọn sản phẩm trong danh sách gợi ý để so sánh thông số.</p>
        <div class="row">
            <div class="col-sm-12">
                <label for="compare-name-1">Laptop thứ nhất</label>
                <input type="text" id="compare-name-1" class="form-control" autocomplete="off" placeholder="Ví dụ: ASUS Vivobook">
                <input type="hidden" id="compare-id-1">
                <div id="compare-suggestions-1" class="compare-suggestions" role="listbox"></div>
            </div>
            <div class="col-sm-12">
                <label for="compare-name-2">Laptop thứ hai</label>
                <input type="text" id="compare-name-2" class="form-control" autocomplete="off" placeholder="Ví dụ: MacBook Air">
                <input type="hidden" id="compare-id-2">
                <div id="compare-suggestions-2" class="compare-suggestions" role="listbox"></div>
            </div>
        </div>

        <div id="compare-message" class="alert alert-info" style="display:none; margin-top:15px;" role="status"></div>
        <div id="compare-specs" style="display:none; margin-top:20px;">
            <h4>Thông số hai sản phẩm</h4>
            <div class="table-responsive">
                <table class="table table-bordered table-striped">
                    <thead>
                        <tr>
                            <th>Thông số</th>
                            <th id="compare-title-1"></th>
                            <th id="compare-title-2"></th>
                        </tr>
                    </thead>
                    <tbody id="compare-rows"></tbody>
                </table>
            </div>
            <p class="text-muted">Điểm CPU/GPU là thang điểm tham khảo do hệ thống lưu, không phải kết quả benchmark chuẩn hóa.</p>
            <button type="button" id="compare-submit" class="btn btn-primary">So sánh</button>
        </div>
        <div id="compare-result" style="display:none; margin-top:20px;" aria-live="polite"></div>
        <p style="margin-top:20px;"><a href="{TRAGOP_URL}" class="btn btn-default">Quay lại dự toán trả góp</a></p>
    </div>
</div>

<style>
.laptop-compare .compare-suggestions { position: relative; z-index: 5; }
.laptop-compare .compare-suggestions:empty { display: none; }
.laptop-compare .compare-suggestion { display: block; width: 100%; padding: 8px 10px; text-align: left; background: #fff; border: 1px solid #ddd; }
.laptop-compare .compare-suggestion + .compare-suggestion { border-top: 0; }
.laptop-compare .compare-suggestion:hover, .laptop-compare .compare-suggestion:focus { background: #f5f5f5; }
.laptop-compare .compare-winner { background: #e8f5e9; font-weight: bold; }
@media (max-width: 767px) { .laptop-compare .row > div + div { margin-top: 15px; } }
</style>

<script>
(function () {
    var root = document.querySelector('.laptop-compare .panel-body');
    if (!root) {
        return;
    }

    var apiEndpoint = new URL(window.location.href);
    apiEndpoint.searchParams.set('compare_api', '1');
    var apiUrl = apiEndpoint.toString();
    var selected = [null, null];
    var timers = [];
    var labels = ['Giá', 'CPU', 'RAM', 'Ổ cứng', 'Card đồ họa', 'Màn hình', 'Trọng lượng', 'Pin'];
    var advantages = ['Giá thấp hơn', 'CPU điểm tham khảo cao hơn', 'RAM nhiều hơn', 'SSD lớn hơn', 'GPU điểm tham khảo cao hơn', '', 'Nhẹ hơn', 'Pin lâu hơn'];
    var disadvantages = ['Giá cao hơn', 'CPU điểm tham khảo thấp hơn', 'RAM ít hơn', 'SSD nhỏ hơn', 'GPU điểm tham khảo thấp hơn', '', 'Nặng hơn', 'Pin ngắn hơn'];

    function showMessage(message, isError) {
        var box = document.getElementById('compare-message');
        box.textContent = message;
        box.className = isError ? 'alert alert-danger' : 'alert alert-info';
        box.style.display = 'block';
    }

    function clearChildren(node) {
        while (node.firstChild) {
            node.removeChild(node.firstChild);
        }
    }

    function money(value) {
        return Number(value || 0).toLocaleString('vi-VN') + ' đ';
    }

    function productValues(product) {
        return [
            money(product.price),
            product.cpu_name + ' (điểm tham khảo ' + product.cpu_score + ')',
            product.ram_gb + ' GB',
            product.ssd_gb >= 1024 ? (product.ssd_gb / 1024) + ' TB' : product.ssd_gb + ' GB',
            product.gpu_name + ' (điểm tham khảo ' + product.gpu_score + ')',
            product.screen_inch + ' inch, ' + product.screen_note,
            product.weight_kg + ' kg',
            product.battery_hours + ' giờ (theo dữ liệu sản phẩm)'
        ];
    }

    function numericAdvantage(a, b, lowerIsBetter) {
        if (a === b) {
            return 0;
        }
        return ((a < b) === lowerIsBetter) ? 1 : 2;
    }

    function renderSpecs() {
        var table = document.getElementById('compare-specs');
        var body = document.getElementById('compare-rows');
        var result = document.getElementById('compare-result');
        clearChildren(body);
        clearChildren(result);
        result.style.display = 'none';

        if (!selected[0] || !selected[1]) {
            table.style.display = 'none';
            return;
        }

        var a = selected[0];
        var b = selected[1];
        if (a.id === b.id) {
            table.style.display = 'none';
            showMessage('Hãy chọn hai sản phẩm khác nhau để so sánh.', true);
            return;
        }
        document.getElementById('compare-title-1').textContent = a.title;
        document.getElementById('compare-title-2').textContent = b.title;
        var av = productValues(a);
        var bv = productValues(b);
        var winners = [
            numericAdvantage(Number(a.price), Number(b.price), true),
            numericAdvantage(Number(a.cpu_score), Number(b.cpu_score), false),
            numericAdvantage(Number(a.ram_gb), Number(b.ram_gb), false),
            numericAdvantage(Number(a.ssd_gb), Number(b.ssd_gb), false),
            numericAdvantage(Number(a.gpu_score), Number(b.gpu_score), false),
            0,
            numericAdvantage(Number(a.weight_kg), Number(b.weight_kg), true),
            numericAdvantage(Number(a.battery_hours), Number(b.battery_hours), false)
        ];

        for (var i = 0; i < labels.length; i++) {
            var row = document.createElement('tr');
            var label = document.createElement('th');
            var valueA = document.createElement('td');
            var valueB = document.createElement('td');
            label.textContent = labels[i];
            valueA.textContent = av[i];
            valueB.textContent = bv[i];
            if (winners[i] === 1) {
                valueA.className = 'compare-winner';
            } else if (winners[i] === 2) {
                valueB.className = 'compare-winner';
            }
            row.appendChild(label);
            row.appendChild(valueA);
            row.appendChild(valueB);
            body.appendChild(row);
        }

        table.style.display = 'block';
        document.getElementById('compare-submit').onclick = function () {
            renderResult(a, b, winners);
        };
        showMessage('Đã chọn đủ hai sản phẩm. Xem thông số rồi bấm “So sánh” để nhận gợi ý.', false);
    }

    function renderResult(a, b, winners) {
        var result = document.getElementById('compare-result');
        clearChildren(result);
        var scoreA = 0;
        var scoreB = 0;
        var comparedCount = 0;
        var prosA = [];
        var consA = [];
        var prosB = [];
        var consB = [];

        for (var i = 0; i < winners.length; i++) {
            if (i !== 5) {
                comparedCount++;
            }
            if (winners[i] === 1) {
                scoreA++;
                prosA.push(advantages[i] + ': ' + productValues(a)[i]);
                consB.push(disadvantages[i] + ': ' + productValues(b)[i]);
            } else if (winners[i] === 2) {
                scoreB++;
                prosB.push(advantages[i] + ': ' + productValues(b)[i]);
                consA.push(disadvantages[i] + ': ' + productValues(a)[i]);
            }
        }

        var title = document.createElement('h4');
        title.textContent = 'Ưu và nhược điểm';
        result.appendChild(title);
        var columns = document.createElement('div');
        columns.className = 'row';
        result.appendChild(columns);

        function addSummary(product, pros, cons) {
            var column = document.createElement('div');
            column.className = 'col-sm-12';
            var heading = document.createElement('h5');
            heading.textContent = product.title;
            column.appendChild(heading);
            addList(column, 'Ưu điểm khi so với máy còn lại', pros, 'Chưa có thông số nào nổi trội hơn theo các tiêu chí đang so sánh.');
            addList(column, 'Điểm cần cân nhắc', cons, 'Không có điểm yếu nổi bật theo các tiêu chí đang so sánh.');
            columns.appendChild(column);
        }

        function addList(parent, headingText, items, emptyText) {
            var heading = document.createElement('strong');
            heading.textContent = headingText;
            parent.appendChild(heading);
            var list = document.createElement('ul');
            if (items.length) {
                items.forEach(function (item) {
                    var li = document.createElement('li');
                    li.textContent = item;
                    list.appendChild(li);
                });
            } else {
                var empty = document.createElement('li');
                empty.textContent = emptyText;
                list.appendChild(empty);
            }
            parent.appendChild(list);
        }

        addSummary(a, prosA, consA);
        addSummary(b, prosB, consB);

        var advice = document.createElement('div');
        advice.className = 'alert alert-success';
        var featuresA = prosA.map(function (item) { return item.split(':')[0]; });
        var featuresB = prosB.map(function (item) { return item.split(':')[0]; });
        var recommendation;
        if (scoreA > scoreB) {
            recommendation = a.title + ' nhỉnh hơn theo số tiêu chí (' + scoreA + '/' + comparedCount + '). ';
        } else if (scoreB > scoreA) {
            recommendation = b.title + ' nhỉnh hơn theo số tiêu chí (' + scoreB + '/' + comparedCount + '). ';
        } else {
            recommendation = 'Hai máy khá cân bằng theo các tiêu chí có thể so sánh. ';
        }
        recommendation += 'Chọn ' + a.title + ' nếu ưu tiên ' + (featuresA.length ? featuresA.join(', ') : 'các thông số đang so sánh')
            + '; chọn ' + b.title + ' nếu ưu tiên ' + (featuresB.length ? featuresB.join(', ') : 'các thông số đang so sánh')
            + '. Cân nhắc thêm nhu cầu sử dụng và ngân sách của bạn.';
        advice.textContent = recommendation;
        result.appendChild(advice);

        var note = document.createElement('p');
        note.className = 'text-muted';
        note.textContent = 'Đây là gợi ý tự động dựa trên dữ liệu thông số trong cửa hàng; dữ liệu thiếu hoặc điểm tham khảo có thể ảnh hưởng kết quả.';
        result.appendChild(note);
        result.style.display = 'block';
    }

    function search(inputIndex, query) {
        var list = document.getElementById('compare-suggestions-' + inputIndex);
        var input = document.getElementById('compare-name-' + inputIndex);
        var hiddenId = document.getElementById('compare-id-' + inputIndex);
        clearChildren(list);
        if (query.length < 2) {
            return;
        }

        fetch(apiUrl + '&compare_action=search&q=' + encodeURIComponent(query), {
            credentials: 'same-origin'
        }).then(function (response) {
            if (!response.ok) {
                throw new Error('Không thể tìm sản phẩm lúc này.');
            }
            return response.json();
        }).then(function (data) {
            if (data.status !== 'ok') {
                throw new Error(data.message || 'Không thể tìm sản phẩm lúc này.');
            }
            if (input.value.trim() !== query) {
                return;
            }
            clearChildren(list);
            if (!data.items.length) {
                showMessage('Không tìm thấy laptop có đủ dữ liệu thông số. Hãy thử từ khóa khác.', true);
                return;
            }
            data.items.forEach(function (product) {
                var button = document.createElement('button');
                button.type = 'button';
                button.className = 'compare-suggestion';
                button.setAttribute('role', 'option');
                button.textContent = product.title + ' — ' + money(product.price);
                button.addEventListener('click', function () {
                    selected[inputIndex - 1] = product;
                    hiddenId.value = product.id;
                    input.value = product.title;
                    clearChildren(list);
                    renderSpecs();
                });
                list.appendChild(button);
            });
        }).catch(function (error) {
            if (input.value.trim() === query) {
                showMessage(error.message || 'Đã xảy ra lỗi khi tìm sản phẩm.', true);
            }
        });
    }

    [1, 2].forEach(function (index) {
        var input = document.getElementById('compare-name-' + index);
        input.addEventListener('input', function () {
            selected[index - 1] = null;
            document.getElementById('compare-id-' + index).value = '';
            renderSpecs();
            clearTimeout(timers[index]);
            var query = input.value.trim();
            timers[index] = setTimeout(function () {
                search(index, query);
            }, 250);
        });
    });
})();
</script>
<!-- END: main -->
