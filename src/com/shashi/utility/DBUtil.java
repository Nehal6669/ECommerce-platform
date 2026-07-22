package com.shashi.utility;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ResourceBundle;

public class DBUtil {

	public DBUtil() {

	}

	// PROVIDE DATABASE CONNECTION
	public static Connection provideConnection() {

		Connection conn = null;

		try {

			ResourceBundle rb =
					ResourceBundle.getBundle("application");

			String connectionString =
					rb.getString("db.connectionString");

			String driverName =
					rb.getString("db.driverName");

			String username =
					rb.getString("db.username");

			String password =
					rb.getString("db.password");

			// LOAD DRIVER
			Class.forName(driverName);

			// CREATE NEW CONNECTION
			conn = DriverManager.getConnection(
					connectionString,
					username,
					password);

		}
		catch (Exception e) {

			e.printStackTrace();
		}

		return conn;
	}

	// CLOSE CONNECTION
	public static void closeConnection(Connection con) {

		try {

			if (con != null && !con.isClosed()) {

				con.close();
			}

		}
		catch (SQLException e) {

			e.printStackTrace();
		}
	}

	// CLOSE RESULTSET
	public static void closeConnection(ResultSet rs) {

		try {

			if (rs != null && !rs.isClosed()) {

				rs.close();
			}

		}
		catch (SQLException e) {

			e.printStackTrace();
		}
	}

	// CLOSE PREPAREDSTATEMENT
	public static void closeConnection(PreparedStatement ps) {

		try {

			if (ps != null && !ps.isClosed()) {

				ps.close();
			}

		}
		catch (SQLException e) {

			e.printStackTrace();
		}
	}
}