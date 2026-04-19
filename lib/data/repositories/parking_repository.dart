import '../models/models.dart';

class ParkingRepository {
  static final ParkingRepository _instance = ParkingRepository._internal();
  factory ParkingRepository() => _instance;
  ParkingRepository._internal();

  List<ParkingSpot> getAllSpots() {
    return [
      ParkingSpot(
        id: '1',
        name: 'Siddiq Palace',
        nameBn: 'সিদ্দিক প্যালেস',
        address: 'ধানমন্ডি ৩২',
        lat: 23.7461,
        lng: 90.3742,
        rating: 4.8,
        pricePerHour: 30,
        pricePerDay: 200,
        hostName: 'Ahmed Rahim',
        hostRating: 4.9,
        isTopHost: true,
        hasCCTV: true,
        hasEV: false,
        isCovered: true,
        isAvailable: true,
        images: ['parking1', 'parking2'],
        distanceKm: 0.2,
        totalSlots: 12,
        availableSlots: 8,
      ),
      ParkingSpot(
        id: '2',
        name: 'Elite Parking Spot – বনানী',
        nameBn: 'এলিট পার্কিং স্পট – বনানী',
        address: 'Road 11, Block H, Banani, Dhaka',
        lat: 23.7937,
        lng: 90.4066,
        rating: 4.8,
        pricePerHour: 50,
        pricePerDay: 300,
        hostName: 'Ahmed Rahim',
        hostRating: 4.9,
        isTopHost: true,
        hasCCTV: true,
        hasEV: true,
        isCovered: true,
        isAvailable: true,
        images: ['parking3', 'parking4'],
        distanceKm: 0.5,
        totalSlots: 12,
        availableSlots: 6,
      ),
      ParkingSpot(
        id: '3',
        name: 'Gulshan Secure Park',
        nameBn: 'গুলশান সিকিউর পার্ক',
        address: 'Gulshan 2, Dhaka',
        lat: 23.7925,
        lng: 90.4078,
        rating: 4.5,
        pricePerHour: 40,
        pricePerDay: 250,
        hostName: 'Karim Hossain',
        hostRating: 4.7,
        isTopHost: false,
        hasCCTV: true,
        hasEV: false,
        isCovered: false,
        isAvailable: true,
        images: ['parking5'],
        distanceKm: 1.2,
        totalSlots: 20,
        availableSlots: 12,
      ),
      ParkingSpot(
        id: '4',
        name: 'Dhanmondi Parking Plaza',
        nameBn: 'ধানমন্ডি পার্কিং প্লাজা',
        address: 'Dhanmondi 15, Dhaka',
        lat: 23.7452,
        lng: 90.3756,
        rating: 4.3,
        pricePerHour: 25,
        pricePerDay: 180,
        hostName: 'Nasir Uddin',
        hostRating: 4.5,
        isTopHost: false,
        hasCCTV: false,
        hasEV: false,
        isCovered: true,
        isAvailable: false,
        images: ['parking6'],
        distanceKm: 0.8,
        totalSlots: 8,
        availableSlots: 0,
      ),
    ];
  }

  List<BookingModel> getBookings() {
    return [
      BookingModel(
        id: 'PK-98234',
        spotId: '4',
        spotName: 'Dhanmondi Parking Plaza',
        spotNameBn: 'ধানমন্ডি পার্কিং প্লাজা',
        date: DateTime(2024, 10, 12),
        timeSlot: '3:00 - 6:00',
        durationHours: 3,
        totalAmount: 120,
        status: BookingStatus.active,
        parkerName: 'Sakib Al Hasan',
      ),
      BookingModel(
        id: 'PK-98235',
        spotId: '2',
        spotName: 'Elite Parking Spot',
        spotNameBn: 'এলিট পার্কিং স্পট',
        date: DateTime.now(),
        timeSlot: '5:00 - 6:30',
        durationHours: 2,
        totalAmount: 80,
        status: BookingStatus.pending,
        parkerName: 'Tamanna Jahan',
      ),
      BookingModel(
        id: 'PK-98236',
        spotId: '1',
        spotName: 'Siddiq Palace',
        spotNameBn: 'সিদ্দিক প্যালেস',
        date: DateTime.now().add(const Duration(days: 1)),
        timeSlot: '9:00 - 11:00',
        durationHours: 2,
        totalAmount: 150,
        status: BookingStatus.active,
        parkerName: 'Ariful Islam',
      ),
    ];
  }

  List<SlotOption> getSlotOptions() {
    return [
      SlotOption(labelEn: 'Now\n1 hr', labelBn: 'এখন\n১ ঘণ্টা', hours: 1),
      SlotOption(
        labelEn: 'Upcoming\n2 hrs',
        labelBn: 'আসছে\n২ ঘণ্টা',
        hours: 2,
      ),
      SlotOption(
        labelEn: 'Evening\n4 hrs',
        labelBn: 'বিকেল\n৪ ঘণ্টা',
        hours: 4,
      ),
      SlotOption(
        labelEn: 'Full Day\n8 hrs',
        labelBn: 'সারাদিন\n৮ ঘণ্টা',
        hours: 8,
      ),
    ];
  }
}
