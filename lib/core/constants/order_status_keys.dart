class OrderStatusKeys {
  static const String received = 'order_status.received';
  static const String confirmed = 'order_status.confirmed';
  static const String processing = 'order_status.processing';
  static const String shipped = 'order_status.shipped';
  static const String outForDelivery = 'order_status.out_for_delivery';
  static const String withDeliveryAgent = 'order_status.with_delivery_agent';
  static const String delivered = 'order_status.delivered';
  static const String cancelled = 'order_status.cancelled';
  static const String returned = 'order_status.returned';

  static List<String> get allKeys => [
    received,
    confirmed,
    processing,
    shipped,
    outForDelivery,
    withDeliveryAgent,
    delivered,
    cancelled,
    returned,
  ];
}
