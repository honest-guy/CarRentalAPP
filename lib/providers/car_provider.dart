import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/car_mock_data.dart';
import '../models/car_model.dart';

final carProvider = Provider<List<CarModel>>((ref) {
  return carMockData;
});
