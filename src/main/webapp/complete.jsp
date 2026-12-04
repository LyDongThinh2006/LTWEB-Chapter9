<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:if test="${empty orderItems}">
    <c:redirect url="/loadProducts"/>
</c:if>
<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8">
    <title>Murach's Java Servlets and JSP - Order Complete</title>
    <link rel="stylesheet" href="<c:url value='/styles/main.css'/>" type="text/css"/>
</head>
<body>
    <h1>Thank you for your order!</h1>
    <p>Your order was placed on <c:out value="${orderDate}"/>.</p>

    <table>
        <tr>
            <th>Quantity</th>
            <th>Description</th>
            <th class="right">Price</th>
            <th class="right">Amount</th>
        </tr>
        <c:forEach var="item" items="${orderItems}">
            <tr>
                <td><c:out value="${item.quantity}"/></td>
                <td><c:out value="${item.product.description}"/></td>
                <td class="right"><c:out value="${item.product.priceCurrencyFormat}"/></td>
                <td class="right"><c:out value="${item.totalCurrencyFormat}"/></td>
            </tr>
        </c:forEach>
        <tr class="total-row">
            <td colspan="3" class="right">Total:</td>
            <td class="right"><c:out value="${orderTotal}"/></td>
        </tr>
    </table>

    <form action="<c:url value='/cart'/>" method="post" class="inline-form">
        <input type="hidden" name="action" value="shop">
        <input type="submit" value="Continue Shopping">
    </form>
</body>
</html>
