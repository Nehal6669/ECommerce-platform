# Enhanced Shipping Order Functionality

This plan outlines the steps to enhance the order shipping process by allowing admins to set custom statuses and tracking locations, and integrating an AI-based delivery assistant.

## User Review Required

> [!IMPORTANT]
> The database schema needs to be updated. Ensure that the MySQL service is accessible and the following SQL commands are executed.

## Proposed Changes

### Database Layer

#### [MODIFY] `orders` table
Add new columns for status and tracking location.

```sql
ALTER TABLE orders ADD COLUMN status VARCHAR(50) DEFAULT 'Pending';
ALTER TABLE orders ADD COLUMN tracking_location VARCHAR(100) DEFAULT 'Not Available';
```

### Backend Layer (Java)

#### [MODIFY] [OrderBean.java](file:///c:/Users/kavya/git/shopping-cart/src/com/shashi/beans/OrderBean.java)
- Add `String status` and `String trackingLocation` fields.
- Update constructors.
- Add getters and setters.

#### [MODIFY] [OrderDetails.java](file:///c:/Users/kavya/git/shopping-cart/src/com/shashi/beans/OrderDetails.java)
- Add `String status` and `String trackingLocation` fields.
- Add getters and setters.

#### [MODIFY] [OrderService.java](file:///c:/Users/kavya/git/shopping-cart/src/com/shashi/service/OrderService.java)
- Update `shipNow` signature or add `updateShipment(String orderId, String prodId, String status, String trackingLocation)`.

#### [MODIFY] [OrderServiceImpl.java](file:///c:/Users/kavya/git/shopping-cart/src/com/shashi/service/impl/OrderServiceImpl.java)
- Update SQL queries in `addOrder`, `getAllOrders`, `getOrdersByUserId`, `getAllOrderDetails` to include new columns.
- Implement/Update `shipNow` to handle `status` and `trackingLocation`.

#### [MODIFY] [ShipmentServlet.java](file:///c:/Users/kavya/git/shopping-cart/src/com/shashi/srv/ShipmentServlet.java)
- Extract `status` and `trackingLocation` from request parameters.
- Call the updated service method.

### Frontend Layer (JSP)

#### [MODIFY] [unshippedItems.jsp](file:///c:/Users/kavya/git/shopping-cart/WebContent/unshippedItems.jsp)
- Add a dropdown for Status (Pending, Shipped, Shipping Successfully, Within 2 days).
- Add a text input for Tracking Location.
- Change the action to submit these values to `ShipmentServlet`.

#### [MODIFY] [shippedItems.jsp](file:///c:/Users/kavya/git/shopping-cart/WebContent/shippedItems.jsp)
- Add columns to display Status and Tracking Location.
- Add a button to update status again if needed.

#### [MODIFY] [orderDetails.jsp](file:///c:/Users/kavya/git/shopping-cart/WebContent/orderDetails.jsp)
- Display the status and tracking location to the user.
- Add an "AI Delivery Assistant" section that provides a summary of the order progress.

### AI Integration

#### [NEW] [AIDeliveryAssistant.java](file:///c:/Users/kavya/git/shopping-cart/src/com/shashi/utility/AIDeliveryAssistant.java)
- A utility class to generate friendly delivery updates based on status and location.
- *Note: Since I cannot call external AI APIs directly in the backend without keys, I will implement a "Simulated AI" logic that mimics AI responses or provide a hook for real AI integration.*

## Verification Plan

### Manual Verification
1.  Log in as Admin.
2.  Navigate to "Unshipped Orders".
3.  Select a status (e.g., "Within 2 days") and enter a location (e.g., "Chicago Hub").
4.  Click "Update Shipment".
5.  Verify the order moves to "Shipped Items" with the correct status and location.
6.  Log in as User.
7.  Navigate to "Order Details".
8.  Verify the status, tracking location, and "AI Delivery Assistant" message are visible.
