<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>发药与结账</title>
    <style>
        body { background: #f0f2f5; font-family: sans-serif; padding: 30px; display: flex; justify-content: center; }
        .dispense-box { background: white; width: 800px; padding: 30px; border-radius: 8px; box-shadow: 0 4px 12px rgba(0,0,0,0.1); }
        h2 { text-align: center; color: #333; margin-top: 0; border-bottom: 1px solid #eee; padding-bottom: 15px; }
        .info-group { margin-bottom: 20px; }
        .label { color: #888; font-size: 14px; margin-bottom: 5px; }
        .value { font-size: 16px; color: #333; background: #fafafa; padding: 10px; border-radius: 4px; border: 1px solid #eee; }
        .doctor-note { background: #e6f7ff; border: 1px solid #91d5ff; color: #0050b3; }
        
        .medicine-section { margin-top: 30px; padding-top: 20px; border-top: 1px dashed #ccc; }
        .med-row { display: flex; gap: 10px; margin-bottom: 10px; align-items: center; }
        .med-row select, .med-row input { padding: 8px; border: 1px solid #ccc; border-radius: 4px; }
        .med-row button { padding: 6px 12px; background: #ff4d4f; color: white; border: none; border-radius: 4px; cursor: pointer; }
        .add-med-btn { background: #1890ff; color: white; padding: 8px 15px; border: none; border-radius: 4px; cursor: pointer; margin-bottom: 15px; }
        
        .checkout-box { margin-top: 20px; text-align: right; font-size: 18px; }
        .checkout-box span { color: #f5222d; font-weight: bold; font-size: 24px; }

        .actions { margin-top: 30px; text-align: center; }
        .btn-confirm {
            background: #52c41a; color: white; padding: 12px 40px;
            border: none; border-radius: 4px; font-size: 18px; cursor: pointer; 
            box-shadow: 0 2px 6px rgba(82,196,26,0.3);
        }
        .btn-confirm:hover { background: #73d13d; }
        .btn-cancel { color: #666; text-decoration: none; margin-left: 20px; }
    </style>
</head>
<body>

<div class="dispense-box">
    <h2>💊 患者发药与结账 (Checkout)</h2>

    <div class="info-group">
        <div class="label">患者姓名 / 身份证</div>
        <div class="value">${patient.name} (${patient.idCard})</div>
    </div>

    <div class="info-group">
        <div class="label">医生诊断 (Diagnosis)</div>
        <div class="value">${record.diagnosis}</div>
    </div>

    <div class="info-group">
        <div class="label">医生建议/处方 (Advice)</div>
        <div class="value doctor-note">
            ${record.doctorAdvice}
        </div>
    </div>

    <form action="/pharmacy/finish" method="post" id="dispenseForm">
        <input type="hidden" name="regId" value="${reg.id}">
        
        <div class="medicine-section">
            <h3 style="margin-top: 0;">📦 药品选择与出库扣减</h3>
            <button type="button" class="add-med-btn" onclick="addMedRow()">+ 添加出库药品</button>
            
            <div id="medList">
                <!-- 药品行将被动态添加到这里 -->
            </div>
            
            <div class="checkout-box">
                结算金额：¥ <span id="totalPrice">0.00</span>
            </div>
        </div>

        <div class="actions">
            <button type="submit" class="btn-confirm">💰 确认支付金额并出库发药</button>
            <br><br>
            <a href="/pharmacy/list" class="btn-cancel">暂不处理，返回列表</a>
        </div>
    </form>
</div>

<script>
    // 药品基础数据
    const allDrugs = [
        <c:forEach items="${allDrugs}" var="drug" varStatus="st">
            { id: ${drug.id}, name: '${drug.drugName}', price: ${drug.price}, stock: ${drug.stock}, unit: '${drug.unit}' }${!st.last ? ',' : ''}
        </c:forEach>
    ];

    function addMedRow() {
        const row = document.createElement('div');
        row.className = 'med-row';
        
        // 药品下拉框
        let selectHtml = '<select name="drugIds" onchange="calcTotal()" required><option value="">-- 选择药品 --</option>';
        allDrugs.forEach(d => {
            selectHtml += '<option value="' + d.id + '" data-price="' + d.price + '" data-stock="' + d.stock + '">' + d.name + ' (库存:' + d.stock + ' ' + d.unit + ' - ￥' + d.price + ')</option>';
        });
        selectHtml += '</select>';
        
        // 数量输入框
        let inputHtml = '<input type="number" name="quantities" min="1" value="1" placeholder="数量" onchange="validateQty(this); calcTotal()" required style="width: 80px;">';
        
        // 删除按钮
        let delBtn = '<button type="button" onclick="removeMedRow(this)">移除</button>';
        
        row.innerHTML = selectHtml + inputHtml + '<span class="subtotal" style="width:90px;text-align:right;">￥0.00</span>' + delBtn;
        document.getElementById('medList').appendChild(row);
    }

    function removeMedRow(btn) {
        btn.parentElement.remove();
        calcTotal();
    }

    function validateQty(input) {
        const row = input.parentElement;
        const select = row.querySelector('select');
        const selectedOption = select.options[select.selectedIndex];
        
        if (!selectedOption.value) return;
        
        const stock = parseInt(selectedOption.getAttribute('data-stock'));
        const qty = parseInt(input.value);
        
        if (qty > stock) {
            alert('出库数量不能超过当前库存！最大库存为: ' + stock);
            input.value = stock;
        }
    }

    function calcTotal() {
        let total = 0;
        const rows = document.querySelectorAll('.med-row');
        rows.forEach(row => {
            const select = row.querySelector('select');
            const qtyInput = row.querySelector('input[type="number"]');
            const subtotalSpan = row.querySelector('.subtotal');
            
            if (select.value && qtyInput.value) {
                const price = parseFloat(select.options[select.selectedIndex].getAttribute('data-price'));
                const qty = parseInt(qtyInput.value);
                const sub = price * qty;
                total += sub;
                subtotalSpan.innerText = '￥' + sub.toFixed(2);
            } else {
                subtotalSpan.innerText = '￥0.00';
            }
        });
        document.getElementById('totalPrice').innerText = total.toFixed(2);
    }
</script>

</body>
</html>