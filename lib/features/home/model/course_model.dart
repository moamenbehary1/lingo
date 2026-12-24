class CourseModel {
  const CourseModel({
    required this.imagePath,
    required this.title,
    required this.lessonsCount,
  });

  final String imagePath;
  final String title;
  final int lessonsCount;
}
