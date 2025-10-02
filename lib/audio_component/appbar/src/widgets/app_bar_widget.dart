import 'package:flutter/material.dart' hide AppBarTheme;
import 'package:library_component_audio1/audio_component/appbar/src/models/app_bar_config.dart';
import 'package:library_component_audio1/audio_component/appbar/src/models/app_bar_theme.dart';

class AppBarWidget extends StatelessWidget {
  final AppBarConfig config;
  final AppBarTheme theme;

  const AppBarWidget({
    super.key,
    required this.config,
    this.theme = const AppBarTheme(),
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          width: theme.logoSize,
          height: theme.logoSize,
          decoration: BoxDecoration(
            borderRadius: theme.logoBorderRadius,
            image: DecorationImage(
              image: AssetImage(config.logoAssetPath),
              fit: BoxFit.contain,
            ),
          ),
        ),
        IconButton(
          icon: Icon(
            Icons.notifications_none_outlined,
            size: theme.notificationIconSize,
            color: theme.notificationIconColor,
          ),
          onPressed: config.onNotificationPressed,
        ),
      ],
    );
  }
}
