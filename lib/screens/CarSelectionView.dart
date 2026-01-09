import 'package:flutter/material.dart';
import '../../data/car_mock_data.dart';
import '../../models/car_model.dart';
import 'car_detail_screen.dart';


class CarSelectionView extends StatelessWidget {
  const CarSelectionView({super.key});

  @override
  Widget build(BuildContext context) {
    final List<CarModel> cars = carMockData;

    return ListView.builder(
      padding: const EdgeInsets.all(12),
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
