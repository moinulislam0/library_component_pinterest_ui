import 'package:flutter/material.dart';
import 'package:library_component_audio1/audio_component/appbar/app_bar.dart';
import 'package:library_component_audio1/audio_component/book_list_item/book_list_item.dart'
    hide AppColors;
import 'package:library_component_audio1/audio_component/bottom_nav_bar/bottom_bar_widget.dart';
import 'package:library_component_audio1/audio_component/currently_playing_card/currently_playing_card.dart';
import 'package:library_component_audio1/audio_component/greeting/greeting.dart';
import 'package:library_component_audio1/audio_component/section_header/section_header.dart';
import 'package:library_component_audio1/core/colors/Colors.dart';
import 'package:library_component_audio1/core/images/images.dart';

class AudiobookHomeScreen extends StatefulWidget {
  const AudiobookHomeScreen({super.key});

  @override
  State<AudiobookHomeScreen> createState() => _AudiobookHomeScreenState();
}

class _AudiobookHomeScreenState extends State<AudiobookHomeScreen> {
  int _selectedIndex = 0;

  void onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  // বটম নেভিগেশন বারের আইটেমগুলো এখানে সংজ্ঞায়িত করা হলো
  final List<BottomNavBarItemConfig> _navBarItems = const [
    BottomNavBarItemConfig(
      icon: Icons.auto_stories_outlined,
      activeIcon: Icons.auto_stories,
    ),
    BottomNavBarItemConfig(icon: Icons.search),
    BottomNavBarItemConfig(
      icon: Icons.bookmark_border,
      activeIcon: Icons.bookmark,
    ),
    BottomNavBarItemConfig(
      icon: Icons.person_outline,
      activeIcon: Icons.person,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 80,
        backgroundColor: AppColors.background,
        title: Padding(
          padding: const EdgeInsets.only(left: 25, right: 15),
          child: AppBarWidget(
            config: AppBarConfig(
              logoAssetPath: AppImages.logo,
              onNotificationPressed: () {},
            ),
          ),
        ),
        automaticallyImplyLeading: false,
        scrolledUnderElevation: 0,
        elevation: 0,
      ),
      backgroundColor: AppColors.background,
      body: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 5),
                const Padding(
                  padding: EdgeInsets.only(left: 20),
                  child: GreetingWidget(
                    config: GreetingConfig(userName: 'Julia'),
                  ),
                ),
                const SizedBox(height: 24),
                CurrentlyPlayingCardWidget(
                  config: CurrentlyPlayingCardConfig(
                    title: 'A Teaspoon of Earth and Sea',
                    author: 'by Dina Nayeri',
                    imageAssetPath: AppImages.logo,
                    progress: 0.3,
                    isPlaying: true,
                    playIcon:
                        Icons.play_arrow_rounded, 
                    pauseIcon: Icons.pause_rounded, 
                    onPlayPauseTap: () {},
                    onMoreTap: () {},
                  ),
                ),
                const SizedBox(height: 25),
                const Padding(
                  padding: EdgeInsets.only(left: 20),
                  child: SectionHeaderWidget(
                    config: SectionHeaderConfig(title: "Listened recently"),
                  ),
                ),
                const SizedBox(height: 16),
                Padding(
                  padding: const EdgeInsets.only(left: 13),
                  child: BookListItemWidget(
                    config: BookListItemConfig(
                      title: 'Swimmer Among the Stars: Stories',
                      author: 'Kanishk Tharoor',
                      progress: 0.7,
                      imageAssetPath: AppImages.logo,
                      moreIcon: Icons.more_horiz,
                      onMorePressed: () {},
                    ),
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.only(left: 13),
                  child: BookListItemWidget(
                    config: BookListItemConfig(
                      moreIcon: Icons.more_horiz,
                      title: 'Detranitions ,Baby',
                      author: 'Torway ',
                      progress: 0.7,
                      imageAssetPath: AppImages.logo,

                      onMorePressed: () {},
                    ),
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.only(left: 20),
                  child: SectionHeaderWidget(
                    config: SectionHeaderConfig(title: "Favourites"),
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.only(left: 13),
                  child: BookListItemWidget(
                    config: BookListItemConfig(
                      title: 'Leave The World Behind',
                      author: 'Torway ',
                      moreIcon: Icons.more_horiz,
                      progress: 0.7,
                      imageAssetPath: AppImages.logo,
                      onMorePressed: () {},
                    ),
                  ),
                ),
                // অন্যান্য BookListItem...
                const SizedBox(height: 100),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: BottomNavBarWidget(
        config: BottomNavBarConfig(
          items: _navBarItems,
          selectedIndex: _selectedIndex,
          onItemTapped: onItemTapped,
        ),
      ),
    );
  }
}
