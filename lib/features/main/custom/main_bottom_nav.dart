import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lingo/core/theme/app_color.dart';
import 'package:lingo/core/theme/app_text_style.dart';

class MainBottomNav extends StatelessWidget {
  const MainBottomNav({
    super.key,
    required this.currentIndex,
    required this.onDestinationSelected,
  });

  final int currentIndex;
  final ValueChanged<int> onDestinationSelected;

  @override
  Widget build(BuildContext context) {
    final c = AppColor.of(context);

    final items = [
      (icon: Icons.home_outlined, activeIcon: Icons.home_rounded, label: 'home'.tr()),
      (icon: Icons.person_outline_rounded, activeIcon: Icons.person_rounded, label: 'profile'.tr()),
      (icon: Icons.tune_rounded, activeIcon: Icons.tune_rounded, label: 'settings'.tr()),
    ];

    return Container(
      padding: EdgeInsets.symmetric(vertical: 10.h),
      decoration: BoxDecoration(
        color: c.card,
        border: Border(top: BorderSide(color: c.border)),
      ),
      child: SafeArea(
        top: false,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: List.generate(items.length, (i) {
            final item = items[i];
            final selected = i == currentIndex;
            return GestureDetector(
              onTap: () => onDestinationSelected(i),
              behavior: HitTestBehavior.opaque,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 6.h),
                    decoration: BoxDecoration(
                      color: selected ? c.primarySoft : Colors.transparent,
                      borderRadius: BorderRadius.circular(20.r),
                    ),
                    child: Icon(
                      selected ? item.activeIcon : item.icon,
                      color: c.text,
                      size: 24.sp,
                    ),
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    item.label,
                    style: AppTextStyle.label.copyWith(
                      fontSize: 12.sp,
                      fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
                      color: c.text,
                    ),
                  ),
                ],
              ),
            );
          }),
        ),
      ),
    );
  }
}
