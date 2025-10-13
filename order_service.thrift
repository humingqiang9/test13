namespace java com.example.order

// Типы данных для заказа
struct OrderItem {
  1: required i64 productId,
  2: required string name,
  3: required i32 quantity,
  4: required double price
}

struct Order {
  1: required i64 orderId,
  2: required string customerEmail,
  3: required list<OrderItem> items,
  4: required double totalAmount,
  5: optional string status = "PENDING"
}

// Исключение для ошибок сервиса
exception OrderException {
  1: string message
}

// Сервис обработки заказов
service OrderProcessor {
  // Создать новый заказ
  Order createOrder(1: Order newOrder) throws (1: OrderException oex),

  // Получить информацию о заказе по ID
  Order getOrder(1: i64 orderId) throws (1: OrderException oex),

  // Обновить статус заказа
  void updateOrderStatus(1: i64 orderId, 2: string newStatus) throws (1: OrderException oex),

  // Список всех заказов клиента
  list<Order> getOrdersByCustomer(1: string customerEmail) throws (1: OrderException oex)
}