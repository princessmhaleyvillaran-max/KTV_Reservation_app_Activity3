import 'package:flutter/material.dart';
import 'screens/login_screen.dart';
import 'screens/registration_screen.dart';
import 'screens/home_screen.dart';
import 'screens/reservation_screen.dart';
import 'screens/profile_screen.dart';
import 'models/user_model.dart';
import 'models/room_model.dart';
import 'models/reservation_model.dart';

// Main entry point of the KTV Karaoke Bar App
// Professional, aesthetic, and minimalist design
// All 10 Flutter form guidelines implemented
void main() {
  runApp(const KTVApp());
}

class KTVApp extends StatelessWidget {
  const KTVApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'KTV Karaoke Bar',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
        primaryColor: const Color(0xFF5E35B1),
        scaffoldBackgroundColor: const Color(0xFFFAFAFA),
        fontFamily: 'Roboto',
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF5E35B1),
          elevation: 0,
          centerTitle: true,
          iconTheme: IconThemeData(color: Colors.white),
          titleTextStyle: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF5E35B1),
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            elevation: 2,
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Color(0xFFE0E0E0), width: 1),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Color(0xFF5E35B1), width: 2),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Colors.red, width: 1),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Colors.red, width: 2),
          ),
        ),
        cardTheme: CardTheme(
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          margin: const EdgeInsets.symmetric(vertical: 8),
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const LoginScreen(),
        '/register': (context) => const RegistrationScreen(),
        '/home': (context) => const HomeScreen(),
        '/reservation': (context) => const ReservationScreen(),
        '/profile': (context) => const ProfileScreen(),
      },
    );
  }
}

// Global list to store registered users
// Guideline 10: Create a form that saves data into a local list
List<UserModel> registeredUsers = [];

// Currently logged in user
UserModel? currentUser;

// Global list for reservations (Guideline 10)
List<ReservationModel> allReservations = [];

// Available KTV Rooms with images and specifications
List<RoomModel> availableRooms = [
  RoomModel(
    id: '1',
    name: 'Deluxe Suite',
    capacity: 10,
    pricePerHour: 500.0,
    features: ['4K TV', 'Premium Sound System', 'LED Lights', 'Sofa Set'],
    imageUrl:
        'https://images.pexels.com/photos/2747449/pexels-photo-2747449.jpeg', // Party/karaoke room
  ),
  RoomModel(
    id: '2',
    name: 'VIP Lounge',
    capacity: 15,
    pricePerHour: 800.0,
    features: ['85" Smart TV', 'Bose Sound', 'Mini Bar', 'Private Restroom'],
    imageUrl:
        'https://images.pexels.com/photos/4818319/pexels-photo-4818319.jpeg', // Luxury lounge
  ),
  RoomModel(
    id: '3',
    name: 'Standard Room',
    capacity: 6,
    pricePerHour: 300.0,
    features: ['HD TV', 'Good Sound System', 'Comfortable Seating'],
    imageUrl:
        'https://images.pexels.com/photos/15789101/pexels-photo-15789101.jpeg', // Cozy room
  ),
  RoomModel(
    id: '4',
    name: 'Party Hall',
    capacity: 25,
    pricePerHour: 1500.0,
    features: ['Projector', 'DJ Mixer', 'Dance Floor', 'Stage', 'Bar Counter'],
    imageUrl:
        'https://images.pexels.com/photos/2114365/pexels-photo-2114365.jpeg', // Large party space
  ),
];
