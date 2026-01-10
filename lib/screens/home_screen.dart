import 'package:car_rental_app/contracts/HomeView.dart';
import 'package:car_rental_app/data/map_view.dart';
import 'package:car_rental_app/providers/home_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../models/car_model.dart';
import 'booking_list_view.dart';
import 'car_detail_screen.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen>
    implements HomeView {

  int _selectedIndex = 0;
  late HomePresenter _presenter;

  @override
  void initState() {
    super.initState();
    _presenter = ref.read(homePresenterProvider(this));
  }

  final List<Widget> _screens = const [
    CarSelectionView(), // Home
    BookingListView(),  // Bookings
    Center(child: Text("Wallet")),
    Center(child: Text("Profile")),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: AppDrawer(
        onSelectTab: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
      ),
      body: Stack(
        children: [
          IndexedStack(
            index: _selectedIndex,
            children: _screens,
          ),

          if (_selectedIndex == 0)
            const SafeArea(
              child: Padding(
                padding: EdgeInsets.all(12),
                child: HomeTopPanel(),
              ),
            ),
        ],
      ),
      bottomNavigationBar: BottomNav(
        currentIndex: _selectedIndex,
        onTap: (index) => setState(() => _selectedIndex = index),
      ),
    );
  }


  // ===== HomeView IMPLEMENTATION =====

  @override
  void moveCameraToLocation(bool isPickup) {
    if (isPickup) {
      debugPrint("Move camera to PICKUP location");
    } else {
      debugPrint("Move camera to DROP location");
    }
  }

  @override
  void showLocationError(String message) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }
}


class HomeTopPanel extends StatelessWidget {


  const HomeTopPanel({
    super.key,

  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 8,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            /// TOP ROW → Drawer + Notification
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Builder(
                  builder: (context) => IconButton(
                    icon: const Icon(Icons.menu),
                    onPressed: () {
                      Scaffold.of(context).openDrawer();
                    },
                  ),
                ),
                const Icon(Icons.notifications_none),
              ],
            ),

            const SizedBox(height: 8),

          ],
        ),
      ),
    );
  }
}


class BottomNav extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int>? onTap;

  const BottomNav({super.key, this.currentIndex = 0, this.onTap});

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: currentIndex,
      type: BottomNavigationBarType.fixed,
      selectedItemColor: Colors.black,
      unselectedItemColor: Colors.grey,
      onTap: onTap,
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.home),
          label: "Home",
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.history),
          label: "Bookings",
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.account_balance_wallet),
          label: "Wallet",
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.person),
          label: "Profile",
        ),
      ],
    );
  }
}


class AppDrawer extends StatelessWidget {
  final ValueChanged<int> onSelectTab;

  const AppDrawer({super.key, required this.onSelectTab});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        children: [
          const DrawerHeader(
            decoration: BoxDecoration(color: Colors.yellow),
            child: Text(
              "Car Rental App",
              style: TextStyle(color: Colors.white, fontSize: 20),
            ),
          ),

          ListTile(
            leading: const Icon(Icons.history),
            title: const Text("Bookings"),
            onTap: () {
              Navigator.pop(context);
              onSelectTab(1); // 👈 Bookings tab index
            },
          ),

          ListTile(
            leading: const Icon(Icons.wallet),
            title: const Text("Wallet"),
            onTap: () {
              Navigator.pop(context);
              onSelectTab(2);
            },
          ),
        ],
      ),
    );
  }
}


class CarSelectionView extends StatelessWidget {
  const CarSelectionView({super.key});

  @override
  Widget build(BuildContext context) {
    final List<CarModel> cars = [
      CarModel(
        id: "1",
        name: "Hatchback",
        price: "₹10 / km",
        seats: 4,
        luggage: "1 bag",
        availability: "Available",
        icon: Icons.directions_car,
      ),
      CarModel(
        id: "2",
        name: "Sedan",
        price: "₹14 / km",
        seats: 4,
        luggage: "2 bags",
        availability: "Available",
        icon: Icons.car_rental,
      ),
      CarModel(
        id: "3",
        name: "SUV",
        price: "₹18 / km",
        seats: 6,
        luggage: "3 bags",
        availability: "Limited",
        icon: Icons.airport_shuttle,
      ),
    ];

    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(
        12,
        140, // 👈 space for HomeTopPanel (FIX)
        12,
        12,
      ),
      itemCount: cars.length,
      itemBuilder: (context, index) {
        final car = cars[index];

        return GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => CarDetailsScreen(carId: car.id),
              ),
            );
          },
          child: Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: const [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 8,
                )
              ],
            ),
            child: Row(
              children: [
                Icon(car.icon, size: 36),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        car.name,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(car.price),
                    ],
                  ),
                ),
                Text(
                  car.availability,
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: car.availability == "Available"
                        ? Colors.green
                        : Colors.orange,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}







