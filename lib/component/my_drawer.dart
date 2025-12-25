import 'package:flutter/material.dart';
import 'package:onlie_food_order/component/my_drawer_tile.dart';
import 'package:onlie_food_order/pages/setting_page.dart';

class MyDrawer extends StatelessWidget {
  const MyDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          //logo
          Padding(
            padding: const EdgeInsets.only(top: 100.0),
            child: Icon(Icons.add, size: 100),
          ),

          Divider(height: 1),
          const SizedBox(height: 20),

          MyDrawerTile(
            text: "H O M E",
            icon: Icons.home,
            onTap: () => Navigator.pop(context),
          ),
          MyDrawerTile(
            text: "S E T T I N G S ",
            icon: Icons.settings,
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => SettingPage()),
              );
            },
          ),
          const Spacer(),
          MyDrawerTile(text: "L O G O U T", icon: Icons.logout, onTap: () {}),
          const SizedBox(height: 25),
        ],
      ),
    );
  }
}
