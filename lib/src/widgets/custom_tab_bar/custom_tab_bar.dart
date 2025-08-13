import 'package:flutter/material.dart';

import 'indicator/gradient_tab_bar_indicator.dart';
class CustomTabBar extends StatelessWidget {
  final List<Tab> tabs;
  final double height;

  const CustomTabBar({
    super.key,
    required this.tabs,
    required this.height,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      color: Colors.transparent, // Прозрачный фон
      child: TabBar(
        unselectedLabelColor: Colors.grey,
        unselectedLabelStyle: const TextStyle(fontSize: 14),
        labelStyle: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.bold,
        ),
        tabs: tabs,
        indicatorSize: TabBarIndicatorSize.tab,
        indicator: GradientTabIndicator(
          gradient:  LinearGradient(
            colors: [
              Colors.deepPurple.shade500,
              Colors.deepPurple.shade300,
            ],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ),
          height: 4.0,
          radius: 2.0,
        ),
      ),
    );
  }
}