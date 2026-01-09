import 'package:car_rental_app/contracts/HomeView.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../presenter/home_presenter.dart';

final homePresenterProvider =
Provider.family<HomePresenter, HomeView>((ref, view) {
  return HomePresenterImpl(view);
});
