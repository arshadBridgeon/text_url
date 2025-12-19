import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  runApp( MyApp());
}

class MyApp extends StatelessWidget {
   MyApp({super.key});

  final Uri url = Uri.parse('https://youtube.com');

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Center(
          child: MaterialButton(
            color: Colors.black,
            onPressed: () async {
              if (await canLaunchUrl(url)) {
                await launchUrl(url);
              }
            },
            child: const Text(
              'Open URL',
              style: TextStyle(color: Colors.white),
            ),
          ),
        ),
      ),
    );
  }
}
