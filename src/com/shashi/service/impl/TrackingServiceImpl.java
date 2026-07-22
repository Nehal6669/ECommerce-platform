package com.shashi.service.impl;

import java.sql.Connection;
import java.sql.PreparedStatement;

import com.shashi.utility.DBUtil;
import com.shashi.service.TrackingService;

public class TrackingServiceImpl implements TrackingService {

    @Override
    public boolean addTrackingUpdate(
            String orderId,
            String status,
            String location) {

        boolean flag = false;

        try {

            Connection con = DBUtil.provideConnection();

            String sql =
            "INSERT INTO order_tracking(orderid,status_update,current_location) VALUES(?,?,?)";

            PreparedStatement ps =
                    con.prepareStatement(sql);

            ps.setString(1, orderId);
            ps.setString(2, status);
            ps.setString(3, location);

            int x = ps.executeUpdate();

            if(x > 0)
                flag = true;

        } catch(Exception e) {
            e.printStackTrace();
        }

        return flag;
    }
}