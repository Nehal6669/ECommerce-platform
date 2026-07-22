package com.shashi.service;

public interface TrackingService {

    public boolean addTrackingUpdate(
        String orderId,
        String status,
        String location
    );
}