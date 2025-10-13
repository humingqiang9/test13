// /workspace/BTvZQJqhdVFEk1xc.thrift
// Определение сервиса Thrift для обработки заказов

// Структура для элемента заказа
struct OrderItem {
  1: i64 productId,
  2: i32 quantity,
  3: double price,
}

// Структура для заказа
struct Order {
  1: i64 orderId,
  2: list<OrderItem> items,
  3: string customerEmail,
  4: double totalAmount,
}

// Исключение для ошибок обработки
exception OrderProcessingException {
  1: string message,
}

// Сервис для обработки заказов
service OrderProcessor {
  // Метод для создания нового заказа
  Order createOrder(1: list<OrderItem> items, 2: string customerEmail) throws (1: OrderProcessingException ope),

  // Метод для получения информации о заказе по его ID
  Order getOrder(1: i64 orderId) throws (1: OrderProcessingException ope),

  // Метод для обновления статуса заказа (например, "обрабатывается", "отправлен")
  bool updateOrderStatus(1: i64 orderId, 2: string status) throws (1: OrderProcessingException ope),
}