// ignore_for_file: use_key_in_widget_constructors

import 'package:flutter/material.dart';

class AppDrawer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        children: [
          DrawerHeader(
            decoration: BoxDecoration(color: Colors.green),
            child: Text("NGO Navigation", style: TextStyle(color: Colors.white, fontSize: 24)),
          ),
          ListTile(
            leading: Icon(Icons.home),
            title: Text("Home"),
            onTap: () => Navigator.pushNamed(context, '/home'),
          ),
          ListTile(
            leading: Icon(Icons.volunteer_activism),
            title: Text("Volunteer Form"),
            onTap: () => Navigator.pushNamed(context, '/volunteer'),
          ),
        ],
      ),
    );
  }
}
