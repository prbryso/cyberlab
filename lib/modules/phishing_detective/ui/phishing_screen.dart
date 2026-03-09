import 'package:flutter/material.dart';

class PhishingScreen extends StatelessWidget {
  const PhishingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Phishing Detective")),
      body: const Center(
        child: Text("Phishing Detective Module"),
      ),
    );
  }
}