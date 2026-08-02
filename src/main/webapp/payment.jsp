<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Payment</title>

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

.payment-box{
    width:450px;
    margin:30px auto;
    background:white;
    padding:25px;
    border-radius:10px;
    box-shadow:0 0 10px rgba(0,0,0,0.15);
}

label{
    font-weight:bold;
}

input,select{
    width:100%;
    padding:10px;
    margin-top:8px;
    margin-bottom:15px;
    box-sizing:border-box;
}

button{
    width:100%;
    padding:12px;
    background:#0066cc;
    color:white;
    border:none;
    border-radius:5px;
    font-size:16px;
    cursor:pointer;
}

button:hover{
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


<script>

function changePayment(){

    var method=document.getElementById("paymentMethod").value;


    document.getElementById("upiDiv").style.display="none";
    document.getElementById("cardDiv").style.display="none";
    document.getElementById("bankDiv").style.display="none";


    if(method=="UPI"){

        document.getElementById("upiDiv").style.display="block";

    }

    else if(method=="Credit Card" || method=="Debit Card"){

        document.getElementById("cardDiv").style.display="block";

    }

    else if(method=="Net Banking"){

        document.getElementById("bankDiv").style.display="block";

    }

}

</script>


</head>


<body>


<h1>Online Shopping System</h1>

<h2>Payment</h2>



<div class="payment-box">


<form action="PaymentServlet" method="post">



<label>Order ID</label>


<input type="number"
name="orderId"
value="<%= session.getAttribute("orderId") %>"
readonly>



<label>Select Payment Method</label>


<select name="paymentMethod"
id="paymentMethod"
onchange="changePayment()">


<option value="Cash on Delivery">
Cash on Delivery
</option>


<option value="UPI">
UPI
</option>


<option value="Credit Card">
Credit Card
</option>


<option value="Debit Card">
Debit Card
</option>


<option value="Net Banking">
Net Banking
</option>


</select>



<div id="upiDiv" style="display:none;">


<label>UPI ID</label>


<input type="text"
name="upiId"
placeholder="example@upi">


</div>





<div id="cardDiv" style="display:none;">


<label>Card Number</label>


<input type="text"
name="cardNumber"
placeholder="1234 5678 9012 3456">



<label>Card Holder Name</label>


<input type="text"
name="cardHolder"
placeholder="Enter Card Holder Name">



<label>Expiry Date</label>


<input type="month"
name="expiry">



<label>CVV</label>


<input type="password"
name="cvv"
maxlength="3"
placeholder="CVV">


</div>





<div id="bankDiv" style="display:none;">


<label>Select Bank</label>


<select name="bank">


<option>State Bank of India</option>

<option>HDFC Bank</option>

<option>ICICI Bank</option>

<option>Axis Bank</option>

<option>Bank of Baroda</option>


</select>


</div>





<button type="submit">

Make Payment

</button>



</form>


</div>



<a href="checkout.jsp" class="back-btn">

Back to Checkout

</a>



</body>

</html>