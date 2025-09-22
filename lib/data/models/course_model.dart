// data/models/course_model.dart

import 'package:assignment_10/domain/entity/course_entity.dart';

class CourseModel extends Course {
  const CourseModel({required super.title, required super.description});

  factory CourseModel.fromFirestore(Map<String, dynamic> json) {
    return CourseModel(
      title: json['title'] ?? '',
      description: json['description'] ?? '',
    );
  }
}
