import 'package:assignment_10/data/data_sources/remote_data_sources.dart';
import 'package:assignment_10/domain/entity/course_entity.dart';
import 'package:assignment_10/domain/repository/get_courses_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CourseRepositoryImpl implements CourseRepository {
  final RemoteDataSources remoteDataSource;

  CourseRepositoryImpl(this.remoteDataSource);

  @override
  Future<List<Course>> getCourses() async {
    return await remoteDataSource.getCourses();
  }
}

final courseRepositoryImplProvider = Provider((ref) {
  final remoteDataSources = ref.read(remoteDataSourcesProvider);
  return CourseRepositoryImpl(remoteDataSources);
});
