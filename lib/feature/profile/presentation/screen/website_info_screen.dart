import 'package:flutter/material.dart';
import 'package:gas_flutter/core/extension/widget_extension.dart';
import 'package:gas_flutter/feature/common/presentation/widget/appbar_widget.dart';
import 'package:webview_flutter/webview_flutter.dart';

class WebsiteInfoScreen extends StatefulWidget {
  const WebsiteInfoScreen({super.key});

  @override
  State<WebsiteInfoScreen> createState() => _WebsiteInfoScreenState();
}

class _WebsiteInfoScreenState extends State<WebsiteInfoScreen> {
  late WebViewController controller;
  bool isLoading = true;

  @override
  void initState() {
    controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onProgress: (int progress) {
            // Update loading bar.
          },
          onPageStarted: (String url) {
            setState(() {
              isLoading = true;
            });
          },
          onPageFinished: (String url) {
            setState(() {
              isLoading = false;
            });
          },
          onHttpError: (HttpResponseError error) {},
          onWebResourceError: (WebResourceError error) {},
          onNavigationRequest: (NavigationRequest request) {
            if (request.url.startsWith('https://www.gokarneshwormun.gov.np')) {
              return NavigationDecision.prevent;
            }
            return NavigationDecision.navigate;
          },
        ),
      )
      ..loadRequest(Uri.parse('https://www.gokarneshwormun.gov.np'));
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppbarWidget(
        title: 'Website Info',
      ),
      body: isLoading
          ? CircularProgressIndicator().center()
          : WebViewWidget(
              controller: controller,
            ),
    );
  }
}
