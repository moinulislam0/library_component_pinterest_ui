import 'package:flutter/material.dart';
import 'package:library_component_audio1/audio_component/section_header/models/section_header_config.dart';
import 'package:library_component_audio1/audio_component/section_header/models/section_header_theme.dart';


class SectionHeaderWidget extends StatelessWidget {
  final SectionHeaderConfig config;
  final SectionHeaderTheme theme;

  const SectionHeaderWidget({
    super.key,
    required this.config,
    this.theme = const SectionHeaderTheme(),
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      config.title,
      style: theme.titleStyle!,
     
    );
  }
}