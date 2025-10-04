import 'dart:async';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:webdashbord/include/Sidebar.dart';
import 'package:webdashbord/pages/Customer.dart';
import 'package:webdashbord/pages/Dashbord.dart';
import 'package:webdashbord/providers/language_provider.dart';

class Homescreens extends StatefulWidget {
  final String currentLaguage; // Keep the typo to match your existing code
  final VoidCallback ontoggle;

  const Homescreens({
    super.key,
    required this.currentLaguage,
    required this.ontoggle,
  });

  @override
  State<Homescreens> createState() => _HomescreensState();
}

class _HomescreensState extends State<Homescreens> {
  bool isSidebarOpen = true;
  String currenttime = '';
  Timer? timer;
  int selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    updateTime();
    timer = Timer.periodic(
      const Duration(seconds: 1),
      (Timer t) => updateTime(),
    );
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  void updateTime() {
    final now = DateTime.now();
    final formattedTime =
        '${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}:${now.second.toString().padLeft(2, '0')}';
    setState(() {
      currenttime = formattedTime;
    });
  }

  void toggleSidebar() {
    setState(() {
      isSidebarOpen = !isSidebarOpen;
    });
  }

  void onMenuSelected(int index) {
    setState(() {
      selectedIndex = index;
    });
  }

  Widget _getSelectedPage() {
    switch (selectedIndex) {
      case 0:
        return Dashbord();
      case 1:
        return Customer();
      default:
        return Dashbord();
    }
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    bool isMobile = screenWidth < 768;

    return Consumer<LanguageProvider>(
      builder: (context, languageProvider, child) {
        return Scaffold(
          backgroundColor: Colors.white,
          body: Row(
            children: [
              // Sidebar on the left
              SidebarMenu(
                isOpen: isSidebarOpen,
                ontoggle: toggleSidebar,
                currentLaguage:
                    languageProvider.currentLanguage, 
                selectedIndex: selectedIndex,
                onMenuSelected: onMenuSelected,
              ),

              // Main content area
              Expanded(
                child: Column(
                  children: [
                    // Top AppBar
                    Container(
                      height: 60,
                      padding: EdgeInsets.symmetric(
                        horizontal: isMobile ? 10 : 20,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.2),
                            blurRadius: 5,
                            offset: Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          // Left side - Menu button
                          TextButton(
                            onPressed: toggleSidebar,
                            child: Text(
                              'Welcome to PhsarTect System',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: Colors.black87,
                              ),
                            ),
                          ),

                          // Right side - Time and User info
                          PopupMenuButton<int>(
                            offset: Offset(0, 50),
                            child: Padding(
                              padding: EdgeInsets.symmetric(horizontal: 16),
                              child: Row(
                                children: [
                                  Text(
                                    currenttime,
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w500,
                                      color: Colors.black87,
                                    ),
                                  ),
                                  SizedBox(width: 16),
                                  CircleAvatar(
                                    radius: 18,
                                    backgroundColor: Color(0xFF2A1464),
                                    child: Icon(
                                      Icons.person,
                                      color: Colors.white,
                                    ),
                                  ),
                                  SizedBox(width: 8),
                                  Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Admin',
                                        style: TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w600,
                                          color: Colors.black87,
                                        ),
                                      ),
                                      Text(
                                        languageProvider
                                            .currentLanguage, // Use provider language
                                        style: TextStyle(
                                          fontSize: 11,
                                          color: Colors.black54,
                                        ),
                                      ),
                                    ],
                                  ),
                                  SizedBox(width: 4),
                                  Icon(
                                    Icons.keyboard_arrow_down,
                                    color: Colors.black54,
                                  ),
                                ],
                              ),
                            ),
                            itemBuilder: (context) => [
                              PopupMenuItem(
                                value: 0,
                                child: Row(
                                  children: [
                                    Icon(
                                      Icons.person,
                                      color: Color(0xFF2A1464),
                                    ),
                                    SizedBox(width: 12),
                                    Text(
                                      languageProvider.currentLanguage ==
                                              'English'
                                          ? 'Profile'
                                          : 'រូបភាព',
                                    ),
                                  ],
                                ),
                              ),
                              PopupMenuItem(
                                value: 1,
                                child: Row(
                                  children: [
                                    Icon(
                                      Icons.language,
                                      color: Color(0xFF2A1464),
                                    ),
                                    SizedBox(width: 12),
                                    Text(
                                      languageProvider.currentLanguage ==
                                              'English'
                                          ? 'Switch to ខ្មែរ'
                                          : 'Switch to English',
                                    ),
                                  ],
                                ),
                              ),
                              PopupMenuItem(
                                value: 2,
                                child: Row(
                                  children: [
                                    Icon(
                                      Icons.logout,
                                      color: Color(0xFF2A1464),
                                    ),
                                    SizedBox(width: 12),
                                    Text(
                                      languageProvider.currentLanguage ==
                                              'English'
                                          ? 'Logout'
                                          : 'ចាកចេញ',
                                    ),
                                  ],
                                ),
                              ),
                            ],
                            onSelected: (value) {
                              if (value == 1) {
                                languageProvider
                                    .switchLanguage(); // Use provider to switch language
                              }
                            },
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: Container(
                        color: Colors.white,
                        padding: EdgeInsets.all(20),
                        child: _getSelectedPage(),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
