<%@ page language="java"
contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<!DOCTYPE html>

<html>

<head>

<meta charset="UTF-8">

<title>Update Shipping</title>

<link rel="stylesheet"
href="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.1/css/bootstrap.min.css">

<style>

body{

	background:#f2f2f2;
	font-family:Arial;
}

.container{

	width:500px;
	margin:auto;
	margin-top:40px;
	background:white;
	padding:30px;
	border-radius:10px;
}

input,select{

	width:100%;
	padding:10px;
	margin-top:10px;
	margin-bottom:20px;
}

h2{

	text-align:center;
}

</style>

</head>

<body>

<%

String oid =
request.getParameter("orderid");

%>

<div class="container">

<h2>Update Shipping Status</h2>

<form action="UpdateShipping"
method="post">

Order ID

<input type="text"
name="orderid"
value="<%=oid%>"
readonly>

Shipping Status

<select name="status">

<option>Order Placed</option>

<option>Packed</option>

<option>Shipped</option>

<option>In Transit</option>

<option>Out For Delivery</option>

<option>Delivered</option>

</select>

Current Location

<input type="text"
name="location"
required>

Delivery Partner

<input type="text"
name="partner"
required>

Tracking ID

<input type="text"
name="trackingid"
required>

Estimated Delivery Date

<input type="date"
name="deliverydate"
required>

<button type="submit"
class="btn btn-success btn-block">

Update Shipping

</button>

</form>

</div>

</body>

</html>