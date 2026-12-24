import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lingo/core/theme/app_color.dart';
import 'package:lingo/core/theme/app_text_style.dart';
import 'package:lingo/features/setting/widget/setting_tile.dart';

class SettingsBody extends StatefulWidget {
  const SettingsBody({super.key});

  @override
  State<SettingsBody> createState() => _SettingsBodyState();
}

class _SettingsBodyState extends State<SettingsBody> {
  bool _isDark = false;

  @override
  Widget build(BuildContext context) {
    final c = AppColor.of(context);
    final isArabic = context.locale.languageCode == 'ar';

    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 16.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'settings'.tr(),
            style: AppTextStyle.title.copyWith(
              fontSize: 22.sp,
              fontWeight: FontWeight.w500,
              color: c.text,
            ),
          ),
          SizedBox(height: 22.h),
          Text(
            'appearance'.tr(),
            style: AppTextStyle.body.copyWith(
              fontSize: 14.sp,
              fontWeight: FontWeight.w500,
              color: c.textSecondary,
            ),
          ),
          SizedBox(height: 10.h),
          SettingTile(
            icon: Icons.dark_mode_outlined,
            title: 'dark_mode'.tr(),
            onTap: () => setState(() => _isDark = !_isDark),
            trailing: Switch(
              value: _isDark,
              activeTrackColor: c.primary,
              activeThumbColor: c.onPrimary,
              inactiveThumbColor: c.textSecondary,
              inactiveTrackColor: Colors.transparent,
              trackOutlineColor: WidgetStateProperty.resolveWith(
                (states) => states.contains(WidgetState.selected)
                    ? c.primary
                    : c.textSecondary,
              ),
              onChanged: (value) => setState(() => _isDark = value),
            ),
          ),
          SizedBox(height: 22.h),
          Text(
            'general'.tr(),
            style: AppTextStyle.body.copyWith(
              fontSize: 14.sp,
              fontWeight: FontWeight.w500,
              color: c.textSecondary,
            ),
          ),
          SizedBox(height: 10.h),
          SettingTile(
            icon: Icons.language_rounded,
            title: 'language'.tr(),
            trailing: PopupMenuButton<Locale>(
              initialValue: context.locale,
              color: c.card,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14.r),
                side: BorderSide(color: c.border),
              ),
              onSelected: (locale) {
                context.setLocale(locale);
              },
              itemBuilder: (context) => [
                PopupMenuItem(
                  value: const Locale('en'),
                  child: Text(
                    'English',
                    style: AppTextStyle.body.copyWith(color: c.text),
                  ),
                ),
                PopupMenuItem(
                  value: const Locale('ar'),
                  child: Text(
                    'العربية',
                    style: AppTextStyle.body.copyWith(color: c.text),
                  ),
                ),
              ],
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    isArabic ? 'العربية' : 'English',
                    style: AppTextStyle.cardTitle.copyWith(
                      fontSize: 14.sp,
                      color: c.primary,
                    ),
                  ),
                  SizedBox(width: 2.w),
                  Icon(
                    Icons.arrow_drop_down_rounded,
                    color: c.primary,
                    size: 20.sp,
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: 12.h),
          SettingTile(
            icon: Icons.notifications_none_rounded,
            title: 'notifications'.tr(),
            onTap: () {},
          ),
          SizedBox(height: 12.h),
          SettingTile(
            icon: Icons.logout_rounded,
            title: 'log_out'.tr(),
            onTap: () {},
          ),
        ],
      ),
    );
  }
}
