<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:if test="${empty cart.items}">
    <c:redirect url="/cart.jsp"/>
</c:if>
<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8">
    <title>Murach's Java Servlets and JSP - Checkout</title>
    <link rel="stylesheet" href="<c:url value='/styles/main.css'/>" type="text/css"/>
</head>
<body>
    <h1>Checkout - Order Details</h1>

    <c:if test="${cart.count == 1}">
        <p>You have 1 item in your order.</p>
    </c:if>
    <c:if test="${cart.count > 1}">
        <p>You have <c:out value="${cart.count}"/> items in your order.</p>
    </c:if>

    <table>
        <tr>
            <th>Quantity</th>
            <th>Description</th>
            <th class="right">Price</th>
            <th class="right">Amount</th>
        </tr>
        <c:forEach var="item" items="${cart.items}">
            <tr>
                <td><c:out value="${item.quantity}"/></td>
                <td><c:out value="${item.product.description}"/></td>
                <td class="right"><c:out value="${item.product.priceCurrencyFormat}"/></td>
                <td class="right"><c:out value="${item.totalCurrencyFormat}"/></td>
            </tr>
        </c:forEach>
        <tr class="total-row">
            <td colspan="3" class="right">Total:</td>
            <td class="right"><c:out value="${cart.totalCurrencyFormat}"/></td>
        </tr>
    </table>

    <form action="<c:url value='/cart'/>" method="post" class="inline-form">
        <input type="hidden" name="action" value="completeOrder">
        <input type="submit" value="Confirm Order">
    </form>

    <form action="<c:url value='/cart.jsp'/>" method="get" class="inline-form">
        <input type="submit" value="Back to Cart">
    </form>

    <form action="<c:url value='/cart'/>" method="post" class="inline-form">
        <input type="hidden" name="action" value="shop">
        <input type="submit" value="Continue Shopping">
    </form>
</body>
</html>
