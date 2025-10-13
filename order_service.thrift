namespace java com.example.order

// Определение типа данных для элемента заказа
struct OrderItem {
  1: i32 productId,
  2: string name,
  3: i32 quantity,
  4: double price
}

// Определение типа данных для заказа
struct Order {
  1: i32 orderId,
  2: list<OrderItem> items,
  3: string customerEmail,
  4: double totalAmount
}

// Определение исключения для ошибок валидации
exception ValidationException {
  1: string reason
}

// Определение сервиса
service OrderService {

  // Метод для создания заказа
  Order createOrder(1: list<OrderItem> items, 2: string customerEmail) throws (1: ValidationException validationException),

  // Метод для получения заказа по ID
  Order getOrder(1: i32 orderId) throws (1: ValidationException validationException),

  // Метод для обновления статуса заказа (упрощённо, как пример)
  void updateOrderStatus(1: i32 orderId, 2: string status) throws (1: ValidationException validationException)
}