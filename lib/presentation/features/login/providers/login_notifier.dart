import 'package:assignment_10/core/utils/notification_service.dart';
import 'package:assignment_10/core/utils/shared_prefs.dart';
import 'package:assignment_10/domain/usecases/login_usecase.dart';
import 'package:assignment_10/presentation/features/login/providers/login_states.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:riverpod/legacy.dart';

class LoginNotifier extends StateNotifier<LoginState> {
  final LoginUsecase loginUsecase;

  LoginNotifier(this.loginUsecase) : super(LoginInitial());

  Future<void> signInWithEmail(String email, String password) async {
    state = LoginLoading();
    try {
      final credential = await loginUsecase.signInWithEmail(email, password);
      final hasSeenWelcome = await SharedPrefs.getHasSeenWelcome();
      await SharedPrefs.saveUid(credential.user!.uid);
      state = LoginSuccess(credential.user!, hasSeenWelcome);
      await NotificationService().scheduleDailyMeditationReminder();
    } on FirebaseAuthException catch (e) {
      state = LoginFailure(e.message!);
    } catch (e) {
      state = LoginFailure(e.toString());
    }
  }

  Future<void> signUpWithEmail(
    String name,
    String email,
    String password,
  ) async {
    state = LoginLoading();
    try {
      final credential = await loginUsecase.signUpWithEmail(
        email,
        password,
        name,
      );
      final hasSeenWelcome = await SharedPrefs.getHasSeenWelcome();
      state = LoginSuccess(credential.user!, hasSeenWelcome);
    } on FirebaseAuthException catch (e) {
      state = LoginFailure(e.message ?? "Signup failed");
    } catch (e) {
      state = LoginFailure(e.toString());
    }
  }

  Future<void> signInWithGoogle() async {
    state = LoginLoading();
    try {
      final user = await loginUsecase.signInWithGoogle();
      final hasSeenWelcome = await SharedPrefs.getHasSeenWelcome();
      if (user != null) {
        await SharedPrefs.saveUid(user.uid);
        state = LoginSuccess(user, hasSeenWelcome);
        await NotificationService().scheduleDailyMeditationReminder();
      } else {
        state = LoginFailure("Google sign-in cancelled");
      }
    } catch (e) {
      state = LoginFailure(e.toString());
    }
  }

  void logout() async {
    await loginUsecase.signOut();
    state = LoginInitial();
  }
}

final loginNotifierProvider = StateNotifierProvider<LoginNotifier, LoginState>((
  ref,
) {
  final loginUsecase = ref.read(loginUsecaseProvider);
  return LoginNotifier(loginUsecase);
});
