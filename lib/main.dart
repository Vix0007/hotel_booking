// Student Name : Vickson Ferrel Anak Raymond Lenggu
// Student ID   : 106641
// Course       : TMA3084 Software Engineering Lab (Sem 1 2026/2027)
// Project      : Hotel Booking Application Using Flutter

import 'package:flutter/material.dart';

void main() => runApp(const HotelApp());

const kPrimary = Color(0xFF1E3A8A);
const kAccent = Color(0xFFF59E0B);

class HotelApp extends StatelessWidget {
  const HotelApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Grand Horizon Hotel',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: kPrimary),
        useMaterial3: true,
        inputDecorationTheme: InputDecorationTheme(
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: kPrimary,
            foregroundColor: Colors.white,
            minimumSize: const Size.fromHeight(50),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
        ),
      ),
      initialRoute: '/signup',
      routes: {
        '/signup': (_) => const SignupPage(),
        '/login': (_) => const LoginPage(),
        '/dashboard': (_) => const DashboardPage(),
        '/rooms': (_) => const RoomListPage(),
      },
    );
  }
}

const imgHotel =
    'https://images.unsplash.com/photo-1566073771259-6a8506099945?w=800';

Widget netImage(String url, {double? height, double? width}) => Image.network(
      url,
      height: height,
      width: width,
      fit: BoxFit.cover,
      errorBuilder: (_, __, ___) => Container(
        height: height,
        width: width,
        color: kPrimary.withValues(alpha: 0.15),
        child: const Icon(Icons.hotel, size: 48, color: kPrimary),
      ),
    );

class AuthScaffold extends StatelessWidget {
  final String title, subtitle;
  final List<Widget> children;
  const AuthScaffold(
      {super.key,
      required this.title,
      required this.subtitle,
      required this.children});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [kPrimary, Color(0xFF3B82F6)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 420),
                child: Column(children: [
                  const Icon(Icons.apartment, size: 64, color: Colors.white),
                  const SizedBox(height: 8),
                  const Text('Grand Horizon Hotel',
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.bold)),
                  const SizedBox(height: 20),
                  Card(
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20)),
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text(title,
                              style: const TextStyle(
                                  fontSize: 22, fontWeight: FontWeight.bold)),
                          Text(subtitle,
                              style: TextStyle(color: Colors.grey[600])),
                          const SizedBox(height: 20),
                          ...children,
                        ],
                      ),
                    ),
                  ),
                ]),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

Widget field(String label, IconData icon, {bool obscure = false}) => Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: TextField(
        obscureText: obscure,
        decoration: InputDecoration(labelText: label, prefixIcon: Icon(icon)),
      ),
    );

class SignupPage extends StatelessWidget {
  const SignupPage({super.key});

  @override
  Widget build(BuildContext context) {
    return AuthScaffold(
      title: 'Create Account',
      subtitle: 'Sign up to start booking your stay',
      children: [
        field('Full Name', Icons.person),
        field('Email Address', Icons.email),
        field('Password', Icons.lock, obscure: true),
        field('Confirm Password', Icons.lock_outline, obscure: true),
        ElevatedButton(
            onPressed: () => Navigator.pushNamed(context, '/login'),
            child: const Text('Sign Up')),
        TextButton(
            onPressed: () => Navigator.pushNamed(context, '/login'),
            child: const Text('Already have an account? Log in')),
      ],
    );
  }
}

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return AuthScaffold(
      title: 'Welcome Back',
      subtitle: 'Log in to continue',
      children: [
        field('Email or Username', Icons.person),
        field('Password', Icons.lock, obscure: true),
        ElevatedButton(
            onPressed: () => Navigator.pushNamed(context, '/dashboard'),
            child: const Text('Log In')),
        TextButton(
            onPressed: () => Navigator.pushNamed(context, '/signup'),
            child: const Text("Don't have an account? Sign up")),
      ],
    );
  }
}

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  DateTime? checkIn, checkOut;

  String fmt(DateTime? d) =>
      d == null ? 'Select date' : '${d.day}/${d.month}/${d.year}';

  Future<void> pick(bool isIn) async {
    final now = DateTime.now();
    final d = await showDatePicker(
      context: context,
      initialDate: isIn ? now : (checkIn ?? now).add(const Duration(days: 1)),
      firstDate: isIn ? now : (checkIn ?? now),
      lastDate: now.add(const Duration(days: 365)),
    );
    if (d != null) {
      setState(() {
        if (isIn) {
          checkIn = d;
          if (checkOut != null && !checkOut!.isAfter(d)) checkOut = null;
        } else {
          checkOut = d;
        }
      });
    }
  }

  Widget dateBox(String label, DateTime? d, bool isIn) => Expanded(
        child: OutlinedButton.icon(
          style: OutlinedButton.styleFrom(
            padding: const EdgeInsets.symmetric(vertical: 14),
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12)),
          ),
          onPressed: () => pick(isIn),
          icon: const Icon(Icons.calendar_month),
          label: Column(children: [
            Text(label, style: const TextStyle(fontSize: 11)),
            Text(fmt(d),
                style: const TextStyle(fontWeight: FontWeight.bold)),
          ]),
        ),
      );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
        backgroundColor: kPrimary,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
              icon: const Icon(Icons.logout),
              onPressed: () => Navigator.pushNamed(context, '/login'))
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        selectedItemColor: kPrimary,
        onTap: (i) {
          if (i == 1) Navigator.pushNamed(context, '/rooms');
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.bed), label: 'Rooms'),
        ],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 600),
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              const Text('Hello, Vickson!',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              Text('Where would you like to stay today?',
                  style: TextStyle(color: Colors.grey[600])),
              const SizedBox(height: 16),
              ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Stack(children: [
                  netImage(imgHotel, height: 200, width: double.infinity),
                  Positioned(
                    left: 0,
                    right: 0,
                    bottom: 0,
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      color: Colors.black54,
                      child: const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Grand Horizon Hotel',
                              style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold)),
                          Row(children: [
                            Icon(Icons.location_on,
                                color: kAccent, size: 16),
                            Text(' Kuching, Sarawak  ',
                                style: TextStyle(color: Colors.white)),
                            Icon(Icons.star, color: kAccent, size: 16),
                            Text(' 4.8',
                                style: TextStyle(color: Colors.white)),
                          ]),
                        ],
                      ),
                    ),
                  ),
                ]),
              ),
              const SizedBox(height: 20),
              const Text('Select your stay',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),
              Row(children: [
                dateBox('Check-in', checkIn, true),
                const SizedBox(width: 12),
                dateBox('Check-out', checkOut, false),
              ]),
              const SizedBox(height: 16),
              ElevatedButton.icon(
                onPressed: () => Navigator.pushNamed(context, '/rooms'),
                icon: const Icon(Icons.search),
                label: const Text('View Available Rooms'),
              ),
              const SizedBox(height: 20),
              const Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _Info(Icons.wifi, 'Free Wi-Fi'),
                  _Info(Icons.pool, 'Pool'),
                  _Info(Icons.restaurant, 'Restaurant'),
                  _Info(Icons.local_parking, 'Parking'),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Info extends StatelessWidget {
  final IconData icon;
  final String label;
  const _Info(this.icon, this.label);

  @override
  Widget build(BuildContext context) => Column(children: [
        CircleAvatar(
            backgroundColor: kPrimary.withValues(alpha: 0.1),
            child: Icon(icon, color: kPrimary)),
        const SizedBox(height: 4),
        Text(label, style: const TextStyle(fontSize: 12)),
      ]);
}

class Room {
  final String name, type, desc;
  final int price;
  final String img;
  final List<String> facilities;
  const Room(this.name, this.type, this.desc, this.price, this.img,
      this.facilities);
}

const rooms = [
  Room('Standard Room', 'Single', 'Cosy room with city view and queen bed.',
      150, 'https://images.unsplash.com/photo-1611892440504-42a792e24d32?w=600',
      ['Wi-Fi', 'TV', 'Air-conditioning']),
  Room('Deluxe Room', 'Double', 'Spacious room with balcony and work desk.',
      250, 'https://images.unsplash.com/photo-1590490360182-c33d57733427?w=600',
      ['Wi-Fi', 'Breakfast', 'Mini bar']),
  Room('Executive Suite', 'Suite', 'Luxury suite with living area and bathtub.',
      450, 'https://images.unsplash.com/photo-1582719478250-c89cae4dc85b?w=600',
      ['Wi-Fi', 'Breakfast', 'Pool access', 'Parking']),
];

class RoomListPage extends StatefulWidget {
  const RoomListPage({super.key});

  @override
  State<RoomListPage> createState() => _RoomListPageState();
}

class _RoomListPageState extends State<RoomListPage> {
  double maxPrice = 500;
  String roomType = 'Any';
  final facilities = {
    'Wi-Fi': true,
    'Breakfast': false,
    'Parking': false,
    'Swimming pool': false,
  };
  final expanded = <int>{};

  List<int> get visible {
    final out = <int>[];
    for (var i = 0; i < rooms.length; i++) {
      final r = rooms[i];
      if (r.price > maxPrice) continue;
      if (roomType != 'Any' && r.type != roomType) continue;
      out.add(i);
    }
    return out;
  }

  @override
  Widget build(BuildContext context) {
    final list = visible;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Available Rooms'),
        backgroundColor: kPrimary,
        foregroundColor: Colors.white,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 1,
        selectedItemColor: kPrimary,
        onTap: (i) {
          if (i == 0) Navigator.pushNamed(context, '/dashboard');
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.bed), label: 'Rooms'),
        ],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 600),
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Max price: RM ${maxPrice.round()} / night',
                          style:
                              const TextStyle(fontWeight: FontWeight.bold)),
                      Slider(
                        value: maxPrice,
                        min: 100,
                        max: 500,
                        divisions: 8,
                        label: 'RM ${maxPrice.round()}',
                        onChanged: (v) => setState(() => maxPrice = v),
                      ),
                      const Text('Room type',
                          style: TextStyle(fontWeight: FontWeight.bold)),
                      Wrap(
                        spacing: 8,
                        children: [
                          for (final t in ['Any', 'Single', 'Double', 'Suite'])
                            Row(mainAxisSize: MainAxisSize.min, children: [
                              Radio<String>(
                                value: t,
                                groupValue: roomType,
                                onChanged: (v) =>
                                    setState(() => roomType = v!),
                              ),
                              Text(t),
                            ]),
                        ],
                      ),
                      const Text('Additional facilities',
                          style: TextStyle(fontWeight: FontWeight.bold)),
                      Wrap(
                        spacing: 8,
                        children: [
                          for (final e in facilities.entries)
                            Row(mainAxisSize: MainAxisSize.min, children: [
                              Checkbox(
                                value: e.value,
                                onChanged: (v) =>
                                    setState(() => facilities[e.key] = v!),
                              ),
                              Text(e.key),
                            ]),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 8),
              if (list.isEmpty)
                const Padding(
                  padding: EdgeInsets.all(24),
                  child: Center(child: Text('No rooms match your filters.')),
                ),
              for (final i in list) _roomCard(i),
            ],
          ),
        ),
      ),
    );
  }

  Widget _roomCard(int i) {
    final r = rooms[i];
    return Card(
      clipBehavior: Clip.antiAlias,
      margin: const EdgeInsets.only(bottom: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          netImage(r.img, height: 160, width: double.infinity),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(r.name,
                        style: const TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold)),
                    Chip(
                      label: Text(r.type),
                      visualDensity: VisualDensity.compact,
                    ),
                  ],
                ),
                Text('RM ${r.price}',
                    style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: kPrimary)),
              ],
            ),
          ),
          ExpansionPanelList(
            elevation: 0,
            expansionCallback: (_, __) => setState(
                () => expanded.contains(i) ? expanded.remove(i) : expanded.add(i)),
            children: [
              ExpansionPanel(
                isExpanded: expanded.contains(i),
                canTapOnHeader: true,
                headerBuilder: (_, __) => const ListTile(
                    title: Text('Description & facilities')),
                body: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(r.desc),
                        const SizedBox(height: 8),
                        Wrap(spacing: 6, children: [
                          for (final f in r.facilities)
                            Chip(
                                label: Text(f),
                                visualDensity: VisualDensity.compact),
                        ]),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
