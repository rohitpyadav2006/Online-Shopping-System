<%@ page import="java.util.List"%>
<%@ page import="model.Cart"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>My Shopping Cart</title>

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

.remove-btn{

    background:#dc3545;
    color:white;
    padding:8px 15px;
    text-decoration:none;
    border-radius:5px;
    font-weight:bold;

}

.remove-btn:hover{

    background:#b02a37;

}

.bottom-buttons{

    text-align:center;
    margin-top:30px;

}

.bottom-buttons a{

    display:inline-block;
    width:180px;
    padding:12px;
    margin:10px;
    background:#0066cc;
    color:white;
    text-decoration:none;
    border-radius:5px;
    font-weight:bold;

}

.bottom-buttons a:hover{

    background:#004a99;

}

</style>

</head>

<body>

<h1>Online Shopping System</h1>

<h2>My Shopping Cart</h2>

<table>

<tr>
    <th>Cart ID</th>
    <th>Product Name</th>
    <th>Price</th>
    <th>Quantity</th>
    <th>Total</th>
    <th>Action</th>
</tr>

<%
List<Cart> list=(List<Cart>)request.getAttribute("cartList");

double grandTotal=0;

if(list!=null && !list.isEmpty()){

for(Cart c:list){

double total=c.getPrice()*c.getQuantity();

grandTotal+=total;
%>

<tr>

<td><%=c.getCartId()%></td>

<td><%=c.getProductName()%></td>

<td>Rs. <%=c.getPrice()%></td>

<td><%=c.getQuantity()%></td>

<td>Rs. <%=total%></td>

<td>

<a class="remove-btn"
href="RemoveCartServlet?cartId=<%=c.getCartId()%>"
onclick="return confirm('Are you sure you want to remove this item?')">

Remove

</a>

</td>

</tr>

<%
}
%>

<tr>

<td colspan="4" align="right">

<b>Grand Total</b>

</td>

<td colspan="2">

<b>Rs. <%=grandTotal%></b>

</td>

</tr>

<%
}
else{
%>

<tr>

<td colspan="6">

Your Cart is Empty

</td>

</tr>

<%
}
%>

</table>

<div class="bottom-buttons">

<a href="ViewProductServlet">

Continue Shopping

</a>

<a href="checkout.jsp">

Checkout

</a>

</div>

</body>
</html>