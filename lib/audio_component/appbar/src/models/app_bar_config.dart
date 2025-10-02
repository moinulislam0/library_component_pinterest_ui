import 'package:flutter/foundation.dart';

// এই ক্লাসে অ্যাপ বারের জন্য প্রয়োজনীয় ডেটা থাকবে।
class AppBarConfig {
  final String logoAssetPath;
  final VoidCallback onNotificationPressed;

  const AppBarConfig({
    required this.logoAssetPath,
    required this.onNotificationPressed,
  });
}