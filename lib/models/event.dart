class CategoryRef {
  final int id;
  final String name;

  CategoryRef({required this.id, required this.name});

  factory CategoryRef.fromJson(Map<String, dynamic> json) {
    return CategoryRef(
      id: json['id'] as int,
      name: json['name'] as String,
    );
  }
}

class VenueListRef {
  final int id;
  final String name;
  final String city;

  VenueListRef({required this.id, required this.name, required this.city});

  factory VenueListRef.fromJson(Map<String, dynamic> json) {
    return VenueListRef(
      id: json['id'] as int,
      name: json['name'] as String,
      city: json['city'] as String,
    );
  }
}

class VenueDetail {
  final int id;
  final String name;
  final String address;
  final String city;

  VenueDetail({
    required this.id,
    required this.name,
    required this.address,
    required this.city,
  });

  factory VenueDetail.fromJson(Map<String, dynamic> json) {
    return VenueDetail(
      id: json['id'] as int,
      name: json['name'] as String,
      address: json['address'] as String,
      city: json['city'] as String,
    );
  }
}

class EventListItem {
  final int id;
  final String title;
  final String slug;
  final String? posterUrl;
  final CategoryRef category;
  final VenueListRef venue;
  final String eventAt;
  final double? minPrice;
  final bool isAvailable;

  EventListItem({
    required this.id,
    required this.title,
    required this.slug,
    this.posterUrl,
    required this.category,
    required this.venue,
    required this.eventAt,
    this.minPrice,
    required this.isAvailable,
  });

  factory EventListItem.fromJson(Map<String, dynamic> json) {
    return EventListItem(
      id: json['id'] as int,
      title: json['title'] as String,
      slug: json['slug'] as String,
      posterUrl: json['poster_url'] as String?,
      category: CategoryRef.fromJson(json['category'] as Map<String, dynamic>),
      venue: VenueListRef.fromJson(json['venue'] as Map<String, dynamic>),
      eventAt: json['event_at'] as String,
      minPrice: (json['min_price'] as num?)?.toDouble(),
      isAvailable: json['is_available'] as bool,
    );
  }
}

class TicketTypeDetail {
  final int id;
  final String name;
  final double price;
  final int quota;
  final int soldQuantity;
  final int remainingQuantity;

  TicketTypeDetail({
    required this.id,
    required this.name,
    required this.price,
    required this.quota,
    required this.soldQuantity,
    required this.remainingQuantity,
  });

  factory TicketTypeDetail.fromJson(Map<String, dynamic> json) {
    return TicketTypeDetail(
      id: json['id'] as int,
      name: json['name'] as String,
      price: (json['price'] as num).toDouble(),
      quota: json['quota'] as int,
      soldQuantity: json['sold_quantity'] as int,
      remainingQuantity: json['remaining_quantity'] as int,
    );
  }
}

class EventDetail {
  final int id;
  final String title;
  final String slug;
  final String? description;
  final String? posterUrl;
  final CategoryRef category;
  final VenueDetail venue;
  final String eventAt;
  final String salesStartAt;
  final String salesEndAt;
  final String status;
  final List<TicketTypeDetail> ticketTypes;

  EventDetail({
    required this.id,
    required this.title,
    required this.slug,
    this.description,
    this.posterUrl,
    required this.category,
    required this.venue,
    required this.eventAt,
    required this.salesStartAt,
    required this.salesEndAt,
    required this.status,
    required this.ticketTypes,
  });

  factory EventDetail.fromJson(Map<String, dynamic> json) {
    return EventDetail(
      id: json['id'] as int,
      title: json['title'] as String,
      slug: json['slug'] as String,
      description: json['description'] as String?,
      posterUrl: json['poster_url'] as String?,
      category: CategoryRef.fromJson(json['category'] as Map<String, dynamic>),
      venue: VenueDetail.fromJson(json['venue'] as Map<String, dynamic>),
      eventAt: json['event_at'] as String,
      salesStartAt: json['sales_start_at'] as String,
      salesEndAt: json['sales_end_at'] as String,
      status: json['status'] as String,
      ticketTypes: (json['ticket_types'] as List)
          .map((e) => TicketTypeDetail.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }
}

class PaginationMeta {
  final int page;
  final int perPage;
  final int total;
  final int totalPages;

  PaginationMeta({
    required this.page,
    required this.perPage,
    required this.total,
    required this.totalPages,
  });

  factory PaginationMeta.fromJson(Map<String, dynamic> json) {
    return PaginationMeta(
      page: json['page'] as int,
      perPage: json['per_page'] as int,
      total: json['total'] as int,
      totalPages: json['total_pages'] as int,
    );
  }
}
