<%@ page language="java"
contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<%@ page import="java.sql.*" %>

<%@ page import="com.shashi.utility.DBUtil" %>

<!DOCTYPE html>

<html>

<head>

<meta charset="UTF-8">

<title>Track Order</title>

<link rel="stylesheet"
href="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.1/css/bootstrap.min.css">

<style>

body{

	background:#f2f2f2;
	font-family:Arial;
}

.container{

	margin-top:30px;
	background:white;
	padding:30px;
	border-radius:10px;
}

h2{

	text-align:center;
	color:green;
	margin-bottom:30px;
}

.table{

	margin-top:20px;
}

.status{

	font-size:20px;
	font-weight:bold;
	color:green;
}

</style>

</head>

<body>

<div class="container">

<h2>Track Your Order</h2>

<%

String orderId =
request.getParameter("orderid");

Connection con = null;

PreparedStatement ps = null;

PreparedStatement ps2 = null;

ResultSet rs = null;

ResultSet rs2 = null;

try{

	con = DBUtil.provideConnection();

	String sql =
	"SELECT * FROM orders WHERE orderid=?";

	ps = con.prepareStatement(sql);

	ps.setString(1, orderId);

	rs = ps.executeQuery();

	if(rs.next()){

%>

<div class="row">

<div class="col-md-6">

<h4>

Order ID:
<%= rs.getString("orderid") %>

</h4>

<h4>

Shipping Status:

<span class="status">

<%= rs.getString("shipping_status") %>

</span>

</h4>

<h4>

Current Location:
<%= rs.getString("tracking_location") %>

</h4>

<h4>

Delivery Partner:
<%= rs.getString("delivery_partner") %>

</h4>

<h4>

Tracking ID:
<%= rs.getString("tracking_id") %>

</h4>

<h4>

Estimated Delivery:
<%= rs.getString("estimated_delivery") %>

</h4>

</div>

</div>

<hr>

<h3>Tracking History</h3>

<table class="table table-bordered">

<tr
style="background:#115884;color:white;">

<th>Status</th>

<th>Location</th>

<th>Updated Time</th>

</tr>

<%

String trackSql =
"SELECT * FROM order_tracking "
+ "WHERE orderid=? "
+ "ORDER BY update_time DESC";

ps2 = con.prepareStatement(trackSql);

ps2.setString(1, orderId);

rs2 = ps2.executeQuery();

while(rs2.next()){

%>

<tr>

<td>

<%= rs2.getString("status_update") %>

</td>

<td>

<%= rs2.getString("current_location") %>

</td>

<td>

<%= rs2.getString("update_time") %>

</td>

</tr>

<%
}
%>

</table>

<%
}
else{
%>

<h3 style="color:red;text-align:center;">

Order Not Found

</h3>

<%
}

}
catch(Exception e){

	e.printStackTrace();
}
finally{

	try{

		if(rs!=null)
			rs.close();

		if(rs2!=null)
			rs2.close();

		if(ps!=null)
			ps.close();

		if(ps2!=null)
			ps2.close();

		if(con!=null)
			con.close();

	}
	catch(Exception e){

		e.printStackTrace();
	}
}
%>

</div>

</body>

</html>