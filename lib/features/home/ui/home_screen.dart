import 'package:flutter/material.dart';
import 'package:epic_care/core/constants/app_colors.dart';
import 'package:epic_care/features/medications/ui/medications_screen.dart';
import 'package:epic_care/features/history/ui/history_screen.dart';
import 'package:epic_care/features/profile/ui/profile_screen.dart';
import 'widgets/home_header.dart';
import 'widgets/device_status_card.dart';
import 'widgets/quick_tips_section.dart';
import 'widgets/tip_card.dart';
import '../../../core/constants/app_assets.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentNavIndex = 0;
  DeviceConnectionStatus _connectionStatus =
      DeviceConnectionStatus.disconnected;

  // Quick tips data
  static const List<TipData> _tips = [
    TipData(
      title: 'Prioritize your sleep',
      description: 'Lack of sleep triggers seizures. Aim for 7-9 hours daily.',
      sourceName: 'Epilepsy Foundation',
      imagePath: 'assets/images/Sleep.png',
    ),
    TipData(
      title: 'Never miss a dose',
      description:
          'Skipping doses risks seizures. Take meds at the same time daily.',
      sourceName: 'Epilepsy Foundation',
      imagePath: 'assets/images/Medicine.png',
    ),
    TipData(
      title: 'Manage stress',
      description:
          'Stress spikes seizure risk. Practice deep breathing to stay calm.',
      sourceName: 'Epilepsy Foundation',
      imagePath: 'assets/images/stress.png',
    ),
    TipData(
      title: 'Stay hydrated',
      description:
          'Dehydration triggers seizures. Drink plenty of water daily.',
      sourceName: 'Epilepsy Scotland',
      imagePath: 'assets/images/stayhaydrated.png',
    ),
    TipData(
      title: 'Know your triggers',
      description:
          'Track triggers like food or lights in a diary to avoid them.',
      sourceName: 'CDC',
      imagePath: 'assets/images/Search.png',
    ),
  ];

  void _onNavTap(int index) {
    setState(() {
      _currentNavIndex = index;
    });
  }

  void _onTapConnect() {
    setState(() {
      _connectionStatus =
          _connectionStatus == DeviceConnectionStatus.disconnected
          ? DeviceConnectionStatus.stable
          : DeviceConnectionStatus.disconnected;
    });
  }

  Widget _buildBody() {
    switch (_currentNavIndex) {
      case 0:
        return _buildHomeContent();
      case 1:
        return const MedicationsScreen();
      case 2:
        return const HistoryScreen();
      case 3:
        return const ProfileScreen();
      default:
        return _buildHomeContent();
    }
  }

  Widget _buildHomeContent() {
    return SafeArea(
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 8),

            // Header
            const HomeHeader(userName: 'Ahmed', onNotificationTap: null),
            const SizedBox(height: 16),

            // Device Status Card
            DeviceStatusCard(
              status: _connectionStatus,
              onTapConnect: _onTapConnect,
            ),
            const SizedBox(height: 24),

            // Quick Tips Section
            const QuickTipsSection(tips: _tips),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      body: _buildBody(),

      // Bottom Navigation Bar
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: AppColors.white,
          boxShadow: [
            BoxShadow(
              color: AppColors.shadow.withValues(alpha: 0.08),
              blurRadius: 16,
              offset: const Offset(0, -4),
            ),
          ],
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildNavItem(
                  icon: Icons.home_outlined,
                  activeIcon: Icons.home,
                  label: 'Home',
                  index: 0,
                ),
                _buildNavItem(
                  iconPath: AppAssets.medsIcon,
                  label: 'Meds',
                  index: 1,
                ),
                _buildNavItem(
                  iconPath: AppAssets.historicon,
                  label: 'History',
                  index: 2,
                ),
                _buildNavItem(
                  icon: Icons.person_outline,
                  activeIcon: Icons.person,
                  label: 'Profile',
                  index: 3,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem({
    IconData? icon,
    IconData? activeIcon,
    String? iconPath,
    required String label,
    required int index,
  }) {
    final isActive = _currentNavIndex == index;

    return GestureDetector(
      onTap: () => _onNavTap(index),
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (iconPath != null)
              Image.asset(
                iconPath,
                width: 24,
                height: 24,
                color: isActive ? AppColors.primary : AppColors.textSecondary,
              )
            else
              Icon(
                isActive ? activeIcon : icon,
                size: 24,
                color: isActive ? AppColors.primary : AppColors.textSecondary,
              ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 11,
                fontWeight: isActive ? FontWeight.w600 : FontWeight.w400,
                color: isActive ? AppColors.primary : AppColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
