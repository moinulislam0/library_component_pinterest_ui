import 'package:flutter/material.dart';
import '../models/greeting_config.dart';
import '../models/greeting_theme.dart';

class GreetingWidget extends StatelessWidget {
  final GreetingConfig config;
  final GreetingTheme theme;

  const GreetingWidget({
    super.key,
    required this.config,
    this.theme = const GreetingTheme(),
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          children: [
            Text('Hey,', style: theme.greetingStyle),
            Text(' ${config.userName}!', style: theme.userNameStyle),
          ],
        ),
        SizedBox(height: theme.spacing),
        Text('What will you listen to today?', style: theme.promptStyle),
      ],
    );
  }
}