<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>蛋糕商城 - 品味甜蜜生活</title>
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

        /* 导航栏 */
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

        /* 主视觉区域 */
        .hero {
            margin-top: 70px;
            height: 600px;
            background: linear-gradient(135deg, #fff5f7 0%, #ffe8ec 100%);
            display: flex;
            align-items: center;
            justify-content: center;
            position: relative;
            overflow: hidden;
        }
        .hero::before {
            content: '';
            position: absolute;
            width: 500px;
            height: 500px;
            background: radial-gradient(circle, rgba(255, 107, 157, 0.1) 0%, transparent 70%);
            top: -100px;
            right: -100px;
            border-radius: 50%;
        }
        .hero-content {
            text-align: center;
            z-index: 1;
            max-width: 800px;
            padding: 0 20px;
        }
        .hero h1 {
            font-size: 56px;
            font-weight: 700;
            color: #2d2d2d;
            margin-bottom: 20px;
            line-height: 1.2;
            letter-spacing: -1px;
        }
        .hero h1 span {
            background: linear-gradient(135deg, #ff6b9d, #ffa07a);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }
        .hero p {
            font-size: 20px;
            color: #666;
            margin-bottom: 40px;
            line-height: 1.6;
        }
        .cta-button {
            display: inline-block;
            background: linear-gradient(135deg, #ff6b9d, #ffa07a);
            color: white;
            padding: 16px 48px;
            text-decoration: none;
            border-radius: 50px;
            font-size: 16px;
            font-weight: 600;
            transition: all 0.3s ease;
            box-shadow: 0 10px 30px rgba(255, 107, 157, 0.3);
        }
        .cta-button:hover {
            transform: translateY(-2px);
            box-shadow: 0 15px 40px rgba(255, 107, 157, 0.4);
        }

        /* 特色区域 */
        .features {
            padding: 100px 60px;
            max-width: 1400px;
            margin: 0 auto;
        }
        .section-title {
            text-align: center;
            font-size: 36px;
            font-weight: 600;
            color: #2d2d2d;
            margin-bottom: 60px;
        }
        .features-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 40px;
        }
        .feature-item {
            background: white;
            padding: 50px 40px;
            border-radius: 20px;
            text-align: center;
            transition: all 0.3s ease;
            border: 1px solid #f0f0f0;
        }
        .feature-item:hover {
            transform: translateY(-10px);
            box-shadow: 0 20px 60px rgba(0, 0, 0, 0.08);
            border-color: transparent;
        }
        .feature-icon {
            width: 80px;
            height: 80px;
            margin: 0 auto 25px;
            background: linear-gradient(135deg, #fff5f7, #ffe8ec);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 36px;
        }
        .feature-item h3 {
            font-size: 22px;
            color: #2d2d2d;
            margin-bottom: 15px;
            font-weight: 600;
        }
        .feature-item p {
            color: #888;
            line-height: 1.8;
            font-size: 15px;
        }

        /* 页脚 */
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
<!-- 导航栏 -->
<nav class="navbar">
    <div class="logo">🍰 CakeShop</div>
    <div class="nav-links">
        <a href="${pageContext.request.contextPath}/product/list">全部商品</a>
        <a href="${pageContext.request.contextPath}/cart/list">购物车</a>
        <a href="${pageContext.request.contextPath}/user/center">个人中心</a>
        <a href="${pageContext.request.contextPath}/user/logout">退出</a>
    </div>
</nav>

<!-- 主视觉区域 -->
<section class="hero">
    <div class="hero-content">
        <h1>品味<span>甜蜜</span>生活</h1>
        <p>精选优质食材，匠心烘焙每一款蛋糕<br>让每个特别的日子都充满仪式感</p>
        <a href="${pageContext.request.contextPath}/product/list" class="cta-button">立即选购</a>
    </div>
</section>

<!-- 特色服务 -->
<section class="features">
    <h2 class="section-title">为什么选择我们</h2>
    <div class="features-grid">
        <div class="feature-item">
            <div class="feature-icon">🎂</div>
            <h3>匠心制作</h3>
            <p>严选进口奶油与新鲜水果，专业烘焙师手工制作，确保每一份品质</p>
        </div>
        <div class="feature-item">
            <div class="feature-icon">⚡</div>
            <h3>极速配送</h3>
            <p>专业冷链物流，2小时送达，保鲜包装完好如初，新鲜直达</p>
        </div>
        <div class="feature-item">
            <div class="feature-icon">💎</div>
            <h3>品质保证</h3>
            <p>严格品控流程，不满意无条件退款，让您购物无忧</p>
        </div>
    </div>
</section>

<!-- 页脚 -->
<footer class="footer">
    <p>&copy; 2026 CakeShop. All rights reserved.</p>
    <p>用甜蜜温暖每一个特别时刻</p>
</footer>
</body>
</html>
