import 'package:flutter/material.dart';

import '../models/section_header_config.dart';
import '../models/section_header_theme.dart';

class SectionHeaderWidget extends StatelessWidget {
  final SectionHeaderConfig config;
  final SectionHeaderTheme theme;

  const SectionHeaderWidget({
    Key? key,
    required this.config,
    this.theme = const SectionHeaderTheme(),
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: theme.padding,
      child: Text(config.title, style: theme.textStyle),
    );
  }
}
