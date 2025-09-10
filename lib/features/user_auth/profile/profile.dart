//profile.dart

import 'package:doseup/features/user_auth/pages/signin.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:doseup/features/user_auth/cart/cart.dart';
import 'package:doseup/features/user_auth/category/category.dart';
import 'package:doseup/features/user_auth/home/home.dart';
import 'package:doseup/features/user_auth/wishlist/wishlist.dart';
import 'package:doseup/config/theme.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({Key? key}) : super(key: key);

  @override
  _ProfilePageState createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  int _selectedIndex = 4;

  // Firebase Authentication instance
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // User data
  String userFullName = "John Doe";  // Default value
  String userEmail = "No email available";  // Default value
  String userPhone = "No phone number available";  // Default value

  // Address list (initially empty)
  List<String> addresses = [];
  String? primaryAddress;

  @override
  void initState() {
    super.initState();
    _loadUserData();  // Load user data when the screen is initialized
  }

  // Load user data from Firebase
  Future<void> _loadUserData() async {
    User? user = _auth.currentUser;

    if (user != null) {
      setState(() {
        userFullName = user.displayName ?? "John Doe";  // Use the displayName or fallback to default
        userEmail = user.email ?? "No email available";
        userPhone = user.phoneNumber ?? "No phone number available";
      });
    }
  }

  // Sign out user
  void _signOut() async {
    await _auth.signOut();
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const SignInPage()),
    );
  }

  // Address actions
  void _addAddress() {
    // Add new address
    setState(() {
      addresses.add("New Address");
    });
  }

  void _editAddress(int index) {
    // This should open a dialog or a new screen to edit the address at the specified index
    TextEditingController controller = TextEditingController(text: addresses[index]);
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Edit Address'),
          content: TextField(
            controller: controller,
            decoration: const InputDecoration(hintText: 'Enter new address'),
          ),
          actions: [
            TextButton(
              onPressed: () {
                setState(() {
                  addresses[index] = controller.text;
                });
                Navigator.pop(context);
              },
              child: const Text('Save'),
            ),
          ],
        );
      },
    );
  }

  void _deleteAddress(int index) {
    setState(() {
      addresses.removeAt(index);
    });
  }

  void _setPrimaryAddress(String address) {
    setState(() {
      primaryAddress = address;
    });
  }

  // Bottom navigation bar item change handler
  void _onItemTapped(int index) {
    if (index == _selectedIndex) return;

    switch (index) {
      case 0:
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const HomePage()),
        );
        break;
      case 1:
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const CategoryPage()),
        );
        break;
      case 2:
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const WishlistPage()),
        );
        break;
      case 3:
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const CartPage()),
        );
        break;
      case 4:
        return; // Profile page is already selected
    }

    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Text('Profile'),
        actions: [
          IconButton(
            icon: const Icon(Icons.exit_to_app),
            onPressed: _signOut,
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Profile info
            Text(
              userFullName,
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            Text(
              userEmail,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            Text(
              userPhone,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 20),

            // Address List
            Text(
              'Addresses',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 10),
            if (addresses.isEmpty)
              const Text('No addresses added yet.'),
            for (int i = 0; i < addresses.length; i++) ...[
              ListTile(
                title: Text(addresses[i]),
                subtitle: primaryAddress == addresses[i]
                    ? const Text(
                  'Primary Address',
                  style: TextStyle(color: Colors.green),
                )
                    : null,
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.edit),
                      onPressed: () => _editAddress(i),
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete),
                      onPressed: () => _deleteAddress(i),
                    ),
                  ],
                ),
                onTap: () => _setPrimaryAddress(addresses[i]),
              ),
            ],
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _addAddress,
              child: const Text('Add New Address'),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.category), label: 'Category'),
          BottomNavigationBarItem(icon: Icon(Icons.favorite), label: 'Wishlist'),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: 'Cart'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}