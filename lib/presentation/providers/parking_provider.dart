import 'package:flutter/material.dart';
import '../../data/models/models.dart';
import '../../data/repositories/parking_repository.dart';

enum ParkingLoadState { initial, loading, loaded, error }

class ParkingProvider extends ChangeNotifier {
  final ParkingRepository _repository = ParkingRepository();

  ParkingLoadState _loadState = ParkingLoadState.initial;
  List<ParkingSpot> _allSpots = [];
  List<ParkingSpot> _filteredSpots = [];
  ParkingSpot? _selectedSpot;
  ParkingFilter _activeFilter = ParkingFilter.all;
  String _searchQuery = '';
  int _selectedSlotIndex = 0;
  BookingModel? _lastBooking;

  ParkingLoadState get loadState => _loadState;
  List<ParkingSpot> get spots => _filteredSpots;
  ParkingSpot? get selectedSpot => _selectedSpot;
  ParkingFilter get activeFilter => _activeFilter;
  String get searchQuery => _searchQuery;
  int get selectedSlotIndex => _selectedSlotIndex;
  BookingModel? get lastBooking => _lastBooking;
  List<SlotOption> get slotOptions => _repository.getSlotOptions();
  List<BookingModel> get bookings => _repository.getBookings();

  Future<void> loadSpots() async {
    _loadState = ParkingLoadState.loading;
    notifyListeners();

    await Future.delayed(const Duration(milliseconds: 800));
    _allSpots = _repository.getAllSpots();
    _applyFilter();
    _loadState = ParkingLoadState.loaded;
    notifyListeners();
  }

  void setFilter(ParkingFilter filter) {
    _activeFilter = filter;
    _applyFilter();
    notifyListeners();
  }

  void setSearch(String query) {
    _searchQuery = query;
    _applyFilter();
    notifyListeners();
  }

  void selectSpot(ParkingSpot spot) {
    _selectedSpot = spot;
    _selectedSlotIndex = 0;
    notifyListeners();
  }

  void selectSlot(int index) {
    _selectedSlotIndex = index;
    notifyListeners();
  }

  Future<BookingModel?> bookSpot() async {
    if (_selectedSpot == null) return null;

    await Future.delayed(const Duration(seconds: 1));

    final slot = slotOptions[_selectedSlotIndex];
    final booking = BookingModel(
      id: 'PK-${DateTime.now().millisecondsSinceEpoch % 100000}',
      spotId: _selectedSpot!.id,
      spotName: _selectedSpot!.name,
      spotNameBn: _selectedSpot!.nameBn,
      date: DateTime.now(),
      timeSlot: '3:00 - 6:00',
      durationHours: slot.hours,
      totalAmount: _selectedSpot!.pricePerHour * slot.hours,
      status: BookingStatus.active,
      parkerName: 'You',
    );
    _lastBooking = booking;
    notifyListeners();
    return booking;
  }

  void _applyFilter() {
    List<ParkingSpot> result = List.from(_allSpots);

    if (_searchQuery.isNotEmpty) {
      result = result
          .where(
            (s) =>
                s.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
                s.address.toLowerCase().contains(_searchQuery.toLowerCase()),
          )
          .toList();
    }

    switch (_activeFilter) {
      case ParkingFilter.nearby:
        result.sort((a, b) => a.distanceKm.compareTo(b.distanceKm));
        break;
      case ParkingFilter.cheap:
        result.sort((a, b) => a.pricePerHour.compareTo(b.pricePerHour));
        break;
      case ParkingFilter.ev:
        result = result.where((s) => s.hasEV).toList();
        break;
      case ParkingFilter.secure:
        result = result.where((s) => s.hasCCTV).toList();
        break;
      default:
        break;
    }

    _filteredSpots = result;
  }
}
