namespace java com.example.orderservice
namespace py order_service
namespace cpp order_service

// Define an order item
struct OrderItem {
  1: i64 productId,
  2: string productName,
  3: i32 quantity,
  4: double price
}

// Define an order
struct Order {
  1: i64 orderId,
  2: i64 customerId,
  3: list<OrderItem> items,
  4: double totalAmount,
  5: string status,
  6: string createdAt
}

// Define exceptions
exception OrderNotFoundException {
  1: string message
}

exception InvalidOrderException {
  1: string message
}

// Define the service
service OrderService {
  // Create a new order
  Order createOrder(1: Order order) throws (1: InvalidOrderException e),
  
  // Get an order by ID
  Order getOrder(1: i64 orderId) throws (1: OrderNotFoundException e),
  
  // Update an order
  Order updateOrder(1: Order order) throws (1: OrderNotFoundException e, 2: InvalidOrderException e),
  
  // Cancel an order
  bool cancelOrder(1: i64 orderId) throws (1: OrderNotFoundException e),
  
  // List orders for a customer
  list<Order> getOrdersByCustomer(1: i64 customerId),
  
  // Process an order (change status to 'processed')
  bool processOrder(1: i64 orderId) throws (1: OrderNotFoundException e)
}