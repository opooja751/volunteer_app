// ignore_for_file: library_private_types_in_public_api, use_key_in_widget_constructors

import 'package:flutter/material.dart';
import 'package:flutter_application_1/widgets/drawer_widget.dart';

class VolunteerFormScreen extends StatefulWidget {
  @override
  _VolunteerFormScreenState createState() => _VolunteerFormScreenState();
}

class _VolunteerFormScreenState extends State<VolunteerFormScreen> {
  final _formKey = GlobalKey<FormState>();
  String name = '', phone = '', city = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: AppDrawer(),
      appBar: AppBar(title: Text("Volunteer Form")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                decoration: InputDecoration(labelText: "Name"),
                onSaved: (val) => name = val ?? '',
              ),
              TextFormField(
                decoration: InputDecoration(labelText: "Phone"),
                keyboardType: TextInputType.phone,
                onSaved: (val) => phone = val ?? '',
              ),
              TextFormField(
                decoration: InputDecoration(labelText: "City"),
                onSaved: (val) => city = val ?? '',
              ),
              SizedBox(height: 20),
              ElevatedButton(
                child: Text("Submit"),
                onPressed: () {
                  _formKey.currentState?.save();
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("Thank you, $name!")),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
