// file: book_list_item_widget.dart

import 'package:flutter/material.dart';
import '../models/book_list_item_config.dart';
import '../models/book_list_item_theme.dart';

class BookListItemWidget extends StatelessWidget {
  final BookListItemConfig config;
  final BookListItemTheme theme;

  const BookListItemWidget({
    super.key,
    required this.config,
    this.theme = const BookListItemTheme(),
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 6, right: 20, top: 15, bottom: 20),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: theme.imageSize,
            height: theme.imageSize,
            child: ClipRRect(
              borderRadius: theme.imageBorderRadius,
              child: Image.asset(config.imageAssetPath, fit: BoxFit.cover),
            ),
          ),
          const SizedBox(width: 20),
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
          const SizedBox(width: 20),
          Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              GestureDetector(
                onTap: config.onMorePressed,
                // এখানে পরিবর্তন করা হয়েছে
                child: Icon(config.moreIcon, color: theme.iconColor),
              ),
              const SizedBox(height: 25),
              SizedBox(
                width: 24,
                height: 24,
                child: CircularProgressIndicator(
                  value: config.progress,
                  strokeWidth: 3.5,
                  backgroundColor: theme.progressTrackColor,
                  valueColor: AlwaysStoppedAnimation<Color>(theme.progressValueColor),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}