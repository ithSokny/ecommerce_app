import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  static const String routeName = "/profile";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Profile"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [

            // Profile Image
            CircleAvatar(
              radius: 60,
              backgroundColor: Colors.grey.shade300,
              backgroundImage: AssetImage("assets/img/item/sokny.jpg"), // or NetworkImage(...)
            ),
            SizedBox(height: 15),
            // Username
            Text(
              "Ith Sokny",
              style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
            ),

            SizedBox(height: 5),

            // Email
            Text(
              "ithsokny972@gmail.com",
              style: TextStyle(fontSize: 16, color: Colors.grey[700]),
            ),

            SizedBox(height: 20),

            Divider(),

            // Info List
            _buildInfoTile(Icons.phone, "Phone", "0967303821"),
            _buildInfoTile(Icons.location_on, "Address", "Phnom Penh, Cambodia"),
            _buildInfoTile(Icons.work, "Job", "Frontend Developer"),

            SizedBox(height: 30),

            // Edit Profile Button
          ],
        ),
      ),
    );
  }

  // A reusable info tile
  Widget _buildInfoTile(IconData icon, String title, String value) {
    return ListTile(
      leading: Icon(icon, size: 30),
      title: Text(title, style: TextStyle(fontSize: 16)),
      subtitle: Text(value, style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500)),
      contentPadding: EdgeInsets.symmetric(vertical: 5),
    );
  }
}
