<%@ page contentType="text/html;charset=UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Tracking Success</title>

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
    color:#333;
}

.btn{
    display:block;
    width:220px;
    margin:15px auto;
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

<h2>Tracking Record Created Successfully!</h2>

<p>Your order tracking has been created successfully.</p>

<a href="inventory.jsp" class="btn">
Update Inventory
</a>

<a href="trackOrder.jsp" class="btn">
Track Another Order
</a>

</div>

</body>
</html>