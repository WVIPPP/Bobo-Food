import 'package:exam_git_project/widget/build_selection.dart';
import 'package:exam_git_project/widget/menu_item.dart';
import 'package:flutter/material.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _darkMode = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _darkMode ? Colors.grey[900] : Colors.grey[50],
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
         
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 20),
              decoration: BoxDecoration(
                color: _darkMode ? Colors.grey[800] : Colors.white,
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(20),
                  bottomRight: Radius.circular(20),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 10,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                 
                  Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.blue[100],
                      image: const DecorationImage(
                        image: AssetImage('assets/images/Avatars.png'),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                   SizedBox(height: 16),
                  
                  Text(
                    'Daniel Jones',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: _darkMode ? Colors.white : Colors.black,
                    ),
                  ),
                   SizedBox(height: 4),
                 
                  Text(
                    'daniel.jones@example.com',
                    style: TextStyle(
                      fontSize: 14,
                      color: _darkMode ? Colors.grey[400] : Colors.grey[600],
                    ),
                  ),
                   SizedBox(height: 12),
                 
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.amber,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                       
                        Image.asset(
                          'assets/icons/premium.png',
                          width: 16,
                          height: 16,
                          color: Colors.white,
                        ),
                         SizedBox(width: 6),
                         Text(
                          'Premium',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            
             SizedBox(height: 24),
            
            
            Padding(
              padding:  EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  
                  buildSectionTitle('General', _darkMode),
                  buildMenuItem(
                    icon: Icons.person_outline,
                    title: 'My Account',
                    isDark: _darkMode,
                  ),
                  buildMenuItem(
                    icon: Icons.shopping_bag_outlined,
                    title: 'My Orders',
                    isDark: _darkMode,
                  ),
                  buildMenuItem(
                    icon: Icons.payment_outlined,
                    title: 'Payment',
                    isDark: _darkMode,
                  ),
                  buildMenuItem(
                    icon: Icons.location_on_outlined,
                    title: 'Addresses',
                    isDark: _darkMode,
                  ),
                  buildMenuItem(
                    icon: Icons.subscriptions_outlined,
                    title: 'Subscription',
                    isDark: _darkMode,
                  ),
                  
                   SizedBox(height: 24),
                  
                 
                  buildSectionTitle('Settings', _darkMode),
                  buildMenuItem(
                    icon: Icons.settings_outlined,
                    title: 'Settings',
                    isDark: _darkMode,
                  ),
                  
                   SizedBox(height: 24),
                  
                 
                  buildSectionTitle('Theme', _darkMode),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      vertical: 12,
                      horizontal: 16,
                    ),
                    decoration: BoxDecoration(
                      color: _darkMode ? Colors.grey[800] : Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 5,
                          offset:  Offset(0, 1),
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Icon(
                              _darkMode 
                                  ? Icons.nightlight_round 
                                  : Icons.wb_sunny_outlined,
                              color: _darkMode ? Colors.amber : Colors.blue,
                            ),
                             SizedBox(width: 12),
                            Text(
                              'Dark mode',
                              style: TextStyle(
                                fontSize: 16,
                                color: _darkMode ? Colors.white : Colors.black,
                              ),
                            ),
                          ],
                        ),
                        Switch(
                          value: _darkMode,
                          onChanged: (value) {
                            setState(() {
                              _darkMode = value;
                            });
                          },
                          activeColor: Colors.blue,
                          activeTrackColor: Colors.blue.withOpacity(0.5),
                        ),
                      ],
                    ),
                  ),
                  
                   SizedBox(height: 40),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

 
}