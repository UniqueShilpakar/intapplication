import 'package:flutter/material.dart';
import 'package:intapplication/models/dashboard_data.dart';
import 'package:intapplication/widgets/stats_card.dart';
import '../widgets/product_item.dart';
import '../widgets/order_details_card.dart';
import '../widgets/sales_chart.dart';
import '../navbarsItems/Sidebar.dart';   

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({Key? key}) : super(key: key);



  // header
  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(16),
      color: Colors.white,
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    borderRadius: BorderRadius.circular(25),
                  ),
                  child: Row(
                    children: const [
                      Icon(Icons.search, color: Colors.grey),
                      SizedBox(width: 8),
                      Text('Search Bar', style: TextStyle(color: Colors.grey)),
                    ],
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Welcome Back Rahi',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 5),
                  Text(
                    'Dashboard - 11/20/2025',
                    style: TextStyle(color: Colors.grey, fontSize: 12),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  // statsbox
  Widget _buildStateCard() {
    final stats = [
      StatsData(
        title: 'Shift Today',
        value: '578',
        percentage: '-32%',
        backgroundColor: Colors.blue[50]!,
      ),
      StatsData(
        title: 'Processing',
        value: '61',
        percentage: '-32%',
        backgroundColor: Colors.orange[50]!,
      ),
      StatsData(
        title: 'Total items Shift',
        value: '721719',
        percentage: '-32%',
        backgroundColor: Colors.green[50]!,
      ),
    ];

    return Row(
      children: stats
          .map(
            (stat) => Expanded(
              child: Padding(
                padding: const EdgeInsets.only(right: 8),
                child: StatsCard(data: stat),
              ),
            ),
          )
          .toList(),
    );
  }

  // TOP SKU
  Widget _buildTopSKUs() {
    final products = [
      ProductData(
        name: 'Cotton T-shirt - White/ Medium',
        sku: 'SKU 88 7022',
        Quantity: '24',
        price: '\$69.5',
        originalPrice: '\$49.7',
        imageUrl:
            'https://images.unsplash.com/photo-1652501099310-35cc40f22868?w=600&auto=format&fit=crop&q=60',
        quantity: '24',
      ),
      ProductData(
        name: 'Delete Todes T922',
        sku: 'SKU 88 7022',
        Quantity: '24',
        price: '\$76.5',
        originalPrice: '\$80.0',
        imageUrl:
            'https://plus.unsplash.com/premium_photo-1673384389447-5a4364e7c93b?w=600&auto=format&fit=crop&q=60',
        quantity: '14',
      ),
      ProductData(
        name: 'Lasse Jensen',
        sku: 'SKU 88 7022',
        Quantity: '24',
        price: '\$66.5',
        originalPrice: '\$90.0',
        imageUrl:
            'https://images.unsplash.com/photo-1620812112510-ea35f4cc7875?w=600&auto=format&fit=crop&q=60',
        quantity: '20',
      ),
      ProductData(
        name: 'Jeans',
        sku: 'SKU 88 7022',
        Quantity: '24',
        price: '\$30.5',
        originalPrice: '\$45.0',
        imageUrl:
            'https://images.unsplash.com/photo-1589226849736-8d0e0c78e869?q=80&w=1025&auto=format&fit=crop',
        quantity: '10',
      ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Top SKUs',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Text(
                'Featured',
                style: TextStyle(fontSize: 12),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        ...products.map((product) => ProductItem(data: product)).toList(),
      ],
    );
  }

  // bottom navbars with menu
  Widget _buildBottomNav() {
    return Builder(
      builder: (context) {
        return Container(
          decoration: BoxDecoration(
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.2),
                spreadRadius: 1,
                blurRadius: 5,
              ),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                // menu bar to open sidebar
                GestureDetector(
                  onTap: () {
                    Scaffold.of(context).openDrawer();
                  },
                  child: _buildNavItem(Icons.menu, 'Menu', false),
                ),

                _buildNavItem(Icons.home, 'Home', true),
                _buildNavItem(Icons.notifications_outlined, 'Notification', false),
                _buildNavItem(Icons.person_outline, 'Profile', false),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildNavItem(IconData icon, String label, bool isActive) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: isActive ? Colors.blue : Colors.grey),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            fontSize: 10,
            color: isActive ? Colors.blue : Colors.grey,
          ),
        ),
      ],
    );
  }

  //calling functions
    @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],

      // sidebar
      drawer: const SidebarMenu(),

      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildStateCard(),
                    const SizedBox(height: 20),
                    const SalesChart(),
                    const SizedBox(height: 20),
                    const OrderDetailsCard(),
                    const SizedBox(height: 20),
                    _buildTopSKUs(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),

      // bottom navbar
      bottomNavigationBar: _buildBottomNav(),
    );
  }
}
