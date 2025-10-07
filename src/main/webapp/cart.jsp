<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<html>
<head>
    <title>Giỏ hàng</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: "Segoe UI", Tahoma, Geneva, Verdana, sans-serif;
        }

        body {
            background: linear-gradient(135deg, #fdfbfb, #ebedee);
            color: #333;
            min-height: 100vh;
            padding: 30px;
            display: flex;
            flex-direction: column;
            align-items: center;
        }

        h2 {
            color: #e67e22;
            margin-bottom: 20px;
            font-size: 28px;
            text-shadow: 1px 1px 2px rgba(0,0,0,0.1);
        }

        p {
            font-size: 18px;
            margin-bottom: 15px;
        }

        table {
            width: 90%;
            border-collapse: collapse;
            margin-bottom: 20px;
            background: white;
            border-radius: 10px;
            overflow: hidden;
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
        }

        table th, table td {
            padding: 12px 15px;
            text-align: center;
            border-bottom: 1px solid #eee;
        }

        table th {
            background: #e67e22;
            color: white;
            font-size: 16px;
            text-transform: uppercase;
        }

        table tr:hover {
            background: #fffaf4;
            transition: 0.2s;
        }

        input[type="number"] {
            width: 60px;
            padding: 5px;
            border: 1px solid #ddd;
            border-radius: 4px;
            text-align: center;
        }

        button {
            background: #e67e22;
            color: white;
            border: none;
            padding: 10px 18px;
            font-size: 16px;
            border-radius: 6px;
            cursor: pointer;
            transition: background 0.3s;
        }

        button:hover {
            background: #d35400;
        }

        a {
            text-decoration: none;
            color: #e67e22;
            font-weight: bold;
            transition: color 0.3s;
        }

        a:hover {
            color: #b84300;
        }

    </style>
</head>
<body>
<h2>Giỏ hàng của bạn</h2>

<c:if test="${empty sessionScope.cart}">
    <p>Giỏ hàng trống</p>
    <a href="index.jsp">Quay lại mua hàng</a>
</c:if>

<c:if test="${not empty sessionScope.cart}">
    <form action="cart" method="post">
        <input type="hidden" name="action" value="update"/>
        <table>
            <tr>
                <th>STT</th>
                <th>Tên sản phẩm</th>
                <th>Giá</th>
                <th>Số lượng</th>
                <th>Thành tiền</th>
                <th>Xóa</th>
            </tr>
            <c:forEach var="item" items="${sessionScope.cart}" varStatus="st">
                <tr>
                    <td>${st.index + 1}</td>
                    <td>${item.product.name}</td>
                    <td>${item.product.price}</td>
                    <td>
                        <input type="number" name="qty_${st.index}" value="${item.quantity}" min="1"/>
                        <input type="hidden" name="index_${st.index}" value="${st.index}"/>
                    </td>
                    <td>${item.product.price * item.quantity}</td>
                    <td>
                        <a href="cart?action=remove&index=${st.index}">Xóa</a>
                    </td>
                </tr>
            </c:forEach>
        </table>

        <button type="submit">Cập nhật số lượng</button>
    </form>

    <br/>
    <a href="index.jsp">Tiếp tục mua hàng</a>
</c:if>

</body>
</html>
