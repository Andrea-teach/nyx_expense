import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    // 1. Get the current authenticated user
    final User? user = FirebaseAuth.instance.currentUser;

    return Drawer(
      child: Column(
        children: [
          // 2. Use StreamBuilder to listen to Database changes
          StreamBuilder(
            stream: FirebaseDatabase.instance.ref("users/${user?.uid}").onValue,
            builder: (context, AsyncSnapshot<DatabaseEvent> snapshot) {
              String name = "Loading...";
              String email = user?.email ?? "No email";

              // 3. Extract data from the snapshot
              if (snapshot.hasData && snapshot.data!.snapshot.value != null) {
                final data = Map<dynamic, dynamic>.from(
                    snapshot.data!.snapshot.value as Map);
                name = data['full_name'] ?? "User";
              } else if (snapshot.hasError) {
                name = "Error loading name";
              }

              return UserAccountsDrawerHeader(
                decoration: const BoxDecoration(color: Color(0xFF2A0A5E)),
                accountName: Text(
                  name,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                accountEmail: Text(email),
                currentAccountPicture: CircleAvatar(
                  backgroundColor: Colors.white,
                  child: Text(
                    name.isNotEmpty ? name[0].toUpperCase() : "?",
                    style: const TextStyle(fontSize: 24, color: Color(0xFF2A0A5E)),
                  ),
                ),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.home),
            title: const Text("Home"),
            onTap: () => Navigator.pushReplacementNamed(context, '/home'),
          ),
          ListTile(
            leading: const Icon(Icons.bar_chart),
            title: const Text("Statistics"),
            onTap: () => Navigator.pushReplacementNamed(context, '/statistics'),
          ),
          ListTile(
            leading: const Icon(Icons.add),
            title: const Text("Add Expense "),
            onTap: () => Navigator.pushReplacementNamed(context, '/add-expense'),
          ),
          ListTile(
            leading: const Icon(Icons.receipt),
            title: const Text("Expense"),
            onTap: () => Navigator.pushReplacementNamed(context, '/expense'),
          ),
          ListTile(
            leading: const Icon(Icons.person),
            title: const Text("Profile"),
            onTap: () => Navigator.pushReplacementNamed(context, '/profile'),
          ),
          // Changed Spacer() to Padding to pull the button up
          const Padding(padding: EdgeInsets.only(top: 20)),
          ListTile(
            leading: const Icon(Icons.logout, color: Colors.red),
            title: const Text("Logout"),
            onTap: () async {
              // 4. Proper Logout logic
              await FirebaseAuth.instance.signOut();
              if (!context.mounted) return;
              Navigator.pushReplacementNamed(context, '/login');
            },
          ),
        ],
      ),
    );
  }
}