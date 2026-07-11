import 'package:url_launcher/url_launcher.dart';

void launchPreviewUrl(String? url) async {
  if(url == null) return;
  if (!await launchUrl(Uri.parse(url))) {
    throw Exception('Could not launch $url');
  }
}
