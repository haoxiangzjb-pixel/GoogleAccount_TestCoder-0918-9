// Определение Thrift-сервиса для обработки заказов

namespace java com.example.order
namespace php order
namespace py order

// Типы статусов заказа
enum OrderStatus {
  PENDING = 1,
  CONFIRMED = 2,
  PROCESSING = 3,
  SHIPPED = 4,
  DELIVERED = 5,
  CANCELLED = 6
}

// Структура для представления товара в заказе
struct OrderItem {
  1: i32 productId,
  2: string name,
  3: i32 quantity,
  4: double price
}

// Структура для представления адреса
struct Address {
  1: string street,
  2: string city,
  3: string state,
  4: string zipCode,
  5: string country
}

// Основная структура заказа
struct Order {
  1: i64 id,
  2: list<OrderItem> items,
  3: double totalAmount,
  4: string customerEmail,
  5: Address shippingAddress,
  6: OrderStatus status,
  7: i64 createdAt,
  8: i64 updatedAt
}

// Исключение для ошибок при обработке заказов
exception OrderException {
  1: string message,
  2: i32 errorCode
}

// Сервис для обработки заказов
service OrderService {
  // Создать новый заказ
  i64 createOrder(1: Order order) throws (1: OrderException ex),

  // Получить информацию о заказе по ID
  Order getOrder(1: i64 orderId) throws (1: OrderException ex),

  // Обновить статус заказа
  void updateOrderStatus(1: i64 orderId, 2: OrderStatus status) throws (1: OrderException ex),

  // Получить список всех заказов клиента
  list<Order> getOrdersByCustomer(1: string customerEmail) throws (1: OrderException ex),

  // Отменить заказ
  void cancelOrder(1: i64 orderId) throws (1: OrderException ex)
}