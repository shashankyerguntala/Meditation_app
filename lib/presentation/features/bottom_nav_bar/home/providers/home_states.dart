import 'package:assignment_10/domain/entity/course_entity.dart';

abstract class HomeState {}

class HomeInitial extends HomeState {}

class HomeLoading extends HomeState {}

class HomeLoaded extends HomeState {
  final List<Course> courses;

  HomeLoaded(this.courses);
}

class HomeError extends HomeState {
  final String message;

  HomeError(this.message);
}
