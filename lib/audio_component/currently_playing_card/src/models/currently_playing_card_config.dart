import 'package:flutter/foundation.dart';

class CurrentlyPlayingCardConfig {
  final String title;
  final String author;
  final String imageAssetPath;
  final double progress; // 0.0 to 1.0
  final bool isPlaying;
  final VoidCallback? onPlayPauseTap;
  final VoidCallback? onMoreTap;

  const CurrentlyPlayingCardConfig({
    required this.title,
    required this.author,
    required this.imageAssetPath,
    required this.progress,
    this.isPlaying = false,
    this.onPlayPauseTap,
    this.onMoreTap,
  });
}