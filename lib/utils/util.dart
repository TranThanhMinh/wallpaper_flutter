import 'package:share_plus/share_plus.dart';

class Util {
  static void shareLink(String url) {
    Share.share("Share link: $url");
  }
}
