<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>

<%@ page
	import="com.shashi.service.impl.*, com.shashi.beans.*,com.shashi.service.*,java.util.*"%>

<!DOCTYPE html>
<html>
<head>

<meta http-equiv="Content-Type"
	content="text/html; charset=ISO-8859-1">

<title>Admin Home</title>

<link rel="stylesheet" href="css/changes.css">

<link rel="stylesheet"
href="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.1/css/bootstrap.min.css">

<script
src="https://ajax.googleapis.com/ajax/libs/jquery/3.4.1/jquery.min.js">
</script>

<script
src="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.0/js/bootstrap.min.js">
</script>

</head>

<body style="background-color: #E6F9E6;">

<%

/* Checking admin session */

String userType =
(String) session.getAttribute("usertype");

String userName =
(String) session.getAttribute("username");

String password =
(String) session.getAttribute("password");

if (userType == null || !userType.equals("admin")) {

	response.sendRedirect(
	"login.jsp?message=Access Denied, Login as admin!!");

}

else if (userName == null || password == null) {

	response.sendRedirect(
	"login.jsp?message=Session Expired, Login Again!!");

}

%>

<jsp:include page="header.jsp" />

<%

String message =
request.getParameter("message");

if(message != null){

%>

<div class="alert alert-success text-center">

<%=message%>

</div>

<%
}
%>

<div class="text-center"
style="color: green;
font-size: 24px;
font-weight: bold;">

Shipped Orders

</div>

<div class="container-fluid">

<div class="table-responsive">

<table class="table table-hover table-sm">

<thead
style="background-color: #115884;
color: white;
font-size: 18px;">

<tr>

<th>TransactionId</th>

<th>ProductId</th>

<th>Username</th>

<th>Address</th>

<th>Quantity</th>

<th>Amount</th>

<th>Status</th>

<th>Update Shipping</th>

<th>Track</th>

</tr>

</thead>

<tbody style="background-color: white;">

<%

OrderServiceImpl orderdao =
new OrderServiceImpl();

List<OrderBean> orders =
new ArrayList<OrderBean>();

orders = orderdao.getAllOrders();

int count = 0;

for (OrderBean order : orders) {

	String transId =
	order.getTransactionId();

	String prodId =
	order.getProductId();

	int quantity =
	order.getQuantity();

	int shipped =
	order.getShipped();

	String userId =
	new TransServiceImpl().getUserId(transId);

	String userAddr =
	new UserServiceImpl().getUserAddr(userId);

	if (shipped != 0) {

	count++;

%>

<tr>

<td>

<%=transId%>

</td>

<td>

<a href="./updateProduct.jsp?prodid=<%=prodId%>">

<%=prodId%>

</a>

</td>

<td>

<%=userId%>

</td>

<td>

<%=userAddr%>

</td>

<td>

<%=quantity%>

</td>

<td>

Rs. <%=order.getAmount()%>

</td>

<td>

<span
style="color:green;
font-weight:bold;">

<%= shipped == 1 ?
"SHIPPED" :
"PENDING" %>

</span>

</td>

<td>

<a href="updateShipping.jsp?orderid=<%=transId%>"
class="btn btn-primary">

Update

</a>

</td>

<td>

<a href="trackOrder.jsp?orderid=<%=transId%>"
class="btn btn-warning">

Track

</a>

</td>

</tr>

<%
}
}
%>

<%

if (count == 0) {

%>

<tr
style="background-color: grey;
color: white;">

<td colspan="9"
style="text-align: center;">

No Items Available

</td>

</tr>

<%
}
%>

</tbody>

</table>

</div>

</div>

<%@ include file="footer.html"%>

</body>
</html>