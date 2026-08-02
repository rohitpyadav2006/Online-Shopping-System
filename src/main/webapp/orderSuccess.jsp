<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Order Success</title>

<link rel="stylesheet" href="style.css">

<style>

body{
    margin:0;
    padding:0;
    font-family:Arial,sans-serif;
    background:#f2f2f2;
}

.success-box{
    width:500px;
    margin:80px auto;
    background:white;
    padding:30px;
    border-radius:10px;
    text-align:center;
    box-shadow:0 0 10px rgba(0,0,0,0.15);
}

h1{
    color:#0066cc;
}

h2{
    color:green;
}

.order-id{
    font-size:22px;
    font-weight:bold;
    color:#d35400;
    margin:20px;
}

p{
    font-size:18px;
    color:#333;
}

.btn{
    display:block;
    width:220px;
    margin:20px auto;
    padding:12px;
    background:#0066cc;
    color:white;
    text-decoration:none;
    border-radius:5px;
    font-weight:bold;
}

.btn:hover{
    background:#004a99;
}

</style>

</head>

<body>

<div class="success-box">

<h1>Online Shopping System</h1>

<h2>Order Placed Successfully!</h2>

<p>Your order has been placed successfully.</p>


<div class="order-id">

Order ID : <%= session.getAttribute("orderId") %>

</div>


<a href="payment.jsp" class="btn">
Proceed to Payment
</a>


<a href="home.jsp" class="btn">
Back to Home
</a>


</div>

</body>
</html>