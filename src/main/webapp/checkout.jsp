<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Checkout</title>

<link rel="stylesheet" href="style.css">

<style>

body{
    margin:0;
    padding:0;
    font-family:Arial,sans-serif;
    background:#f2f2f2;
}

h1{
    text-align:center;
    color:#0066cc;
    margin-top:30px;
}

h2{
    text-align:center;
    color:#333;
}

.checkout-box{
    width:420px;
    margin:30px auto;
    background:white;
    padding:25px;
    border-radius:10px;
    box-shadow:0 0 10px rgba(0,0,0,0.15);
}

.checkout-box label{
    font-weight:bold;
}

.checkout-box input[type=number]{
    width:100%;
    padding:10px;
    margin-top:8px;
    margin-bottom:20px;
    box-sizing:border-box;
}

.checkout-box input[type=submit]{
    width:100%;
    padding:12px;
    background:#0066cc;
    color:white;
    border:none;
    border-radius:5px;
    cursor:pointer;
    font-size:16px;
}

.checkout-box input[type=submit]:hover{
    background:#004a99;
}

.back-btn{
    display:block;
    width:180px;
    margin:25px auto;
    padding:12px;
    background:#0066cc;
    color:white;
    text-align:center;
    text-decoration:none;
    border-radius:5px;
    font-weight:bold;
}

.back-btn:hover{
    background:#004a99;
}

</style>

</head>

<body>

<h1>Online Shopping System</h1>

<h2>Checkout</h2>

<div class="checkout-box">

<form action="PlaceOrderServlet" method="post">

<label>Total Amount</label>

<input type="number" name="totalAmount" required>

<input type="submit" value="Place Order">

</form>

</div>

<a href="ViewCartServlet" class="back-btn">Back to Cart</a>

</body>
</html>