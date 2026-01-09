import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../contracts/car_details_view.dart';
import '../data/CarRepository.dart';
import '../models/car_model.dart';
import '../models/booking_model.dart';
import '../presenter/CarDetailsPresenter.dart';
import '../providers/booking_provider.dart';

class CarDetailsScreen extends ConsumerStatefulWidget {
  final String carId;

  const CarDetailsScreen({super.key, required this.carId});

  @override
  ConsumerState<CarDetailsScreen> createState() =>
      _CarDetailsScreenState();
}

class _CarDetailsScreenState extends ConsumerState<CarDetailsScreen>
    implements CarDetailsView {

  late CarDetailsPresenter presenter;
  CarModel? car;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    presenter = CarDetailsPresenter(this, CarRepository());
    presenter.loadCarDetails(widget.carId);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Car Details")),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : car == null
          ? const Center(child: Text("Car not found"))
          : _buildCarDetails(),
    );
  }

  Widget _buildCarDetails() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Icon(car!.icon, size: 80),
          const SizedBox(height: 24),

          _row("Type", car!.name),
          _row("Price", car!.price),
          _row("Seats", car!.seats.toString()),
          _row("Luggage", car!.luggage),
          _row(
            "Availability",
            car!.availability,
            color: car!.availability == "Available"
                ? Colors.green
                : Colors.red,
          ),

          const Spacer(),

          SizedBox(
            width: double.infinity,
            height: 52,
            child: ElevatedButton(
              onPressed: car!.availability == "Available"
                  ? () => presenter.onBookClicked(car!)
                  : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green, // ✅ green button
                foregroundColor: Colors.white, // text color
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12), // optional: rounded corners
                ),
              ),
              child: const Text(
                "Book Now",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ),
          ),

        ],
      ),
    );
  }

  Widget _row(String label, String value, {Color? color}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
          Text(value, style: TextStyle(color: color)),
        ],
      ),
    );
  }

  // ===== View callbacks =====

  @override
  void showLoading() => setState(() => isLoading = true);

  @override
  void hideLoading() => setState(() => isLoading = false);

  @override
  void showCarDetails(CarModel car) {
    setState(() => this.car = car);
  }

  @override
  void showBookingDisabled() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Car not available")),
    );
  }

  // ===== Booking Bottom Sheet =====

  @override
  void showBookingSheet(CarModel car) {
    final dateTime = _randomDateTime();
    final personName = _randomName();

    // 1️⃣ Add booking first
    ref.read(bookingProvider.notifier).addBooking(
      BookingModel(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        carName: car.name,
        price: car.price,
        dateTime: dateTime,
        personName: personName,
      ),
    );

    // 2️⃣ Show confirmation BottomSheet
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) {
        return SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.only(
              left: 16,
              right: 16,
              top: 16,
              bottom: MediaQuery.of(context).viewInsets.bottom + 16,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.check_circle_outline,
                  size: 60,
                  color: Colors.green,
                ),
                const SizedBox(height: 16),
                const Text(
                  "Booking Confirmed!",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16),
                _row("Car", car.name),
                _row("Price", car.price),
                _row("Date & Time", dateTime),
                _row("Booked By", personName),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    child: const Text("Close"),
                    onPressed: () {
                      Navigator.pop(context); // close confirmation sheet
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }


  // ===== Helpers =====

  String _randomName() {
    const names = ["Ravi", "Amit", "Suresh", "Anil", "Rahul"];
    final rnd = Random();
    return names[rnd.nextInt(names.length)];
  }

  String _randomDateTime() {
    final now = DateTime.now().add(const Duration(hours: 2));
    return "${now.day}/${now.month}/${now.year} - ${now.hour}:${now.minute}";
  }



}
