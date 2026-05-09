import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text('Name: Usama Saeed', style: TextStyle(fontSize: 18)),
            SizedBox(height: 8),
            Text('Gender: Male', style: TextStyle(fontSize: 18)),
            SizedBox(height: 8),
            Text('Age: 21', style: TextStyle(fontSize: 18)),
          ],
        ),
      ),
    );
  }
}
