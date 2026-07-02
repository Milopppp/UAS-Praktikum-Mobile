import 'package:flutter/foundation.dart';
import '../models/order.dart';
import '../models/ticket.dart';
import '../services/api_service.dart';
import '../config/api_config.dart';

class OrderProvider extends ChangeNotifier {
  final ApiService _api;

  List<Order> _orders = [];
  Order? _selectedOrder;
  List<TicketListItem> _tickets = [];
  TicketDetail? _selectedTicket;
  bool _isLoading = false;
  String? _error;
  Map<String, dynamic>? _payResult;

  OrderProvider(this._api);

  List<Order> get orders => _orders;
  Order? get selectedOrder => _selectedOrder;
  List<TicketListItem> get tickets => _tickets;
  TicketDetail? get selectedTicket => _selectedTicket;
  bool get isLoading => _isLoading;
  String? get error => _error;
  Map<String, dynamic>? get payResult => _payResult;

  Future<bool> createOrder(int ticketTypeId, int quantity) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final response = await _api.post(ApiConfig.orders, data: {
        'ticket_type_id': ticketTypeId,
        'quantity': quantity,
      });
      _selectedOrder =
          Order.fromJson(response['data'] as Map<String, dynamic>);
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<void> loadOrders({int page = 1, int perPage = 10}) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final response = await _api.get(ApiConfig.orders, queryParameters: {
        'page': page,
        'per_page': perPage,
      });
      _orders = (response['data'] as List)
          .map((e) => Order.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (e) {
      _error = e.toString();
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<void> loadOrderDetail(int id) async {
    _isLoading = true;
    _error = null;
    _selectedOrder = null;
    notifyListeners();

    try {
      final response = await _api.get(ApiConfig.orderDetail(id));
      _selectedOrder =
          Order.fromJson(response['data'] as Map<String, dynamic>);
    } catch (e) {
      _error = e.toString();
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<bool> cancelOrder(int id) async {
    try {
      final response = await _api.post(ApiConfig.orderCancel(id));
      _selectedOrder =
          Order.fromJson(response['data'] as Map<String, dynamic>);
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return false;
    }
  }

  Future<bool> payOrder(int id, String paymentMethod) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final response = await _api.post(ApiConfig.orderPay(id), data: {
        'payment_method': paymentMethod,
      });
      _payResult = response['data'] as Map<String, dynamic>;
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<void> loadTickets() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final response = await _api.get(ApiConfig.tickets);
      _tickets = (response['data'] as List)
          .map((e) => TicketListItem.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (e) {
      _error = e.toString();
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<void> loadTicketDetail(int id) async {
    _isLoading = true;
    _error = null;
    _selectedTicket = null;
    notifyListeners();

    try {
      final response = await _api.get(ApiConfig.ticketDetail(id));
      _selectedTicket =
          TicketDetail.fromJson(response['data'] as Map<String, dynamic>);
    } catch (e) {
      _error = e.toString();
    }

    _isLoading = false;
    notifyListeners();
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }

  void clearPayResult() {
    _payResult = null;
    notifyListeners();
  }
}
