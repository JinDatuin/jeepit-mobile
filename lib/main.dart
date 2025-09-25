import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class InsecureWebViewPage extends StatefulWidget {
  const InsecureWebViewPage({super.key});

  @override
  State<InsecureWebViewPage> createState() => _InsecureWebViewPageState();
}

class _InsecureWebViewPageState extends State<InsecureWebViewPage> {
  final TextEditingController _urlController = TextEditingController();
  static const platform = MethodChannel('custom_webview');

  Future<void> _launchWebView(String url) async {
    try {
      if (!url.startsWith("http://") && !url.startsWith("https://")) {
        url = "https://$url"; // Default to HTTPS if scheme not provided
      }
      await platform.invokeMethod('launchWebView', {'url': url});
    } on PlatformException catch (e) {
      print("Failed to launch WebView: ${e.message}");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Custom WebView Launcher"),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextField(
                controller: _urlController,
                decoration: const InputDecoration(
                  labelText: 'Enter URL',
                  border: OutlineInputBorder(),
                  hintText: 'e.g., 192.168.100.6 or https://example.com',
                ),
                keyboardType: TextInputType.url,
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () {
                  final url = _urlController.text.trim();
                  if (url.isNotEmpty) {
                    _launchWebView(url);
                  }
                },
                child: const Text("Go"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

void main() {
  runApp(const MaterialApp(
    title: 'Flutter SSL WebView',
    debugShowCheckedModeBanner: false,
    home: InsecureWebViewPage(),
  ));
}
