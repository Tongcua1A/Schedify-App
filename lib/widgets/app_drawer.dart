import 'package:flutter/material.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // HEADER
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: const [
                  Text(
                    'WELCOME TO SCHEDIFY',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  Spacer(),
                  Icon(Icons.arrow_forward, color: Colors.blue),
                ],
              ),
            ),

            const Divider(),

            _drawerItem(Icons.person, 'Profile'),
            _drawerItem(Icons.settings, 'Settings'),
            _drawerItem(Icons.list, 'TaskManager'),

            const Divider(),

            _drawerItem(Icons.category, 'Category'),
            _drawerItem(Icons.star, 'Dashboard'),
          ],
        ),
      ),
    );
  }

  Widget _drawerItem(IconData icon, String title) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      onTap: () {},
    );
  }
}
