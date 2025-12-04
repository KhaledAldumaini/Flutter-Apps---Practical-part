import 'package:flutter/material.dart';

class Searchpage extends StatelessWidget {
  const Searchpage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        SizedBox(height: 10),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12.0),
          child: TextField(
            decoration: InputDecoration(
              hint: Icon(Icons.search),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
        ),
        ListTile(
          leading: Icon(Icons.search_rounded, size: 30),
          title: Text(
            'Search for your service',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          subtitle: Text(
            'press for more details',
            style: TextStyle(color: Colors.blue),
          ),
        ),
        SizedBox(height: 20),
        ListTile(
          leading: Icon(Icons.security, size: 30),
          title: Text(
            'Protect your information',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          subtitle: Text(
            'press for more details',
            style: TextStyle(color: Colors.blue),
          ),
        ),
        SizedBox(height: 20),
        ListTile(
          leading: Icon(Icons.print, size: 30),
          title: Text(
            'Print your documentation',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          subtitle: Text(
            'press for more details',
            style: TextStyle(color: Colors.blue),
          ),
        ),
        SizedBox(height: 20),
        ListTile(
          leading: Icon(Icons.help, size: 30),
          title: Text(
            'Ask for help',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          subtitle: Text(
            'press for more details',
            style: TextStyle(color: Colors.blue),
          ),
        ),
      ],
    );
  }
}
