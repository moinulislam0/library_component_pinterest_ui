import 'package:flutter/material.dart';

import 'core/colors/Colors.dart';
import 'core/images/images.dart';
import 'hospital_component/app_bar/src/models/app_bar_config.dart';
import 'hospital_component/app_bar/src/widgets/app_bar_widgets.dart';
import 'hospital_component/bottom_nav_bar/src/models/bottom_nav_bar_config.dart';
import 'hospital_component/bottom_nav_bar/src/widgets/bottom_nav_bar_widgets.dart';
import 'hospital_component/category_card/src/models/category_card_config.dart';
import 'hospital_component/category_card/src/models/category_card_theme.dart';
import 'hospital_component/category_card/src/widgets/category-card_widgets.dart';
import 'hospital_component/section_header/src/models/section_header_config.dart';
import 'hospital_component/section_header/src/widgets/section_header_widgets.dart';
import 'hospital_component/slider_card/src/models/slider_card_config.dart';
import 'hospital_component/slider_card/src/widgets/slider_card_widgets.dart';
import 'hospital_component/top_doctor_card/src/models/top_doctor_card_config.dart';
import 'hospital_component/top_doctor_card/src/widgets/top_doctor_card.dart';

class _HomeScreenData {
  static const List<CategoryCardConfig> categoryCards = [
    CategoryCardConfig(iconData: Icons.coronavirus_outlined),
    CategoryCardConfig(iconData: Icons.coronavirus_outlined),
    CategoryCardConfig(iconData: Icons.coronavirus_outlined),
    CategoryCardConfig(iconData: Icons.coronavirus_outlined),
  ];

  static const SliderCardConfig sliderCard = SliderCardConfig(
    title: 'Get the Best\nMedical Services',
    subtitle: 'We provide best quality medical service without further cost.',
    imagePath: AppImages.doctor,
  );

  static const List<TopDoctorCardConfig> doctorCards = [
    TopDoctorCardConfig(
      date: '12',
      day: 'Tue',
      time: '09:30 AM',
      doctorName: 'Dr. Mim Akhter',
      specialty: 'Depression',
      isActive: true,
    ),
    TopDoctorCardConfig(
      date: '13',
      day: 'We',
      time: '11:00 AM',
      doctorName: 'Dr. Alex Doe',
      specialty: 'Checkup',
      isActive: false,
    ),
  ];

  static const List<BottomNavBarItemConfig> navBarItems = [
    BottomNavBarItemConfig(label: 'Home', iconData: Icons.home),
    BottomNavBarItemConfig(
      label: 'Schedule',
      iconData: Icons.calendar_today_outlined,
    ),
    BottomNavBarItemConfig(
      label: 'Report',
      iconData: Icons.description_outlined,
    ),
    BottomNavBarItemConfig(
      label: 'Notifications',
      iconData: Icons.notifications_outlined,
    ),
  ];
}

class HomeScreenView extends StatefulWidget {
  const HomeScreenView({Key? key}) : super(key: key);

  @override
  State<HomeScreenView> createState() => _HomeScreenViewState();
}

class _HomeScreenViewState extends State<HomeScreenView> {
  int _selectedIndex = 0;

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  // Helper to get theme for each category card
  CategoryCardTheme _getCategoryTheme(int index) {
    switch (index) {
      case 0:
        return const CategoryCardTheme(
          backgroundColor: AppColors.hospitalService1Bg,
          assetColor: AppColors.hospitalServiceIcon1,
        );
      case 1:
        return const CategoryCardTheme(
          backgroundColor: AppColors.hospitalService2Bg,
          assetColor: AppColors.hospitalServiceIcon2,
        );
      case 2:
        return const CategoryCardTheme(
          backgroundColor: AppColors.hospitalService3Bg,
          assetColor: AppColors.hospitalServiceIcon3,
        );
      case 3:
        return const CategoryCardTheme(
          backgroundColor: AppColors.hospitalService4Bg,
          assetColor: AppColors.hospitalServiceIcon4,
        );
      default:
        return const CategoryCardTheme(
          backgroundColor: Colors.grey,
          assetColor: Colors.white,
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        scrolledUnderElevation: 0,
        automaticallyImplyLeading: false,
        title: const AppBarWidget(
          config: AppBarConfig(
            greeting: 'Hello!',
            userName: 'Martin Shah',
            profileImagePath: AppImages.appLogo,
          ),
        ),
        backgroundColor: Colors.white,
        toolbarHeight: 105,
        elevation: 0,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SectionHeaderWidget(
                config: SectionHeaderConfig(title: 'Services'),
              ),
              const SizedBox(height: 15),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: List.generate(
                    _HomeScreenData.categoryCards.length,
                    (index) => CategoryCardWidget(
                      config: _HomeScreenData.categoryCards[index],
                      theme: _getCategoryTheme(index),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Row(
                  children: [
                    // First Slider Card
                    SizedBox(
                      width: MediaQuery.of(context).size.width - 80,
                      child: SliderCardWidget(
                        config: _HomeScreenData.sliderCard,
                      ),
                    ),
                    const SizedBox(width: 15), // Cards এর মধ্যে স্পেস
                    // Second Slider Card
                    SizedBox(
                      width: MediaQuery.of(context).size.width - 80,
                      child: SliderCardWidget(
                        config: _HomeScreenData.sliderCard,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20),
              SectionHeaderWidget(
                config: SectionHeaderConfig(title: 'Upcoming Appointments'),
              ),
              const SizedBox(height: 35),

              SizedBox(
                height: 120,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  itemCount: _HomeScreenData.doctorCards.length,
                  itemBuilder: (context, index) {
                    return TopDoctorCardWidget(
                      config: _HomeScreenData.doctorCards[index],
                    );
                  },
                  separatorBuilder: (context, index) =>
                      const SizedBox(width: 15),
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavBarWidget(
        config: BottomNavBarConfig(
          items: _HomeScreenData.navBarItems,
          selectedIndex: _selectedIndex,
          onItemTapped: _onItemTapped,
        ),
      ),
    );
  }
}
