import '../../models/car_model.dart';

import '../models/car_model.dart';
import 'package:flutter/material.dart';

final List<CarModel> carMockData = [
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

