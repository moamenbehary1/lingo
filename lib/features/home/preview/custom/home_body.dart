import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lingo/core/theme/app_color.dart';
import 'package:lingo/core/theme/app_text_style.dart';
import 'package:lingo/features/home/model/course_model.dart';
import 'package:lingo/features/home/widget/course_card.dart';
import 'package:lingo/features/home/widget/welcome_card.dart';

class HomeBody extends StatelessWidget {
  const HomeBody({super.key});

  @override
  Widget build(BuildContext context) {
    final c = AppColor.of(context);

    final courses = [
      const CourseModel(
        imagePath: 'assets/images/flutter.png',
        title: 'Flutter',
        lessonsCount: 12,
      ),
      const CourseModel(
        imagePath: 'assets/images/dart.png',
        title: 'Dart',
        lessonsCount: 8,
      ),
      CourseModel(
        imagePath: 'assets/images/design.png',
        title: 'ui_design'.tr(),
        lessonsCount: 5,
      ),
    ];

    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 16.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'home'.tr(),
            style: AppTextStyle.title.copyWith(
              fontSize: 22.sp,
              fontWeight: FontWeight.w500,
              color: c.text,
            ),
          ),
          SizedBox(height: 20.h),
          WelcomeCard(progress: 0.6),
          SizedBox(height: 26.h),
          Text(
            'my_courses'.tr(),
            style: AppTextStyle.title.copyWith(
              fontSize: 19.sp,
              color: c.text,
            ),
          ),
          SizedBox(height: 14.h),
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: courses.length,
            separatorBuilder: (context, item) => SizedBox(height: 12.h),
            itemBuilder: (context, index) {
              final course = courses[index];
              return CourseCard(
                imagePath: course.imagePath,
                title: course.title,
                lessonsCount: course.lessonsCount,
                onTap: () {},
              );
            },
          ),
        ],
      ),
    );
  }
}
