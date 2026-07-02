import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:intl/intl.dart';
import '../providers/event_provider.dart';
import '../models/event.dart';

class EventDetailPage extends StatefulWidget {
  final int eventId;

  const EventDetailPage({super.key, required this.eventId});

  @override
  State<EventDetailPage> createState() => _EventDetailPageState();
}

class _EventDetailPageState extends State<EventDetailPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<EventProvider>().loadEventDetail(widget.eventId);
    });
  }

  @override
  Widget build(BuildContext context) {
    final prov = context.watch<EventProvider>();

    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        iconTheme: IconThemeData(color: Colors.deepPurple[800]),
        title: Text(
          prov.selectedEvent?.title ?? 'Event Detail',
          style: TextStyle(color: Colors.deepPurple[800]),
        ),
      ),
      body: prov.isLoading
          ? const Center(child: CircularProgressIndicator())
          : prov.selectedEvent == null
              ? Center(
                  child: Text(
                    prov.error ?? 'Event not found',
                    style: const TextStyle(fontSize: 16),
                  ),
                )
              : _buildContent(prov.selectedEvent!),
    );
  }

  Widget _buildContent(EventDetail event) {
    final dateFormat = DateFormat('EEEE, MMMM dd, yyyy - HH:mm');

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (event.posterUrl != null)
            CachedNetworkImage(
              imageUrl: event.posterUrl!,
              width: double.infinity,
              height: 220,
              fit: BoxFit.cover,
              placeholder: (_, _) => Container(
                height: 220,
                color: Colors.grey[300],
                child: const Center(child: CircularProgressIndicator()),
              ),
              errorWidget: (_, _, _) => Container(
                height: 220,
                color: Colors.grey[300],
                child: const Icon(Icons.broken_image, size: 48),
              ),
            )
          else
            Container(
              height: 220,
              color: Colors.deepPurple[100],
              child: Center(
                child: Icon(Icons.event, size: 64, color: Colors.deepPurple[300]),
              ),
            ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  event.title,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.deepPurple[50],
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    event.category.name,
                    style: TextStyle(color: Colors.deepPurple[700]),
                  ),
                ),
                const SizedBox(height: 16),
                _infoRow(Icons.access_time, 'Date & Time',
                    dateFormat.format(DateTime.parse(event.eventAt).toLocal())),
                const SizedBox(height: 8),
                _infoRow(Icons.location_on_outlined, 'Venue', event.venue.name),
                const SizedBox(height: 4),
                Padding(
                  padding: const EdgeInsets.only(left: 28),
                  child: Text(
                    '${event.venue.address}, ${event.venue.city}',
                    style: TextStyle(color: Colors.grey[600]),
                  ),
                ),
                if (event.description != null && event.description!.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(top: 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Description',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          event.description!,
                          style: TextStyle(
                            color: Colors.grey[700],
                            height: 1.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                const SizedBox(height: 24),
                const Text(
                  'Ticket Types',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
                ...event.ticketTypes.map(
                  (tt) => _buildTicketTypeCard(event.id, tt),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _infoRow(IconData icon, String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 20, color: Colors.deepPurple[700]),
        const SizedBox(width: 8),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: TextStyle(fontSize: 12, color: Colors.grey[600]),
            ),
            Text(value, style: const TextStyle(fontSize: 15)),
          ],
        ),
      ],
    );
  }

  Widget _buildTicketTypeCard(int eventId, TicketTypeDetail tt) {
    final currencyFormat =
        NumberFormat.currency(locale: 'id', symbol: 'Rp', decimalDigits: 0);

    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    tt.name,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    currencyFormat.format(tt.price),
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.deepPurple[700],
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${tt.remainingQuantity} remaining of ${tt.quota}',
                    style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                  ),
                ],
              ),
            ),
            ElevatedButton(
              onPressed: tt.remainingQuantity == 0
                  ? null
                  : () {
                      Navigator.pushNamed(
                        context,
                        '/checkout',
                        arguments: {
                          'event_id': eventId,
                          'ticket_type_id': tt.id,
                          'ticket_name': tt.name,
                          'price': tt.price,
                          'event_title': context
                              .read<EventProvider>()
                              .selectedEvent
                              ?.title,
                        },
                      );
                    },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple[700],
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: Text(tt.remainingQuantity == 0 ? 'Sold Out' : 'Buy'),
            ),
          ],
        ),
      ),
    );
  }
}
