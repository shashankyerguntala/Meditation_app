import 'package:assignment_10/data/repository_impl/get_courses_repo_impl.dart';
import 'package:assignment_10/domain/entity/course_entity.dart';
import 'package:assignment_10/domain/repository/get_courses_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class GetCoursesUseCase {
  final CourseRepository repository;

  GetCoursesUseCase(this.repository);

  Future<List<Course>> getCourses() async {
    return await repository.getCourses();
  }
}

final getCoursesProvider = Provider((ref) {
  final repository = ref.read(courseRepositoryImplProvider);
  return GetCoursesUseCase(repository);
});
