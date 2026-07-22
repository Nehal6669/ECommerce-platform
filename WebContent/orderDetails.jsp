<%@ page language="java"
contentType="text/html; charset=ISO-8859-1"
pageEncoding="ISO-8859-1"%>

<%@ page
import="com.shashi.service.impl.*, 
com.shashi.service.*,
com.shashi.beans.*,
java.util.*,
javax.servlet.ServletOutputStream,
java.io.*"%>

<%@ page import="java.sql.*" %>

<%@ page import="com.shashi.utility.DBUtil" %>

<!DOCTYPE html>

<html>

<head>

<title>Order Details</title>

<meta charset="utf-8">

<meta name="viewport"
content="width=device-width, initial-scale=1">

<link rel="stylesheet"
href="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.0/css/bootstrap.min.css">

<script
src="https://ajax.googleapis.com/ajax/libs/jquery/3.4.1/jquery.min.js"></script>

<script
src="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.0/js/bootstrap.min.js"></script>

<link rel="stylesheet"
href="css/changes.css">

</head>

<body style="background-color: #E6F9E6;">

<%

/* Checking the user credentials */

String userName =
(String) session.getAttribute("username");

String password =
(String) session.getAttribute("password");

if (userName == null || password == null) {

	response.sendRedirect(
	"login.jsp?message=Session Expired, Login Again!!");
}

OrderService dao =
new OrderServiceImpl();

List<OrderDetails> orders =
dao.getAllOrderDetails(userName);

%>

<jsp:include page="header.jsp" />

<div class="text-center"
style="
color: green;
font-size: 24px;
font-weight: bold;">

Order Details

</div>

<!-- Start of Product Items List -->

<div class="container">

<div class="table-responsive">

<table class="table table-hover table-sm">

<thead
style="
background-color: black;
color: white;
font-size: 14px;
font-weight: bold;">

<tr>

<th>Picture</th>

<th>ProductName</th>

<th>OrderId</th>

<th>Quantity</th>

<th>Price</th>

<th>Time</th>

<th>Status</th>

</tr>

</thead>

<tbody
style="
background-color: white;
font-size: 15px;
font-weight: bold;">

<%

for (OrderDetails order : orders) {

	Connection con = null;

	PreparedStatement ps = null;

	ResultSet rs = null;

	String shippingStatus =
	"ORDER_PLACED";

	String trackingLocation =
	"Warehouse";

	try{

		con =
		DBUtil.provideConnection();

		String sql =
		"SELECT shipping_status, "
		+ "tracking_location "
		+ "FROM orders "
		+ "WHERE orderid=?";

		ps =
		con.prepareStatement(sql);

		ps.setString(
		1,
		order.getOrderId());

		rs = ps.executeQuery();

		if(rs.next()){

			shippingStatus =
			rs.getString(
			"shipping_status");

			trackingLocation =
			rs.getString(
			"tracking_location");
		}

	}
	catch(Exception e){

		e.printStackTrace();
	}
	finally{

		try{

			if(rs!=null)
				rs.close();

			if(ps!=null)
				ps.close();

			if(con!=null)
				con.close();

		}
		catch(Exception e){

			e.printStackTrace();
		}
	}

%>

<tr>

<td>

<img
src="./ShowImage?pid=<%=order.getProductId()%>"

style="
width: 50px;
height: 50px;">

</td>

<td>

<%=order.getProdName()%>

</td>

<td>

<%=order.getOrderId()%>

</td>

<td>

<%=order.getQty()%>

</td>

<td>

Rs.
<%=order.getAmount()%>

</td>

<td>

<%=order.getTime()%>

</td>

<td class="text-success">

<b>

<%= shippingStatus %>

</b>

<br>

Location:
<%= trackingLocation %>

<br><br>

<a
href="trackOrder.jsp?orderid=<%=order.getOrderId()%>">

Track Order

</a>

</td>

</tr>

<%
}
%>

</tbody>

</table>

</div>

</div>

<!-- End of Product Items List -->

<%@ include file="footer.html"%>

</body>

</html>