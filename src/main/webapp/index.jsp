<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Online Shopping System</title>
<link rel="stylesheet" href="style.css">
</head>
<body>

<center>

<h1>🛒 Online Shopping System</h1>

<h3>Welcome to Online Shopping Application</h3>

<hr width="50%">

<h2>Customer Registration</h2>

<form action="CustomerServlet" method="post">

<table>

<tr>
<td><b>Name</b></td>
<td><input type="text" name="name" required></td>
</tr>

<tr>
<td><b>Email</b></td>
<td><input type="email" name="email" required></td>
</tr>

<tr>
<td><b>Password</b></td>
<td><input type="password" name="password" required></td>
</tr>

<tr>
<td><b>Mobile</b></td>
<td><input type="text" name="mobile" required></td>
</tr>

<tr>
<td><b>Address</b></td>
<td><textarea name="address" required></textarea></td>
</tr>

<tr>
<td colspan="2" align="center">
<br>
<input type="submit" value="Register">
</td>
</tr>

</table>

</form>

<br>

<p>Already have an account?</p>

<a href="login.jsp">
    <button>Login</button>
</a>

</center>

</body>
</html>