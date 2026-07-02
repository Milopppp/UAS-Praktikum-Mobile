import 'package:flutter/foundation.dart' hide Category;
import '../models/category.dart';
import '../models/event.dart';
import '../services/api_service.dart';
import '../config/api_config.dart';

class EventProvider extends ChangeNotifier {
  final ApiService _api;

  List<EventListItem> _events = [];
  List<Category> _categories = [];
  EventDetail? _selectedEvent;
  PaginationMeta? _meta;
  bool _isLoading = false;
  String? _error;

  EventProvider(this._api);

  List<EventListItem> get events => _events;
  List<Category> get categories => _categories;
  EventDetail? get selectedEvent => _selectedEvent;
  PaginationMeta? get meta => _meta;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> loadCategories() async {
    try {
      final response = await _api.get(ApiConfig.categories);
      _categories = (response['data'] as List)
          .map((e) => Category.fromJson(e as Map<String, dynamic>))
          .toList();
      notifyListeners();
    } catch (e) {
      debugPrint('Failed to load categories: $e');
    }
  }

  Future<void> loadEvents({
    int page = 1,
    int perPage = 10,
    String? search,
    int? categoryId,
    String? city,
    String? sort,
  }) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final queryParams = <String, dynamic>{
        'page': page,
        'per_page': perPage,
      };
      if (search != null && search.isNotEmpty) queryParams['search'] = search;
      if (categoryId != null) queryParams['category_id'] = categoryId;
      if (city != null && city.isNotEmpty) queryParams['city'] = city;
      if (sort != null) queryParams['sort'] = sort;

      final response =
          await _api.get(ApiConfig.events, queryParameters: queryParams);
      _events = (response['data'] as List)
          .map((e) => EventListItem.fromJson(e as Map<String, dynamic>))
          .toList();
      if (response['meta'] != null) {
        _meta = PaginationMeta.fromJson(response['meta'] as Map<String, dynamic>);
      }
    } catch (e) {
      _error = e.toString();
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<void> loadEventDetail(int id) async {
    _isLoading = true;
    _error = null;
    _selectedEvent = null;
    notifyListeners();

    try {
      final response = await _api.get(ApiConfig.eventDetail(id));
      _selectedEvent =
          EventDetail.fromJson(response['data'] as Map<String, dynamic>);
    } catch (e) {
      _error = e.toString();
    }

    _isLoading = false;
    notifyListeners();
  }

  void clearSelectedEvent() {
    _selectedEvent = null;
    notifyListeners();
  }
}
