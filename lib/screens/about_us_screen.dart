import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart'; // Import the package

class AboutUsScreen extends StatelessWidget {
  AboutUsScreen({super.key});

  // Define the URL to open
  final _url = Uri.parse('https://flutter.dev');

  // Function to launch in external browser
  Future<void> _launchURLBrowser() async {
    if (!await launchUrl(_url, mode: LaunchMode.externalApplication)) {
      throw Exception('Could not launch $_url');
    }
  }

  // Function to launch in-app webview
  Future<void> _launchURLApp() async {
    if (!await launchUrl(_url, mode: LaunchMode.inAppWebView)) {
      throw Exception('Could not launch $_url');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('About Us'),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                'This screen demonstrates opening URLs.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 18),
              ),
              const SizedBox(height: 30),
              ElevatedButton(
                onPressed: _launchURLBrowser, // From your notes
                child: const Text('Open in Browser'),
              ),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: _launchURLApp, // From your notes
                child: const Text('Open in App'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}