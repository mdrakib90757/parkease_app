import 'package:flutter/material.dart';
import '../../data/models/models.dart';
import '../../data/repositories/parking_repository.dart';

class HostProvider extends ChangeNotifier {
  final ParkingRepository _repository = ParkingRepository();

  bool _isLoading = false;
  List<BookingModel> _recentBookings = [];
  double _todayEarnings = 1250;
  double _weeklyEarnings = 8800;
  double _monthlyEarnings = 45000;
  int _occupancyPercent = 65;
  int _activeBookings = 12;

  bool get isLoading => _isLoading;
  List<BookingModel> get recentBookings => _recentBookings;
  double get todayEarnings => _todayEarnings;
  double get weeklyEarnings => _weeklyEarnings;
  double get monthlyEarnings => _monthlyEarnings;
  int get occupancyPercent => _occupancyPercent;
  int get activeBookings => _activeBookings;

  List<double> get weeklyData => [1200, 1800, 900, 2100, 1500, 800, 500];
  List<String> get weekDays => [
    'সোম',
    'মঙ্গল',
    'বুধ',
    'বৃহস্পতি',
    'শুক্র',
    'শনি',
    'রবি',
  ];

  Future<void> loadDashboard() async {
    _isLoading = true;
    notifyListeners();

    await Future.delayed(const Duration(milliseconds: 600));
    _recentBookings = _repository.getBookings();
    _isLoading = false;
    notifyListeners();
  }

  // Add listing fields
  String _listingName = '';
  String _listingAddress = '';
  String _listingDescription = '';
  double _pricePerHour = 0;
  double _pricePerDay = 0;
  double _pricePerMonth = 0;
  int _listingStep = 1;

  String get listingName => _listingName;
  String get listingAddress => _listingAddress;
  String get listingDescription => _listingDescription;
  double get pricePerHour => _pricePerHour;
  int get listingStep => _listingStep;

  void updateListingField({
    String? name,
    String? address,
    String? description,
    double? hourPrice,
    double? dayPrice,
    double? monthPrice,
  }) {
    if (name != null) _listingName = name;
    if (address != null) _listingAddress = address;
    if (description != null) _listingDescription = description;
    if (hourPrice != null) _pricePerHour = hourPrice;
    if (dayPrice != null) _pricePerDay = dayPrice;
    if (monthPrice != null) _pricePerMonth = monthPrice;
    notifyListeners();
  }

  void nextListingStep() {
    if (_listingStep < 3) {
      _listingStep++;
      notifyListeners();
    }
  }

  void prevListingStep() {
    if (_listingStep > 1) {
      _listingStep--;
      notifyListeners();
    }
  }

  Future<bool> submitListing() async {
    _isLoading = true;
    notifyListeners();
    await Future.delayed(const Duration(seconds: 2));
    _isLoading = false;
    _listingStep = 1;
    notifyListeners();
    return true;
  }

  void resetListing() {
    _listingName = '';
    _listingAddress = '';
    _listingDescription = '';
    _pricePerHour = 0;
    _listingStep = 1;
    notifyListeners();
  }
}
