import 'package:flutter/material.dart';

import '../models/slider_card_config.dart';
import '../models/slider_card_theme.dart';

class SliderCardWidget extends StatelessWidget {
  final SliderCardConfig config;
  final SliderCardTheme theme;

  const SliderCardWidget({
    Key? key,
    required this.config,
    this.theme = const SliderCardTheme(),
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: theme.height,
      padding: theme.padding,
      decoration: BoxDecoration(
        color: theme.backgroundColor,
        borderRadius: theme.borderRadius,
      ),
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: Padding(
              padding: const EdgeInsets.only(top: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(config.title, style: theme.titleStyle),
                  const SizedBox(height: 8),
                  Text(config.subtitle, style: theme.subtitleStyle),
                ],
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: Align(
              alignment: Alignment.bottomRight,
              child: Image.asset(
                config.imagePath,
                fit: BoxFit.cover,
                height: 160,
                errorBuilder: (context, error, stackTrace) =>
                    const Icon(Icons.local_hospital, size: 100),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
