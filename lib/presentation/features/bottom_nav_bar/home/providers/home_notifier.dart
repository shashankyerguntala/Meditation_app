import 'package:assignment_10/domain/usecases/get_course_usecase.dart';
import 'package:assignment_10/presentation/features/bottom_nav_bar/home/providers/home_states.dart';

import 'package:riverpod/legacy.dart';

class HomeNotifier extends StateNotifier<HomeState> {
  final GetCoursesUseCase getCoursesUseCase;

  HomeNotifier(this.getCoursesUseCase) : super(HomeInitial());

  Future<void> fetchCourses() async {
    try {
      state = HomeLoading();
      final courses = await getCoursesUseCase.getCourses();
      state = HomeLoaded(courses);
    } catch (e) {
      state = HomeError(e.toString());
    }
  }
}

final homeNotifierProvider = StateNotifierProvider<HomeNotifier, HomeState>((
  ref,
) {
  final getCoursesUseCase = ref.read(getCoursesProvider);

  return HomeNotifier(getCoursesUseCase);
});
