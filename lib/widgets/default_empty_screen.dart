import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

import '../utils/app_assets.dart';
import '../utils/app_styles.dart';
class DefaultEmptyScreen extends StatelessWidget {
  const DefaultEmptyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Lottie.asset(AppAnimation.emptyList),
            ),
            Text('No contacts found.'),
          ],
        ),
      ),
    );
  }
}
