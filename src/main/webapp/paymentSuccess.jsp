<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Payment Success</title>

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

p{
    font-size:18px;
}

.btn{
    display:inline-block;
    width:180px;
    margin:15px 10px;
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

<h2>Payment Successful</h2>

<p>Your payment has been completed successfully.</p>

<a href="trackOrder.jsp" class="btn">
Track Your Order
</a>

<a href="index.jsp" class="btn">
Continue Shopping
</a>

</div>

</body>
</html>