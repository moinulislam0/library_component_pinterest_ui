// file: currently_playing_card_config.dart

import 'package:flutter/material.dart'; // IconData এর জন্য import করুন

class CurrentlyPlayingCardConfig {
  final String title;
  final String author;
  final String imageAssetPath;
  final double progress; // 0.0 to 1.0
  final bool isPlaying;
  final IconData playIcon; // এই লাইনটি যোগ করা হয়েছে
  final IconData pauseIcon; // এই লাইনটি যোগ করা হয়েছে
  final VoidCallback? onPlayPauseTap;
  final VoidCallback? onMoreTap;

  const CurrentlyPlayingCardConfig({
    required this.title,
    required this.author,
    required this.imageAssetPath,
    required this.progress,
    required this.playIcon, // এই লাইনটি যোগ করা হয়েছে
    required this.pauseIcon, // এই লাইনটি যোগ করা হয়েছে
    this.isPlaying = false,
    this.onPlayPauseTap,
    this.onMoreTap,
  });
}
