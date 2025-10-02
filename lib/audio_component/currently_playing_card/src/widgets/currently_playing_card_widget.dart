// file: currently_playing_card_widget.dart

import 'package:flutter/material.dart';
import 'package:library_component_audio1/audio_component/currently_playing_card/src/models/currently_playing_card_config.dart';
import 'package:library_component_audio1/audio_component/currently_playing_card/src/models/currently_playing_card_theme.dart';

class CurrentlyPlayingCardWidget extends StatelessWidget {
  final CurrentlyPlayingCardConfig config;
  final CurrentlyPlayingCardTheme theme;

  const CurrentlyPlayingCardWidget({
    super.key,
    required this.config,
    this.theme = const CurrentlyPlayingCardTheme(),
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(theme.cardBorderRadius),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(theme.cardBorderRadius),
        child: Stack(
          children: [
            Container(
              color: theme.cardBackgroundColor,
              padding: const EdgeInsets.fromLTRB(20, 18, 20, 25),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: config.onPlayPauseTap,
                    child: Container(
                      width: theme.imageSize,
                      height: theme.imageSize,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(theme.imageBorderRadius),
                        image: DecorationImage(
                          image: AssetImage(config.imageAssetPath),
                          fit: BoxFit.cover,
                        ),
                      ),
                      child: Icon(
                        // এখানে পরিবর্তন করা হয়েছে
                        config.isPlaying ? config.pauseIcon : config.playIcon,
                        color: theme.playPauseIconColor,
                        size: theme.playPauseIconSize,
                      ),
                    ),
                  ),
                  const SizedBox(width: 22),
                  Expanded(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(config.title, style: theme.titleStyle),
                              const SizedBox(height: 8),
                              Text(config.author, style: theme.authorStyle),
                            ],
                          ),
                        ),
                        const SizedBox(width: 16),
                        Material(
                          color: Colors.transparent,
                          child: InkWell(
                            customBorder: const CircleBorder(),
                            onTap: config.onMoreTap,
                            child: Padding(
                              padding: const EdgeInsets.all(4.0),
                              child: Icon(Icons.more_horiz, color: theme.moreIconColor),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: LinearProgressIndicator(
                value: config.progress,
                backgroundColor: theme.progressIndicatorBackgroundColor,
                valueColor: AlwaysStoppedAnimation<Color>(theme.progressIndicatorValueColor),
                minHeight: theme.progressIndicatorHeight,
              ),
            ),
          ],
        ),
      ),
    );
  }
}