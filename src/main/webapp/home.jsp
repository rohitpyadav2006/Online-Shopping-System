<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8" session="true"%>

<%
if(session.getAttribute("customerId")==null){
    response.sendRedirect("login.jsp");
    return;
}
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Home - Online Shopping</title>

<style>

body{
    margin:0;
    padding:0;
    font-family:Arial, sans-serif;
    background:#f2f2f2;
}

.container{
    width:500px;
    margin:60px auto;
    background:white;
    padding:30px;
    border-radius:10px;
    box-shadow:0px 0px 10px gray;
    text-align:center;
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

hr{
    margin:25px 0;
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
    font-size:17px;
    font-weight:bold;
}

.btn:hover{
    background:#004a99;
}

</style>

</head>

<body>

<div class="container">

<h1>Online Shopping System</h1>

<h2>Login Successful</h2>

<p>
<b>Customer ID :</b>
<%= session.getAttribute("customerId") %>
</p>

<hr>

<a class="btn" href="ViewProductServlet">View Products</a>

<a class="btn" href="viewCart.jsp">View Cart</a>

<a class="btn" href="addProduct.jsp">Add Product</a>

<a class="btn" href="login.jsp">Logout</a>

</div>

</body>
</html>