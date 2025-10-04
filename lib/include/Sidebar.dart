import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SidebarMenu extends StatefulWidget {
  final bool isOpen;
  final VoidCallback ontoggle;
  final String currentLaguage;
  final int selectedIndex;
  final Function(int) onMenuSelected;

  const SidebarMenu({
    super.key,
    required this.isOpen,
    required this.ontoggle,
    required this.currentLaguage,
    required this.selectedIndex,
    required this.onMenuSelected,
  });

  @override
  State<SidebarMenu> createState() => _SidebarMenuState();
}

class _SidebarMenuState extends State<SidebarMenu> {
  bool isInventoryExpanded = true;
  bool isCollapsed = false; // New variable to track sidebar state

  Map<String, String> getTranslate(String key) {
    final translations = {
      'Dashboard': widget.currentLaguage == 'English'
          ? 'Dashboard'
          : 'ផ្ទាំងគ្រប់គ្រង',
      'Customer': widget.currentLaguage == 'English' ? 'Customer' : 'អតិថិជន',
      'Staff': widget.currentLaguage == 'English' ? 'Staff' : 'បុគ្គលិក',
      'Category': widget.currentLaguage == 'English' ? 'Category' : 'ប្រភេទ',
      'Brand': widget.currentLaguage == 'English' ? 'Brand' : 'ម៉ាក',
      'Inventory': widget.currentLaguage == 'English'
          ? 'Inventory'
          : 'សារពើភ័ណ្ឌ',
      'Items': widget.currentLaguage == 'English' ? 'Items' : 'ទំនិញ',
      'Promotion': widget.currentLaguage == 'English'
          ? 'Promotion'
          : 'ការផ្សព្វផ្សាយ',
      'Item in Cart': widget.currentLaguage == 'English'
          ? 'Item in Cart'
          : 'ទំនិញក្នុងរទេះ',
      'Transaction': widget.currentLaguage == 'English'
          ? 'Transaction'
          : 'ប្រតិបត្តិការ',
      'Delivery': widget.currentLaguage == 'English'
          ? 'Delivery'
          : 'ការដឹកជញ្ជូន',
      'Users': widget.currentLaguage == 'English' ? 'Users' : 'អ្នកប្រើប្រាស់',
      'Reports': widget.currentLaguage == 'English' ? 'Reports' : 'របាយការណ៍',
      'Settings': widget.currentLaguage == 'English' ? 'Settings' : 'ការកំណត់',
    };
    return {key: translations[key] ?? key};
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    bool isMobile = screenWidth < 768;
    bool isTablet = screenWidth >= 768 && screenWidth < 1024;

    return AnimatedContainer(
      duration: Duration(milliseconds: 300),
      width: isCollapsed ? 80 : (isMobile ? 250 : (isTablet ? 250 : 280)),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.only(
          topRight: Radius.circular(20),
          bottomRight: Radius.circular(20),
        ),
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF2D2A8D), Color(0xFF3D2FA1), Color(0xFF4D33B5)],
        ),
      ),
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.all(
              isCollapsed ? 10 : 20,
            ), // Reduced padding when collapsed
            child: isCollapsed
                ? Center(
                    child: Container(
                      width: 35,
                      height: 35,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: CircleAvatar(
                        radius: 18,
                        backgroundImage: AssetImage(
                          'assets/images/logoapp.jpg',
                        ),
                      ),
                    ),
                  )
                : Row(
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: CircleAvatar(
                          radius: 18,
                          backgroundImage: AssetImage(
                            'assets/images/logoapp.jpg',
                          ),
                        ),
                      ),
                      SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          'PhsarTech',
                          style: GoogleFonts.roboto(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
          ),

          SizedBox(height: 10),

          // Menu Items
          Expanded(
            child: Container(
              margin: EdgeInsets.symmetric(horizontal: isCollapsed ? 6 : 16),
              padding: EdgeInsets.symmetric(
                vertical: 12,
                horizontal: isCollapsed ? 2 : 8,
              ),
              decoration: BoxDecoration(
                color: Color(0xFF2A1464).withOpacity(0.4),
                borderRadius: BorderRadius.circular(16),
              ),
              child: ListView(
                padding: EdgeInsets.symmetric(
                  horizontal: isCollapsed ? 2 : 8,
                ), // Reduced padding when collapsed
                children: [
                  MenuItem(
                    icon: Icons.dashboard_customize,
                    title: getTranslate('Dashboard')['Dashboard']!,
                    isSelected: widget.selectedIndex == 0,
                    onTap: () => widget.onMenuSelected(0),
                    isCollapsed: isCollapsed,
                  ),
                  MenuItem(
                    icon: Icons.people,
                    title: getTranslate('Customer')['Customer']!,
                    isSelected: widget.selectedIndex == 1,
                    onTap: () => widget.onMenuSelected(1),
                    isCollapsed: isCollapsed,
                  ),
                  MenuItem(
                    icon: Icons.person,
                    title: getTranslate('Staff')['Staff']!,
                    isSelected: widget.selectedIndex == 2,
                    onTap: () => widget.onMenuSelected(2),
                    isCollapsed: isCollapsed,
                  ),
                  MenuItem(
                    icon: Icons.category,
                    title: getTranslate('Category')['Category']!,
                    isSelected: widget.selectedIndex == 3,
                    onTap: () => widget.onMenuSelected(3),
                    isCollapsed: isCollapsed,
                  ),
                  MenuItem(
                    icon: Icons.star,
                    title: getTranslate('Brand')['Brand']!,
                    isSelected: widget.selectedIndex == 4,
                    onTap: () => widget.onMenuSelected(4),
                    isCollapsed: isCollapsed,
                  ),
                  MenuItem(
                    icon: Icons.inventory_2,
                    title: getTranslate('Inventory')['Inventory']!,
                    isSelected: widget.selectedIndex == 5,
                    hasSubmenu: !isCollapsed,
                    isSubmenuExpanded: isInventoryExpanded,
                    onTap: () => setState(() {
                      widget.onMenuSelected(5);
                      if (!isCollapsed) {
                        isInventoryExpanded = !isInventoryExpanded;
                      }
                    }),
                    isCollapsed: isCollapsed,
                  ),
                  if (isInventoryExpanded && !isCollapsed) ...[
                    SidebarMenuItem(
                      icon: Icons.inventory,
                      title: getTranslate('Items')['Items']!,
                      isSelected:
                          widget.selectedIndex == 6, // Use widget.selectedIndex
                      onTap: () =>
                          widget.onMenuSelected(6), // Use widget.onMenuSelected
                      isCollapsed: isCollapsed,
                    ),
                    SidebarMenuItem(
                      icon: Icons.local_offer,
                      title: getTranslate('Promotion')['Promotion']!,
                      isSelected:
                          widget.selectedIndex == 7, // Use widget.selectedIndex
                      onTap: () =>
                          widget.onMenuSelected(7), // Use widget.onMenuSelected
                      isCollapsed: isCollapsed,
                    ),
                    SidebarMenuItem(
                      icon: Icons.shopping_cart,
                      title: getTranslate('Item in Cart')['Item in Cart']!,
                      isSelected:
                          widget.selectedIndex == 8, // Use widget.selectedIndex
                      onTap: () =>
                          widget.onMenuSelected(8), // Use widget.onMenuSelected
                      isCollapsed: isCollapsed,
                    ),
                  ],
                  MenuItem(
                    icon: Icons.shopping_cart_checkout,
                    title: getTranslate('Transaction')['Transaction']!,
                    isSelected:
                        widget.selectedIndex == 9, // Use widget.selectedIndex
                    onTap: () =>
                        widget.onMenuSelected(9), // Use widget.onMenuSelected
                    isCollapsed: isCollapsed,
                  ),
                  MenuItem(
                    icon: Icons.local_shipping,
                    title: getTranslate('Delivery')['Delivery']!,
                    isSelected:
                        widget.selectedIndex == 10, // Use widget.selectedIndex
                    onTap: () =>
                        widget.onMenuSelected(10), // Use widget.onMenuSelected
                    isCollapsed: isCollapsed,
                  ),
                  MenuItem(
                    icon: Icons.group,
                    title: getTranslate('Users')['Users']!,
                    isSelected:
                        widget.selectedIndex == 11, // Use widget.selectedIndex
                    onTap: () =>
                        widget.onMenuSelected(11), // Use widget.onMenuSelected
                    isCollapsed: isCollapsed,
                  ),
                  MenuItem(
                    icon: Icons.description,
                    title: getTranslate('Reports')['Reports']!,
                    isSelected:
                        widget.selectedIndex == 12, // Use widget.selectedIndex
                    onTap: () =>
                        widget.onMenuSelected(12), // Use widget.onMenuSelected
                    isCollapsed: isCollapsed,
                  ),
                  SizedBox(height: 20),
                  MenuItem(
                    icon: Icons.settings,
                    title: getTranslate('Settings')['Settings']!,
                    isSelected:
                        widget.selectedIndex == 14, // Use widget.selectedIndex
                    onTap: () =>
                        widget.onMenuSelected(14), // Use widget.onMenuSelected
                    isCollapsed: isCollapsed,
                  ),

                  SizedBox(height: 10),
                  Container(
                    margin: EdgeInsets.symmetric(vertical: 5),
                    child: Material(
                      color: Colors.transparent,
                      child: InkWell(
                        onTap: () => setState(() => isCollapsed = !isCollapsed),
                        borderRadius: BorderRadius.circular(10),
                        child: Container(
                          padding: EdgeInsets.all(isCollapsed ? 8 : 12),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: isCollapsed
                              ? Icon(
                                  Icons.keyboard_arrow_right,
                                  color: Colors.white70,
                                  size: 18,
                                )
                              : Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      'Collapse Menu',
                                      style: TextStyle(
                                        color: Colors.white70,
                                        fontSize: 14,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                    Icon(
                                      Icons.keyboard_arrow_left,
                                      color: Colors.white70,
                                      size: 18,
                                    ),
                                  ],
                                ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class MenuItem extends StatefulWidget {
  final IconData icon;
  final String title;
  final bool isSelected;
  final VoidCallback onTap;
  final bool hasSubmenu;
  final bool isSubmenuExpanded;
  final bool isCollapsed;

  const MenuItem({
    super.key,
    required this.icon,
    required this.title,
    required this.isSelected,
    required this.onTap,
    this.hasSubmenu = false,
    this.isSubmenuExpanded = false,
    this.isCollapsed = false,
  });

  @override
  State<MenuItem> createState() => _MenuItemState();
}

class _MenuItemState extends State<MenuItem> {
  bool isHovered = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 3),
      decoration: BoxDecoration(
        color: widget.isSelected
            ? Color(0xFF4C00D0)
            : isHovered
            ? Color(0xFF4C00D0).withOpacity(0.3)
            : Colors.transparent,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: widget.onTap,
          borderRadius: BorderRadius.circular(10),
          hoverColor: Color(0xFF4C00D0).withOpacity(0.2),
          splashColor: Color(0xFF4C00D0).withOpacity(0.4),
          child: MouseRegion(
            onEnter: (_) => setState(() => isHovered = true),
            onExit: (_) => setState(() => isHovered = false),
            child: AnimatedContainer(
              duration: Duration(milliseconds: 150),
              padding: EdgeInsets.symmetric(
                horizontal: widget.isCollapsed ? 8 : 14,
                vertical: 12,
              ),
              child: widget.isCollapsed
                  ? Center(
                      child: Icon(widget.icon, color: Colors.white, size: 22),
                    )
                  : Row(
                      children: [
                        Icon(widget.icon, color: Colors.white, size: 22),
                        SizedBox(width: 14),
                        Expanded(
                          child: Text(
                            widget.title,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 15,
                              fontWeight: widget.isSelected
                                  ? FontWeight.w600
                                  : FontWeight.w500,
                            ),
                          ),
                        ),
                        if (widget.hasSubmenu)
                          Icon(
                            widget.isSubmenuExpanded
                                ? Icons.expand_less
                                : Icons.expand_more,
                            color: Colors.white70,
                            size: 20,
                          ),
                      ],
                    ),
            ),
          ),
        ),
      ),
    );
  }
}

class SidebarMenuItem extends StatefulWidget {
  final IconData icon;
  final String title;
  final bool isSelected;
  final VoidCallback onTap;
  final bool isCollapsed;

  const SidebarMenuItem({
    super.key,
    required this.icon,
    required this.title,
    required this.isSelected,
    required this.onTap,
    this.isCollapsed = false,
  });

  @override
  State<SidebarMenuItem> createState() => _SidebarMenuItemState();
}

class _SidebarMenuItemState extends State<SidebarMenuItem> {
  bool isHovered = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(
        left: widget.isCollapsed ? 0 : 20,
        top: 2,
        bottom: 2,
      ),
      decoration: BoxDecoration(
        color: widget.isSelected
            ? Color(0xFF4C00D0)
            : isHovered
            ? Color(0xFF4C00D0).withOpacity(0.3)
            : Colors.transparent,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: widget.onTap,
          borderRadius: BorderRadius.circular(8),
          hoverColor: Color(0xFF4C00D0).withOpacity(0.2),
          splashColor: Color(0xFF4C00D0).withOpacity(0.4),
          child: MouseRegion(
            onEnter: (_) => setState(() => isHovered = true),
            onExit: (_) => setState(() => isHovered = false),
            child: AnimatedContainer(
              duration: Duration(milliseconds: 150),
              padding: EdgeInsets.symmetric(
                horizontal: widget.isCollapsed ? 8 : 14,
                vertical: 10,
              ),
              child: widget.isCollapsed
                  ? Center(
                      child: Icon(widget.icon, color: Colors.white, size: 20),
                    )
                  : Row(
                      children: [
                        Icon(widget.icon, color: Colors.white, size: 20),
                        SizedBox(width: 14),
                        Expanded(
                          child: Text(
                            widget.title,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 14,
                              fontWeight: widget.isSelected
                                  ? FontWeight.w600
                                  : FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),
            ),
          ),
        ),
      ),
    );
  }
}
