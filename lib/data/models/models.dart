// User Model
class UserModel {
  final String id;
  final String name;
  final String email;
  final String phone;
  final String? avatarUrl;
  final UserRole role;
  final bool isVerified;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    this.avatarUrl,
    required this.role,
    this.isVerified = false,
  });

  UserModel copyWith({
    String? id,
    String? name,
    String? email,
    String? phone,
    String? avatarUrl,
    UserRole? role,
    bool? isVerified,
  }) {
    return UserModel(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      role: role ?? this.role,
      isVerified: isVerified ?? this.isVerified,
    );
  }
}

enum UserRole { parker, host }

// Parking Spot Model
class ParkingSpot {
  final String id;
  final String name;
  final String nameBn;
  final String address;
  final double lat;
  final double lng;
  final double rating;
  final double pricePerHour;
  final double? pricePerDay;
  final double? pricePerMonth;
  final String hostName;
  final double hostRating;
  final bool isTopHost;
  final bool hasCCTV;
  final bool hasEV;
  final bool isCovered;
  final bool isAvailable;
  final List<String> images;
  final double distanceKm;
  final int totalSlots;
  final int availableSlots;

  ParkingSpot({
    required this.id,
    required this.name,
    required this.nameBn,
    required this.address,
    required this.lat,
    required this.lng,
    required this.rating,
    required this.pricePerHour,
    this.pricePerDay,
    this.pricePerMonth,
    required this.hostName,
    required this.hostRating,
    this.isTopHost = false,
    this.hasCCTV = false,
    this.hasEV = false,
    this.isCovered = false,
    this.isAvailable = true,
    required this.images,
    required this.distanceKm,
    this.totalSlots = 12,
    this.availableSlots = 8,
  });
}

// Booking Model
class BookingModel {
  final String id;
  final String spotId;
  final String spotName;
  final String spotNameBn;
  final DateTime date;
  final String timeSlot;
  final int durationHours;
  final double totalAmount;
  final BookingStatus status;
  final String? qrCode;
  final String parkerName;

  BookingModel({
    required this.id,
    required this.spotId,
    required this.spotName,
    required this.spotNameBn,
    required this.date,
    required this.timeSlot,
    required this.durationHours,
    required this.totalAmount,
    required this.status,
    this.qrCode,
    required this.parkerName,
  });
}

enum BookingStatus { active, pending, completed, cancelled }

// Slot Option
class SlotOption {
  final String labelEn;
  final String labelBn;
  final int hours;

  SlotOption({
    required this.labelEn,
    required this.labelBn,
    required this.hours,
  });
}

// Filter Option
enum ParkingFilter { all, nearby, cheap, ev, secure }
