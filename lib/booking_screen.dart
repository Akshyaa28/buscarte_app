import 'package:flutter/material.dart';

class BookingScreen extends StatelessWidget {
  const BookingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const BookingContent();
  }
}

class BookingContent extends StatelessWidget {
  const BookingContent({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top bar
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text("Search buses",
                  style: TextStyle(color: Colors.white, fontSize: 16)),
              Text("My Bookings",
                  style: TextStyle(
                      color: Colors.blueAccent,
                      fontSize: 16,
                      fontWeight: FontWeight.w600)),
            ],
          ),
          const SizedBox(height: 16),

          // Ticket Cards
          _bookingCard(
            title: "Ac Sleeper",
            busName: "Volvo Travels",
            from: "Delhi",
            to: "Mumbai",
            price: "₹1200",
            date: "Today, 23:30",
            status: "Confirmed",
            statusColor: Colors.green,
          ),
          const SizedBox(height: 14),
          _bookingCard(
            title: "Ac Sleeper",
            busName: "RedBus Express",
            from: "Mumbai",
            to: "Delhi",
            price: "₹980",
            date: "28 Aug, 23:45",
            status: "Pending",
            statusColor: Colors.orange,
          ),
          const SizedBox(height: 14),
          _bookingCard(
            title: "Ac Sleeper",
            busName: "State Transport",
            from: "Bangalore",
            to: "Chennai",
            price: "₹450",
            date: "25 Aug, 06:00",
            status: "Cancelled",
            statusColor: Colors.red,
          ),
          const SizedBox(height: 40),
        ],
      ),
    );
  }
}

/// Ticket Card widget
Widget _bookingCard({
  required String title,
  required String busName,
  required String from,
  required String to,
  required String price,
  required String date,
  required String status,
  required Color statusColor,
}) {
  return Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: const Color(0xFF1A1A1A),
      borderRadius: BorderRadius.circular(16),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Top Row (title + price)
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(title,
                style: const TextStyle(color: Colors.white70, fontSize: 13)),
            Text(price,
                style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold)),
          ],
        ),
        const SizedBox(height: 8),

        // Bus Name Chip
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: Colors.grey.shade800,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(busName,
              style: const TextStyle(color: Colors.white, fontSize: 12)),
        ),
        const SizedBox(height: 12),

        // Route Row
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(from,
                style: const TextStyle(
                    color: Colors.white, fontWeight: FontWeight.w600)),
            Expanded(
              child: Row(
                children: const [
                  SizedBox(width: 10),
                  Expanded(
                      child: Divider(color: Colors.white24, thickness: 1)),
                  SizedBox(width: 8),
                  Icon(Icons.directions_bus,
                      color: Colors.blueAccent, size: 20),
                  SizedBox(width: 8),
                  Expanded(
                      child: Divider(color: Colors.white24, thickness: 1)),
                  SizedBox(width: 10),
                ],
              ),
            ),
            Text(to,
                style: const TextStyle(
                    color: Colors.white, fontWeight: FontWeight.w600)),
          ],
        ),
        const SizedBox(height: 12),

        // Date + Status Row
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.grey.shade900,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text("Date: $date",
                  style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 12,
                      fontWeight: FontWeight.w400)),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: statusColor.withOpacity(0.15),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(status,
                  style: TextStyle(
                      color: statusColor,
                      fontSize: 12,
                      fontWeight: FontWeight.w600)),
            ),
          ],
        ),
      ],
    ),
  );
}
