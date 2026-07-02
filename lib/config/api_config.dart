class ApiConfig {
  static const String baseUrl = 'http://35.255.129.123:8080';
  static const String apiPrefix = '/api/v1';

  static const String register = '$apiPrefix/auth/register';
  static const String login = '$apiPrefix/auth/login';
  static const String logout = '$apiPrefix/auth/logout';
  static const String me = '$apiPrefix/me';

  static const String categories = '$apiPrefix/categories';
  static const String events = '$apiPrefix/events';

  static const String orders = '$apiPrefix/orders';
  static const String tickets = '$apiPrefix/tickets';

  static String eventDetail(int id) => '$events/$id';
  static String orderDetail(int id) => '$orders/$id';
  static String orderCancel(int id) => '$orders/$id/cancel';
  static String orderPay(int id) => '$orders/$id/pay';
  static String ticketDetail(int id) => '$tickets/$id';
}
