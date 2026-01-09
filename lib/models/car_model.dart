import 'package:flutter/cupertino.dart';

class CarModel {
  final String id;
  final String name;
  final String price;
  final int seats;
  final String luggage;
  final String availability;
  final IconData icon;

  CarModel({
    required this.id,
    required this.name,
    required this.price,
    required this.seats,
    required this.luggage,
    required this.availability,
    required this.icon,
  });
}


