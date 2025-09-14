import 'package:flutter/material.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';

// Import your screens
import 'booking_screen.dart';
import 'tracking_screen.dart';
import 'profile_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const HomeContent(),
    const BookingContent(),
    const TrackingContent(),
    const SizedBox(), // placeholder for Profile
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D0D0D),
      body: SafeArea(child: _screens[_currentIndex]),
      bottomNavigationBar: CurvedNavigationBar(
        backgroundColor: Colors.transparent,
        color: const Color(0xFF1A1A1A),
        buttonBackgroundColor: Colors.blueAccent,
        height: 60,
        index: _currentIndex,
        animationDuration: const Duration(milliseconds: 300),
        onTap: (index) {
          if (index == 3) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const ProfileScreen()),
            );
          } else {
            setState(() => _currentIndex = index);
          }
        },
        items: const [
          Icon(Icons.home, size: 28, color: Colors.white),
          Icon(Icons.search, size: 28, color: Colors.white),
          Icon(Icons.notifications, size: 28, color: Colors.white),
          Icon(Icons.person, size: 28, color: Colors.white),
        ],
      ),
    );
  }
}

class HomeContent extends StatelessWidget {
  const HomeContent({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Location + profile
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: const [
                  Icon(Icons.location_on,
                      color: Colors.blueAccent, size: 20),
                  SizedBox(width: 6),
                  Text(
                    "Puducherry, India",
                    style: TextStyle(color: Colors.white, fontSize: 14),
                  ),
                ],
              ),
              const CircleAvatar(
                radius: 18,
                backgroundColor: Colors.grey,
              ),
            ],
          ),
          const SizedBox(height: 20),

          // Greeting
          const Text(
            "Hi, Aashiq 👋",
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            "Let's Book Your Bus",
            style: TextStyle(color: Colors.white70, fontSize: 14),
          ),
          const SizedBox(height: 20),

          // Search box
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF1A1A1A),
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.3),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                )
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildSearchRow("From", "Puducherry"),
                const Divider(color: Colors.white24, thickness: 1),
                _buildSearchRow("To", "Bangalore"),
                const Divider(color: Colors.white24, thickness: 1),
                _buildSearchRow("Date", "5 Sep, 2025", showIcon: true),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blueAccent,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: () {},
                    child: const Text(
                      "Search Buses",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // Quick Actions
          const Text(
            "Quick Actions",
            style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _quickAction(Icons.receipt_long, "Book Ticket"),
              _quickAction(Icons.directions_bus, "Track Bus"),
              _quickAction(Icons.card_travel, "My Trips"),
              _quickAction(Icons.support_agent, "Support"),
            ],
          ),
          const SizedBox(height: 20),

          // Upcoming Bus (UPDATED with lines)
          const Text(
            "Upcoming Bus",
            style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF1A1A1A),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text("Puducherry\n10:00 AM",
                    style: TextStyle(color: Colors.white, fontSize: 14)),

                // --- line + bus + line ---
                Expanded(
                  child: Row(
                    children: const [
                      Expanded(
                        child: Divider(
                          color: Colors.white24,
                          thickness: 1,
                          endIndent: 8,
                        ),
                      ),
                      Icon(Icons.directions_bus, color: Colors.blueAccent),
                      Expanded(
                        child: Divider(
                          color: Colors.white24,
                          thickness: 1,
                          indent: 8,
                        ),
                      ),
                    ],
                  ),
                ),

                const Text("Madurai\n2:30 PM",
                    style: TextStyle(color: Colors.white, fontSize: 14)),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // Popular Routes
          const Text(
            "Popular Routes",
            style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 12),
          _routeTile("Delhi", "Mumbai", "₹1,200"),
          const SizedBox(height: 10),
          _routeTile("Bangalore", "Chennai", "₹600"),
        ],
      ),
    );
  }

  Widget _buildSearchRow(String label, String value, {bool showIcon = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label,
            style: const TextStyle(color: Colors.white54, fontSize: 14)),
        Row(
          children: [
            Text(value,
                style: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w600)),
            if (showIcon) ...[
              const SizedBox(width: 6),
              const Icon(Icons.calendar_today,
                  color: Colors.white54, size: 16),
            ]
          ],
        ),
      ],
    );
  }

  Widget _quickAction(IconData icon, String label) {
    return Column(
      children: [
        CircleAvatar(
          radius: 24,
          backgroundColor: Colors.blueAccent.withOpacity(0.15),
          child: Icon(icon, color: Colors.blueAccent, size: 22),
        ),
        const SizedBox(height: 6),
        Text(label,
            style: const TextStyle(color: Colors.white70, fontSize: 12)),
      ],
    );
  }

  Widget _routeTile(String from, String to, String price) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A1A),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text("$from  →  $to",
              style: const TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.w500)),
          Text(price,
              style: const TextStyle(
                  color: Colors.blueAccent,
                  fontWeight: FontWeight.bold,
                  fontSize: 14)),
        ],
      ),
    );
  }
}
