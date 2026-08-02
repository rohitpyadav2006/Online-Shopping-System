<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Customer Login</title>

<link rel="stylesheet" href="style.css">

<style>

body{
    margin:0;
    padding:0;
    font-family:Arial, sans-serif;
    background:#f2f2f2;
}

h1{
    text-align:center;
    color:#0066cc;
    margin-top:40px;
}

h2{
    text-align:center;
    color:#333;
    margin-top:10px;
}

hr{
    width:60%;
    margin:20px auto 30px auto;
}

.login-box{
    width:420px;
    margin:0 auto;
    background:white;
    padding:25px;
    border-radius:10px;
    box-shadow:0 0 10px rgba(0,0,0,0.15);
}

.login-box table{
    margin:auto;
}

.login-box td{
    padding:10px;
}

.login-box input[type=email],
.login-box input[type=password]{
    width:220px;
}

.login-box input[type=submit]{
    width:120px;
}

</style>

</head>

<body>

<h1>Online Shopping System</h1>

<hr>

<h2>Customer Login</h2>

<div class="login-box">

<form action="LoginServlet" method="post">

<table>

<tr>
<td><b>Email</b></td>
<td><input type="email" name="email" required></td>
</tr>

<tr>
<td><b>Password</b></td>
<td><input type="password" name="password" required></td>
</tr>

<tr>
<td colspan="2" align="center">
<input type="submit" value="Login">
</td>
</tr>

</table>

</form>

</div>

</body>
</html>