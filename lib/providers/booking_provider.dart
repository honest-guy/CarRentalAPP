import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/booking_model.dart';

final bookingProvider =
StateNotifierProvider<BookingNotifier, List<BookingModel>>(
      (ref) => BookingNotifier(),
);

class BookingNotifier extends StateNotifier<List<BookingModel>> {
  BookingNotifier() : super([]);

  void addBooking(BookingModel booking) {
    state = [...state, booking];
  }
}

