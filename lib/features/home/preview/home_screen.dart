import 'package:flutter/material.dart';
import 'package:lingo/features/home/preview/custom/home_body.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const SafeArea(
      child: HomeBody(),
    );
  }
}
