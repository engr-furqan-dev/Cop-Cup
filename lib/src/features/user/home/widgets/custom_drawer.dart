import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';

class CustomDrawer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          DrawerHeader(
            decoration: BoxDecoration(color: Colors.white),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  height: 90,
                  decoration: BoxDecoration(
                    border: Border.all(color: colorScheme(context).primary),
                    shape: BoxShape.circle,
                  ),
                  child: CircleAvatar(
                    radius: 50,
                    backgroundImage: NetworkImage(
                      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSwRPWpO-12m19irKlg8znjldmcZs5PO97B6A&s',
                    ),
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  'James S',
                  style: textTheme(context).headlineMedium?.copyWith(
                      color: colorScheme(context).onSurface,
                      fontWeight: FontWeight.w600),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                DrawerItem(
                  icon: Icons.home,
                  text: 'Home',
                  onTap: () {},
                ),
                DrawerItem(
                  icon: Icons.search,
                  text: 'Search Event',
                  onTap: () {},
                ),
                DrawerItem(
                  icon: Icons.info,
                  text: 'General Information',
                  onTap: () {},
                ),
                DrawerItem(
                  icon: Icons.cookie,
                  text: 'Cookie Management',
                  onTap: () {},
                ),
                DrawerItem(
                  icon: Icons.shopping_cart,
                  text: 'Add My Orders',
                  onTap: () {},
                ),
                DrawerItem(
                  icon: Icons.person_add,
                  text: 'Invite Friends',
                  onTap: () {},
                ),
                DrawerItem(
                  icon: Icons.notifications,
                  text: 'Notifications',
                  onTap: () {},
                ),
                DrawerItem(
                  icon: Icons.favorite,
                  text: 'Favorites',
                  onTap: () {},
                ),
                DrawerItem(
                  icon: Icons.privacy_tip,
                  text: 'Privacy',
                  onTap: () {},
                ),
                DrawerItem(
                  icon: Icons.contact_phone,
                  text: 'Contact Us',
                  onTap: () {},
                ),
                DrawerItem(
                  icon: Icons.settings,
                  text: 'Settings',
                  onTap: () {},
                ),
                DrawerItem(
                  icon: Icons.logout,
                  text: 'Logout',
                  onTap: () {},
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class DrawerItem extends StatelessWidget {
  final IconData icon;
  final String text;
  final VoidCallback onTap;

  const DrawerItem({
    Key? key,
    required this.icon,
    required this.text,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: Colors.black),
      title: Text(
        text,
        style: TextStyle(
          fontSize: 16,
          color: Colors.black,
        ),
      ),
      onTap: onTap,
    );
  }
}
