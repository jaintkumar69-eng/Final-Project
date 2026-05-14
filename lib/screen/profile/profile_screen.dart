import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../model/User_Model.dart';
import '../login/laogin_scren.dart';

class ProfileScreen extends StatelessWidget {
  final UserModel users;

  const ProfileScreen({super.key, required this.users});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue.shade50,

      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text('Profile', style: GoogleFonts.poppins()),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 30),

            const CircleAvatar(
              radius: 60,
              backgroundColor: Colors.blue,
              child: Icon(Icons.person, color: Colors.white, size: 60),
            ),

            const SizedBox(height: 20),

            Text(
              users.name ?? '',
              style: GoogleFonts.poppins(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            Text(users.email ?? '', style: GoogleFonts.poppins(fontSize: 16)),

            const SizedBox(height: 40),

            ListTile(
              leading: const Icon(Icons.shopping_bag),
              title: const Text('My Orders'),
            ),

            ListTile(
              leading: const Icon(Icons.favorite),
              title: const Text('Wishlist'),
            ),

            ListTile(
              leading: const Icon(Icons.settings),
              title: const Text('Settings'),
            ),

            const Spacer(),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                ),
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => LoginScreen()),
                  );
                },
                child: const Text(
                  'Logout',
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
