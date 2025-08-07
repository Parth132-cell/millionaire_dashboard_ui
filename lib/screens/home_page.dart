import 'package:clone_millionaire/widgets/bottom_nav.dart';
import 'package:clone_millionaire/widgets/jackpot_banner.dart';
import 'package:clone_millionaire/widgets/prize_widget.dart';
import 'package:clone_millionaire/widgets/result_widget.dart';
import 'package:clone_millionaire/widgets/timer_widget.dart';
import 'package:clone_millionaire/widgets/winner_widget.dart';
import 'package:clone_millionaire/widgets/youtube_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomePage extends StatefulWidget {
  final VoidCallback toggleTheme;
  const HomePage({super.key, required this.toggleTheme});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int selectedIndex = 0;

  void onTabTapped(int index) {
    setState(() {
      selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light.copyWith(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
      ),
      child: Scaffold(
        extendBodyBehindAppBar: true,
        backgroundColor: const Color.fromARGB(255, 234, 246, 234),
        bottomNavigationBar: BottomNav(
          currentIndex: selectedIndex,
          onTap: onTabTapped,
        ),
        body: CustomScrollView(
          slivers: [
            SliverAppBar(
              backgroundColor: Colors.transparent,
              expandedHeight: 400.h,
              pinned: false,
              stretch: true,
              elevation: 0,
              automaticallyImplyLeading: false,
              title: Container(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 40.h),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'O! Millionaire\nClone',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              actions: [
                Row(
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 12.w,
                        vertical: 4.h,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.amber,
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: const Text(
                        "Login",
                        style: TextStyle(fontSize: 24),
                      ),
                    ),
                    const SizedBox(width: 10),
                    IconButton(
                      icon: const Icon(Icons.menu, color: Colors.white),
                      onPressed: widget.toggleTheme,
                      iconSize: 30,
                    ),
                  ],
                ),
              ],
              flexibleSpace: const FlexibleSpaceBar(
                background: JackpotBanner(),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: const [
                    SizedBox(height: 12),
                    TimerWidget(),
                    SizedBox(height: 12),
                    ResultWidget(),
                    SizedBox(height: 12),
                    WinnersWidget(),
                    SizedBox(height: 12),
                    PrizeBreakdown(),
                    SizedBox(height: 12),
                    HowToPlayWidget(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
