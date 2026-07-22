package com.shashi.srv;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.shashi.utility.DBUtil;

@WebServlet("/UpdateShipping")
public class UpdateShipping extends HttpServlet {

	private static final long serialVersionUID = 1L;

	protected void doPost(
			HttpServletRequest request,
			HttpServletResponse response)
			throws ServletException, IOException {

		String orderId =
				request.getParameter("orderid");

		String status =
				request.getParameter("status");

		String location =
				request.getParameter("location");

		String partner =
				request.getParameter("partner");

		String trackingId =
				request.getParameter("trackingid");

		String deliveryDate =
				request.getParameter("deliverydate");

		Connection con = null;

		PreparedStatement ps = null;

		PreparedStatement ps2 = null;

		try {

			con = DBUtil.provideConnection();

			String sql =
			"UPDATE orders SET "
			+ "shipping_status=?, "
			+ "tracking_location=?, "
			+ "delivery_partner=?, "
			+ "tracking_id=?, "
			+ "estimated_delivery=? "
			+ "WHERE orderid=?";

			ps = con.prepareStatement(sql);

			ps.setString(1, status);
			ps.setString(2, location);
			ps.setString(3, partner);
			ps.setString(4, trackingId);
			ps.setString(5, deliveryDate);
			ps.setString(6, orderId);

			int x = ps.executeUpdate();

			if (x > 0) {

				String trackSql =
				"INSERT INTO order_tracking "
				+ "(orderid,status_update,current_location) "
				+ "VALUES(?,?,?)";

				ps2 =
				con.prepareStatement(trackSql);

				ps2.setString(1, orderId);
				ps2.setString(2, status);
				ps2.setString(3, location);

				ps2.executeUpdate();

				// REDIRECT USER TO TRACK PAGE

				response.sendRedirect(
				"trackOrder.jsp?orderid="
				+ orderId);

			}
			else {

				response.getWriter().println(
				"<h2>Update Failed</h2>");
			}

		}
		catch (Exception e) {

			e.printStackTrace();
		}
		finally {

			try {

				if(ps2 != null)
					ps2.close();

				if(ps != null)
					ps.close();

				if(con != null)
					con.close();

			}
			catch(Exception e){

				e.printStackTrace();
			}
		}
	}

	protected void doGet(
			HttpServletRequest request,
			HttpServletResponse response)
			throws ServletException, IOException {

		doPost(request, response);
	}
}