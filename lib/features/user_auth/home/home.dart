//home.dart

import 'package:flutter/material.dart';
import 'package:doseup/features/user_auth/category/category.dart';
import 'package:doseup/features/user_auth/cart/cart.dart';
import 'package:doseup/features/user_auth/wishlist/wishlist.dart';
import 'package:doseup/features/user_auth/profile/profile.dart';
import 'package:doseup/features/user_auth/medicine_detail/medicine_detail.dart';
import 'package:doseup/features/user_auth/notification/notification.dart';

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;
  int _currentBannerIndex = 0;
  final PageController _pageController = PageController();
  final List<String> _bannerImages = [
    'banner1.png',
    'banner2.png',
    'banner3.png'
  ];

  final List<Map<String, dynamic>> _deals = [
    {
      'name': 'Dolo 650',
      'price': '₹99.00',
      'originalPrice': '₹120.00',
      'image': 'assets/medicine1.png',
      'description': 'For fever and body pain',
      'dosage': 'Take 1 tablet after meals',
      'timing': 'Every 6 hours as needed',
      'category': 'Analgesic'
    },
    {
      'name': 'Forecox',
      'price': '₹89.00',
      'originalPrice': '₹110.00',
      'image': 'assets/medicine2.png',
      'description': 'Anti-inflammatory medication',
      'dosage': 'Take 2 tablets daily',
      'timing': 'After breakfast and dinner',
      'category': 'Anti-inflammatory'
    },
    {
      'name': 'Skudol',
      'price': '₹150.00',
      'originalPrice': '₹180.00',
      'image': 'assets/medicine3.png',
      'description': 'Pain reliever for body aches and musculoskeletal pain',
      'dosage': 'Take 1 tablet every 12 hrs.',
      'timing': 'Morning and night.',
      'category': 'Analgesic'
    },
    {
      'name': 'Altraday',
      'price': '₹120.00',
      'originalPrice': '₹140.00',
      'image': 'assets/medicine4.png',
      'description': 'Anti-inflammatory and pain relief for joint pain',
      'dosage': 'Take 1 tablet daily',
      'timing': 'After breakfast or as directed by the doctor',
      'category': 'Analgesic'
    },
  ];

  final List<Map<String, dynamic>> _categories = [
    {
      'icon': Icons.water_drop_outlined,
      'name': 'Anti Diarheals',
      'route': '/category/Anti Diarheals'
    },
    {
      'icon': Icons.healing_outlined,
      'name': 'Analgesic',
      'route': '/category/analgesic'
    },
    {
      'icon': Icons.roundabout_right,
      'name': 'Gastro',
      'route': '/category/gastro'
    },
    {
      'icon': Icons.favorite_border,
      'name': 'Blood Pressure',
      'route': '/category/Blood Pressure'
    },
    {
      'icon': Icons.medication_outlined,
      'name': 'Vitamin & Supplements',
      'route': '/category/Vitamin & Supplements'
    },
    {
      'icon': Icons.science_outlined,
      'name': 'Anti Biotics',
      'route': '/category/Anti Biotics'
    },
  ];

  TextEditingController _searchController = TextEditingController();
  List<Map<String, dynamic>> _filteredDeals = [];

  @override
  void initState() {
    super.initState();
    _filteredDeals = _deals;

    Future.delayed(Duration(seconds: 3), () {
      if (mounted) {
        autoScrollBanner();
      }
    });
  }

  void autoScrollBanner() {
    Future.delayed(Duration(seconds: 3), () {
      if (mounted) {
        if (_currentBannerIndex == _bannerImages.length - 1) {
          _currentBannerIndex = 0;
          _pageController.animateToPage(
            0,
            duration: Duration(milliseconds: 500),
            curve: Curves.easeInOut,
          );
        } else {
          _currentBannerIndex++;
          _pageController.nextPage(
            duration: Duration(milliseconds: 500),
            curve: Curves.easeInOut,
          );
        }
        autoScrollBanner();
      }
    });
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });

    switch (index) {
      case 0:
        break;
      case 1:
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => CategoryPage()),
        );
        break;
      case 2:
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => WishlistPage()),
        );
        break;
      case 3:
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => CartPage()),
        );
        break;
      case 4:
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => ProfilePage()),
        );
        break;
    }
  }

  void _navigateToCategory(String categoryName) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => CategoryPage(initialCategory: categoryName),
      ),
    );
  }

  void _navigateToMedicineDetail(Map<String, dynamic> medicine) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => MedicineDetailPage(medicine: medicine),
      ),
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  void _filterDeals(String query) {
    setState(() {
      _filteredDeals = _deals.where((medicine) {
        return medicine['name']
            .toLowerCase()
            .contains(query.toLowerCase());
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primaryBlue = const Color(0xFF005587);

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Row(
          children: [
            Text(
              "DoseUp",
              style: theme.textTheme.headlineMedium?.copyWith(
                fontFamily: 'Merienda',
              ),
            ),
            SizedBox(width: 8),
            Image.asset(
              'assets/wave.png',
              height: 64,
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.notifications),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => NotificationPage()),
              );
            },
          ),
        ],
      ),
      body: ListView(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search medicines...',
                prefixIcon: Icon(Icons.search, color: primaryBlue),
              ),
              onChanged: (query) {
                _filterDeals(query);
              },
            ),
          ),
          SizedBox(
            height: 200,
            child: PageView.builder(
              controller: _pageController,
              onPageChanged: (index) {
                setState(() {
                  _currentBannerIndex = index;
                });
              },
              itemCount: _bannerImages.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.asset(
                      'assets/${_bannerImages[index]}',
                      fit: BoxFit.cover,
                    ),
                  ),
                );
              },
            ),
          ),
          Container(
            padding: EdgeInsets.only(top: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: _bannerImages.asMap().entries.map((entry) {
                return Container(
                  width: 8,
                  height: 8,
                  margin: EdgeInsets.symmetric(horizontal: 4),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: _currentBannerIndex == entry.key
                        ? primaryBlue
                        : theme.colorScheme.secondary.withOpacity(0.3),
                  ),
                );
              }).toList(),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Categories',
                  style: theme.textTheme.titleLarge,
                ),
                SizedBox(height: 16),
                SizedBox(
                  height: 120,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: _categories.map((category) {
                      return _buildCategoryItem(
                        category['icon'],
                        category['name'],
                        primaryBlue,
                            () => _navigateToCategory(category['name']),
                      );
                    }).toList(),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Deal of the Day',
                  style: theme.textTheme.titleLarge,
                ),
                SizedBox(height: 16),
                GridView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 0.75,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                  ),
                  itemCount: _filteredDeals.length,
                  itemBuilder: (context, index) {
                    return _buildProductCard(index);
                  },
                ),
              ],
            ),
          ),
          SizedBox(height: 80),
        ],
      ),
      bottomNavigationBar: Theme(
        data: Theme.of(context).copyWith(
          bottomNavigationBarTheme: theme.bottomNavigationBarTheme,
        ),
        child: BottomNavigationBar(
          currentIndex: _selectedIndex,
          onTap: _onItemTapped,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.category),
              label: 'Category',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.favorite),
              label: 'Wishlist',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.shopping_cart),
              label: 'Cart',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryItem(IconData icon, String label, Color color, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 100,
        margin: EdgeInsets.only(right: 16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon,
                color: color,
                size: 30,
              ),
            ),
            SizedBox(height: 8),
            Text(
              label,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                height: 1.2,
                fontSize: 12,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProductCard(int index) {
    final medicine = _filteredDeals[index];
    final theme = Theme.of(context);
    final primaryBlue = const Color(0xFF005587);

    return GestureDetector(
      onTap: () => _navigateToMedicineDetail(medicine),
      child: Card(
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
        child: LayoutBuilder(
          builder: (context, constraints) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.vertical(top: Radius.circular(8)),
                  child: Image.asset(
                    medicine['image']!,
                    height: constraints.maxHeight * 0.6,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        medicine['name']!,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.titleSmall?.copyWith(
                          color: primaryBlue,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        medicine['price']!,
                        style: theme.textTheme.titleMedium?.copyWith(
                          color: primaryBlue,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        medicine['originalPrice']!,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.secondary,
                          decoration: TextDecoration.lineThrough,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}