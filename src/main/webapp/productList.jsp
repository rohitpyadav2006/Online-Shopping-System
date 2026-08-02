<%@ page import="java.util.List"%>
<%@ page import="model.Product"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Available Products</title>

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

table{
    width:90%;
    margin:20px auto;
    border-collapse:collapse;
    background:white;
    box-shadow:0 0 10px rgba(0,0,0,0.15);
}

th{
    background:#0066cc;
    color:white;
    padding:12px;
}

td{
    text-align:center;
    padding:10px;
    border:1px solid #ddd;
}

input[type=number]{
    width:70px;
    text-align:center;
}

input[type=submit]{
    width:130px;
}

.back-btn{
    display:block;
    width:180px;
    margin:30px auto;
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

<h2>Available Products</h2>

<table>

<tr>
    <th>Product ID</th>
    <th>Product Name</th>
    <th>Price</th>
    <th>Available Qty</th>
    <th>Select Qty</th>
    <th>Action</th>
</tr>

<%
List<Product> list=(List<Product>)request.getAttribute("productList");

if(list!=null){

for(Product p:list){
%>

<tr>

<td><%=p.getProductId()%></td>

<td><%=p.getProductName()%></td>

<td>Rs. <%=p.getPrice()%></td>

<td><%=p.getQuantity()%></td>

<td>

<form action="CartServlet" method="post">

<input type="hidden"
name="productId"
value="<%=p.getProductId()%>">

<input type="number"
name="quantity"
value="1"
min="1"
max="<%=p.getQuantity()%>"
required>

</td>

<td>

<input type="submit"
value="Add To Cart">

</form>

</td>

</tr>

<%
}
}
%>

</table>

<a href="home.jsp" class="back-btn">Back to Home</a>

</body>
</html>