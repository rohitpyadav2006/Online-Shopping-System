<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add Product</title>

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
    margin-bottom:25px;
}

.product-box{
    width:420px;
    margin:0 auto;
    background:white;
    padding:25px;
    border-radius:10px;
    box-shadow:0 0 10px rgba(0,0,0,0.15);
}

.product-box label{
    font-weight:bold;
}

.product-box input{
    width:100%;
    padding:10px;
    margin-top:5px;
    margin-bottom:15px;
    box-sizing:border-box;
}

.product-box input[type=submit]{
    background:#0066cc;
    color:white;
    border:none;
    cursor:pointer;
    font-size:16px;
}

.product-box input[type=submit]:hover{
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

<h2>Add Product</h2>

<div class="product-box">

<form action="ProductServlet" method="post">

<label>Product Name</label><br>
<input type="text" name="productName" required>

<label>Price</label><br>
<input type="number" name="price" required>

<label>Quantity</label><br>
<input type="number" name="quantity" required>

<input type="submit" value="Add Product">

</form>

</div>

<a href="home.jsp" class="back-btn">Back to Home</a>

</body>
</html>