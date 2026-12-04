<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8">
    <title>Murach's Java Servlets and JSP</title>
    <link rel="stylesheet" href="<c:url value='/styles/main.css'/>" type="text/css"/>
</head>
<body>
    <h1>Your cart</h1>

    <c:choose>
        <c:when test="${empty cart.items}">
            <p>Your cart is currently empty.</p>
        </c:when>
        <c:otherwise>
            <c:if test="${cart.count == 1}">
                <p>You have 1 item in your cart.</p>
            </c:if>
            <c:if test="${cart.count > 1}">
                <p>You have <c:out value="${cart.count}"/> items in your cart.</p>
            </c:if>

            <table>
                <tr>
                    <th>Quantity</th>
                    <th>Description</th>
                    <th class="right">Price</th>
                    <th class="right">Amount</th>
                    <th></th>
                </tr>
                <c:forEach var="item" items="${cart.items}">
                    <tr>
                        <td>
                            <form action="<c:url value='/cart'/>" method="post" class="quantity-form">
                                <input type="hidden" name="productCode"
                                       value="<c:out value='${item.product.code}'/>">
                                <input type="text" name="quantity"
                                       value="<c:out value='${item.quantity}'/>" id="quantity">
                                <input type="submit" value="Update">
                            </form>
                        </td>
                        <td><c:out value="${item.product.description}"/></td>
                        <td class="right"><c:out value="${item.product.priceCurrencyFormat}"/></td>
                        <td class="right"><c:out value="${item.totalCurrencyFormat}"/></td>
                        <td>
                            <form action="<c:url value='/cart'/>" method="post">
                                <input type="hidden" name="productCode"
                                       value="<c:out value='${item.product.code}'/>">
                                <input type="hidden" name="quantity" value="0">
                                <input type="submit" value="Remove Item">
                            </form>
                        </td>
                    </tr>
                </c:forEach>
                <tr class="total-row">
                    <td colspan="3" class="right">Total:</td>
                    <td class="right"><c:out value="${cart.totalCurrencyFormat}"/></td>
                    <td></td>
                </tr>
            </table>

            <p><b>To change the quantity</b>, enter the new quantity
               and click on the Update button.</p>
        </c:otherwise>
    </c:choose>

    <form action="<c:url value='/cart'/>" method="post" class="inline-form">
        <input type="hidden" name="action" value="shop">
        <input type="submit" value="Continue Shopping">
    </form>

    <c:if test="${not empty cart.items}">
        <form action="<c:url value='/cart'/>" method="post" class="inline-form">
            <input type="hidden" name="action" value="checkout">
            <input type="submit" value="Checkout">
        </form>
    </c:if>
</body>
</html>
