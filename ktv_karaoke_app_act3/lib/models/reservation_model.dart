import 'room_model.dart';

// Reservation Model (Guideline 10: Save data to local list)
// Used to store room booking information
// Updated with add-ons and special requests

class ReservationModel {
  final String id;
  final String firstName;
  final String middleName;
  final String surname;
  final DateTime date;
  final String time;
  final RoomModel room;
  final int hours;
  final bool vipService; // Guideline 5: Checkbox
  final bool extraMicrophones; // Guideline 5: Checkbox
  final bool payNow; // Guideline 5: Switch
  final String specialRequests; // Guideline 9: Controller
  final DateTime createdAt;

  ReservationModel({
    required this.id,
    required this.firstName,
    required this.middleName,
    required this.surname,
    required this.date,
    required this.time,
    required this.room,
    required this.hours,
    required this.vipService,
    required this.extraMicrophones,
    required this.payNow,
    required this.specialRequests,
    required this.createdAt,
  });

  // Get full name
  String get fullName =>
      '$firstName ${middleName.isNotEmpty ? "$middleName " : ""}$surname';

  // Calculate base price
  double get basePrice => room.pricePerHour * hours;

  // Calculate add-ons
  double get addOnsPrice {
    double total = 0;
    if (vipService) total += 500.0;
    if (extraMicrophones) total += 200.0;
    return total;
  }

  // Calculate total price with add-ons
  double get totalPrice => basePrice + addOnsPrice;
}
