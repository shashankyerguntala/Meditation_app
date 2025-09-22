import 'package:assignment_10/domain/entity/course_entity.dart';

abstract class CourseRepository {
  Future<List<Course>> getCourses();
}
