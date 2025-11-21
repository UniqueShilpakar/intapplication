import 'package:flutter/material.dart';

class SidebarMenu extends StatefulWidget {
  const SidebarMenu({super.key});

  @override
  State<SidebarMenu> createState() => _SidebarMenuState();
}

class _SidebarMenuState extends State<SidebarMenu> {
  bool orderExpanded = false;

  @override
  Widget build(BuildContext context) {
    double halfWidth = MediaQuery.of(context).size.width * 0.5;
    double fullHeight = MediaQuery.of(context).size.height;

    return SafeArea(
      child: Container(
        width: halfWidth,
        height: fullHeight,
        color: Colors.white,
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              // App Logo & Title
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 18,
                      backgroundColor: Colors.black87,
                      child: const Text(
                        "d",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                    const SizedBox(width: 10),
                    const Text(
                      "Antdesk",
                      style: TextStyle(
                          fontSize: 20,
                          color: Colors.black,
                          fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              // Dashboard (ACTIVE)
              _menuTile(
                icon: Icons.dashboard,
                title: "Dashboard",
                onTap: () {},
                isActive: true,
              ),

              // Expandable Order
              Theme(
                data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
                child: ExpansionTile(
                  leading: const Icon(Icons.shopping_bag_outlined),
                  title: const Text("Order"),
                  trailing: Icon(
                    orderExpanded
                        ? Icons.keyboard_arrow_up
                        : Icons.keyboard_arrow_down,
                  ),
                  initiallyExpanded: false,
                  onExpansionChanged: (value) {
                    setState(() => orderExpanded = value);
                  },
                  children: [
                    _submenu("To Be Submitted"),
                    _submenu("Orders Submitted"),
                    _submenu("Completed Order"),
                    _submenu("Abnormal Orders"),
                  ],
                ),
              ),

              // Marketplace
              _menuTile(
                icon: Icons.shopping_cart_outlined,
                title: "Marketplace",
                onTap: () {},
              ),

              // Store
              _menuTile(
                icon: Icons.storefront_outlined,
                title: "Store",
                onTap: () {},
              ),

              // Stock
              _menuTile(
                icon: Icons.inventory_2_outlined,
                title: "Stock",
                onTap: () {},
              ),

              // Personal
              _menuTile(
                icon: Icons.person_outline,
                title: "Personal",
                onTap: () {},
              ),

              const SizedBox(height: 40),

              // Footer
              const Padding(
                padding: EdgeInsets.only(left: 20),
                child: Text(
                  "AntDesk Digital\nWant to get more inspiration?\nVisit here",
                  style: TextStyle(fontSize: 12, color: Colors.grey),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // MENU TILE
  Widget _menuTile({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
    bool isActive = false,
  }) {
    return Container(
      decoration: isActive
          ? BoxDecoration(
              color: Colors.blue.shade50,
              borderRadius: BorderRadius.circular(8),
            )
          : null,
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      child: ListTile(
        leading: Icon(icon, color: Colors.black87),
        title: Text(
          title,
          style: TextStyle(
            fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
            color: Colors.black,
          ),
        ),
        onTap: onTap,
      ),
    );
  }

  // Sub-menu item
  Widget _submenu(String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 58, top: 6, bottom: 6),
      child: Text(
        title,
        style: const TextStyle(fontSize: 14, color: Colors.black87),
      ),
    );
  }
}
