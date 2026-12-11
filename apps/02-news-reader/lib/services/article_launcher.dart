import 'package:url_launcher/url_launcher.dart';

typedef UrlLauncherFn = Future<bool> Function(Uri uri);

class ArticleLauncher {
  const ArticleLauncher({UrlLauncherFn? launcher}) : _launcher = launcher;

  final UrlLauncherFn? _launcher;

  Future<bool> openArticleUrl(String rawUrl) async {
    final uri = Uri.tryParse(rawUrl.trim());
    if (uri == null || !uri.hasScheme || (uri.scheme != 'http' && uri.scheme != 'https')) {
      return false;
    }

    final custom = _launcher;
    if (custom != null) {
      return custom(uri);
    }

    return launchUrl(uri, mode: LaunchMode.externalApplication);
  }
}
