<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<html>
<head>
    <title>蛋糕商城 - 精选商品</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        body {
            font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', 'PingFang SC', 'Hiragino Sans GB', 'Microsoft YaHei', sans-serif;
            background: #fafafa;
            color: #333;
        }

        .navbar {
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(10px);
            padding: 0 60px;
            height: 70px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            position: fixed;
            top: 0;
            left: 0;
            right: 0;
            z-index: 1000;
            box-shadow: 0 2px 20px rgba(0, 0, 0, 0.05);
        }
        .logo {
            font-size: 24px;
            font-weight: 600;
            color: #ff6b9d;
            letter-spacing: 1px;
        }
        .nav-links {
            display: flex;
            gap: 40px;
        }
        .nav-links a {
            color: #555;
            text-decoration: none;
            font-size: 15px;
            font-weight: 500;
            transition: all 0.3s ease;
            position: relative;
        }
        .nav-links a::after {
            content: '';
            position: absolute;
            bottom: -5px;
            left: 0;
            width: 0;
            height: 2px;
            background: linear-gradient(90deg, #ff6b9d, #ffa07a);
            transition: width 0.3s ease;
        }
        .nav-links a:hover {
            color: #ff6b9d;
        }
        .nav-links a:hover::after {
            width: 100%;
        }

        .page-header {
            margin-top: 70px;
            background: linear-gradient(135deg, #fff5f7 0%, #ffe8ec 100%);
            padding: 60px 20px;
            text-align: center;
        }
        .page-header h1 {
            font-size: 42px;
            font-weight: 700;
            color: #2d2d2d;
            margin-bottom: 15px;
        }
        .page-header p {
            font-size: 18px;
            color: #666;
        }

        .container {
            max-width: 1400px;
            margin: 0 auto;
            padding: 60px;
        }

        .products-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(320px, 1fr));
            gap: 35px;
            margin-bottom: 60px;
        }

        .product-card {
            background: white;
            border-radius: 20px;
            overflow: hidden;
            transition: all 0.3s ease;
            border: 1px solid #f0f0f0;
        }
        .product-card:hover {
            transform: translateY(-8px);
            box-shadow: 0 20px 60px rgba(0, 0, 0, 0.1);
            border-color: transparent;
        }

        .product-image-wrapper {
            position: relative;
            width: 100%;
            height: 280px;
            overflow: hidden;
            background: linear-gradient(135deg, #fff5f7, #ffe8ec);
        }
        .product-image {
            width: 100%;
            height: 100%;
            object-fit: cover;
            transition: transform 0.5s ease;
        }
        .product-card:hover .product-image {
            transform: scale(1.05);
        }

        .product-info {
            padding: 25px;
        }
        .product-name {
            font-size: 20px;
            font-weight: 600;
            color: #2d2d2d;
            margin-bottom: 10px;
        }
        .product-description {
            color: #888;
            font-size: 14px;
            line-height: 1.6;
            margin-bottom: 15px;
            height: 45px;
            overflow: hidden;
        }
        .product-footer {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-top: 15px;
        }
        .product-price {
            font-size: 24px;
            font-weight: 700;
            color: #ff6b9d;
        }
        .product-price::before {
            content: '¥';
            font-size: 16px;
            margin-right: 2px;
        }

        .add-cart-form {
            display: flex;
            gap: 10px;
            align-items: center;
        }
        .quantity-input {
            width: 60px;
            padding: 8px;
            border: 1px solid #e0e0e0;
            border-radius: 8px;
            text-align: center;
            font-size: 14px;
            transition: border-color 0.3s;
        }
        .quantity-input:focus {
            outline: none;
            border-color: #ff6b9d;
        }
        .btn-add-cart {
            background: linear-gradient(135deg, #ff6b9d, #ffa07a);
            color: white;
            padding: 10px 20px;
            border: none;
            border-radius: 25px;
            cursor: pointer;
            font-size: 14px;
            font-weight: 600;
            transition: all 0.3s ease;
            box-shadow: 0 4px 15px rgba(255, 107, 157, 0.3);
        }
        .btn-add-cart:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 20px rgba(255, 107, 157, 0.4);
        }

        .pagination {
            display: flex;
            justify-content: center;
            align-items: center;
            gap: 10px;
            margin-top: 60px;
            padding: 30px 0;
        }
        .pagination a, .pagination span {
            padding: 10px 16px;
            border-radius: 8px;
            text-decoration: none;
            color: #555;
            background: white;
            border: 1px solid #e0e0e0;
            transition: all 0.3s ease;
            font-size: 14px;
        }
        .pagination a:hover {
            background: #fff5f7;
            border-color: #ff6b9d;
            color: #ff6b9d;
        }
        .pagination .current {
            background: linear-gradient(135deg, #ff6b9d, #ffa07a);
            color: white;
            border-color: transparent;
            font-weight: 600;
        }
        .pagination .disabled {
            opacity: 0.5;
            cursor: not-allowed;
        }
        .pagination .info {
            border: none;
            background: transparent;
            color: #888;
        }

        .footer {
            background: #2d2d2d;
            color: #aaa;
            text-align: center;
            padding: 40px 20px;
            font-size: 14px;
        }
        .footer p {
            margin: 5px 0;
        }
    </style>
</head>
<body>

<nav class="navbar">
    <div class="logo">🍰 CakeShop</div>
    <div class="nav-links">
        <a href="${pageContext.request.contextPath}/product/list">全部商品</a>
        <a href="${pageContext.request.contextPath}/cart/list">购物车</a>
        <a href="${pageContext.request.contextPath}/user/center">个人中心</a>
        <a href="${pageContext.request.contextPath}/user/logout">退出</a>
    </div>
</nav>

<section class="page-header">
    <h1>精选蛋糕</h1>
    <p>匠心烘焙，品味甜蜜生活</p>
</section>

<div class="container">
    <div class="products-grid">
        <c:forEach items="${productPage.records}" var="product" varStatus="status">
            <div class="product-card">
                <div class="product-image-wrapper">
                    <img src="${pageContext.request.contextPath}/images/cake${(product.id % 9) + 1}.jpg"
                         alt="${product.name}"
                         class="product-image"
                         onerror="this.src='${pageContext.request.contextPath}/images/cake1.jpg'">
                </div>
                <div class="product-info">
                    <div class="product-name">${product.name}</div>
                    <div class="product-description">${product.description}</div>
                    <div class="product-footer">
                        <div class="product-price">
                            <fmt:formatNumber value="${product.price}" pattern="#,##0.00"/>
                        </div>
                        <form action="${pageContext.request.contextPath}/cart/add" method="post" class="add-cart-form">
                            <input type="hidden" name="productId" value="${product.id}">
                            <input type="number" name="quantity" value="1" min="1" max="${product.stock}" class="quantity-input">
                            <button type="submit" class="btn-add-cart">加入购物车</button>
                        </form>
                    </div>
                </div>
            </div>
        </c:forEach>
    </div>

    <c:if test="${not empty productPage && productPage.pages > 1}">
        <div class="pagination">
            <c:choose>
                <c:when test="${productPage.current <= 1}">
                    <span class="disabled">上一页</span>
                </c:when>
                <c:otherwise>
                    <a href="${pageContext.request.contextPath}/product/list?pageNum=${productPage.current - 1}&pageSize=${productPage.size}">上一页</a>
                </c:otherwise>
            </c:choose>

            <c:forEach begin="1" end="${productPage.pages}" var="i">
                <c:choose>
                    <c:when test="${i == productPage.current}">
                        <span class="current">${i}</span>
                    </c:when>
                    <c:otherwise>
                        <a href="${pageContext.request.contextPath}/product/list?pageNum=${i}&pageSize=${productPage.size}">${i}</a>
                    </c:otherwise>
                </c:choose>
            </c:forEach>

            <c:choose>
                <c:when test="${productPage.current >= productPage.pages}">
                    <span class="disabled">下一页</span>
                </c:when>
                <c:otherwise>
                    <a href="${pageContext.request.contextPath}/product/list?pageNum=${productPage.current + 1}&pageSize=${productPage.size}">下一页</a>
                </c:otherwise>
            </c:choose>

            <span class="info">第 ${productPage.current}/${productPage.pages} 页，共 ${productPage.total} 件商品</span>
        </div>
    </c:if>

    <c:if test="${empty productPage || productPage.total == 0}">
        <div style="text-align: center; padding: 60px 0; color: #999;">
            <p style="font-size: 18px;">暂无商品</p>
        </div>
    </c:if>

</div>

<footer class="footer">
    <p>&copy; 2026 CakeShop. All rights reserved.</p>
    <p>用甜蜜温暖每一个特别时刻</p>
</footer>

</body>
</html>
