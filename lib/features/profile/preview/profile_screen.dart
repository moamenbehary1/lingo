import 'package:flutter/material.dart';
import 'package:lingo/features/profile/preview/custom/profile_body.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const SafeArea(
      child: ProfileBody(),
    );
  }
}
