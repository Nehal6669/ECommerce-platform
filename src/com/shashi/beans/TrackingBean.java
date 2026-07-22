package com.shashi.beans;

public class TrackingBean {

    private int trackingNo;
    private String orderId;
    private String statusUpdate;
    private String currentLocation;
    private String updateTime;

    public int getTrackingNo() {
        return trackingNo;
    }

    public void setTrackingNo(int trackingNo) {
        this.trackingNo = trackingNo;
    }

    public String getOrderId() {
        return orderId;
    }

    public void setOrderId(String orderId) {
        this.orderId = orderId;
    }

    public String getStatusUpdate() {
        return statusUpdate;
    }

    public void setStatusUpdate(String statusUpdate) {
        this.statusUpdate = statusUpdate;
    }

    public String getCurrentLocation() {
        return currentLocation;
    }

    public void setCurrentLocation(String currentLocation) {
        this.currentLocation = currentLocation;
    }

    public String getUpdateTime() {
        return updateTime;
    }

    public void setUpdateTime(String updateTime) {
        this.updateTime = updateTime;
    }
}