import 'package:url_launcher/url_launcher.dart';

/// Opens a link outside the app. If the platform refuses the first mode, it
/// retries with the default one; if that fails too there is nothing to do.
Future<void> openLink(String url) async {
  final Uri uri = Uri.parse(url);
  try {
    final bool done = await launchUrl(
      uri,
      mode: LaunchMode.externalApplication,
    );
    if (!done) {
      await launchUrl(uri);
    }
  } catch (_) {
    // nothing to do here; the link just does not open
  }
}
