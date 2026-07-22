package com.shashi.listener;

import javax.servlet.ServletContextEvent;
import javax.servlet.ServletContextListener;
import javax.servlet.annotation.WebListener;

import com.mysql.cj.jdbc.AbandonedConnectionCleanupThread;

@WebListener
public class MySQLCleanupListener
implements ServletContextListener {

	@Override
	public void contextInitialized(
			ServletContextEvent sce) {

		System.out.println(
				"MySQL Cleanup Listener Started");
	}

	@Override
	public void contextDestroyed(
			ServletContextEvent sce) {

		try {

			AbandonedConnectionCleanupThread.checkedShutdown();

			System.out.println(
					"MySQL Cleanup Thread Shutdown Successfully");

		} catch (Exception e) {

			e.printStackTrace();
		}
	}
}
