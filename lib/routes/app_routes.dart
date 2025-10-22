import '../core/app_export.dart';
import '../presentation/app_navigation_screen/app_navigation_screen.dart';
import '../presentation/app_navigation_screen/binding/app_navigation_binding.dart';
import '../presentation/main_navigation_screen/main_navigation_screen.dart';
import '../presentation/main_navigation_screen/binding/main_navigation_binding.dart';
import '../presentation/home_screen/home_screen.dart';
import '../presentation/home_screen/binding/home_screen_binding.dart';
import '../presentation/training_calendar_screen/binding/training_calendar_binding.dart';
import '../presentation/training_calendar_screen/training_calendar_screen.dart';
import '../presentation/training_calendar_screen/training_calendar_initial_page.dart';
import '../presentation/mood_calm_page/mood_calm_page.dart';
import '../presentation/mood_calm_page/binding/mood_calm_binding.dart';
// ignore_for_file: must_be_immutable
class AppRoutes {
  static const String mainNavigationScreen = '/main_navigation_screen';
  static const String homeScreen = '/home_screen';
  static const String trainingCalendarScreen = '/training_calendar_screen';
  static const String trainingCalendarInitialPage =
      '/training_calendar_initial_page';
  static const String moodCalmPage = '/mood_calm_page';
  static const String appNavigationScreen = '/app_navigation_screen';
  static const String initialRoute = '/initialRoute';
  static List<GetPage> pages = [
    GetPage(
      name: mainNavigationScreen,
      page: () => MainNavigationScreen(),
      bindings: [MainNavigationBinding()],
    ),
    GetPage(
      name: homeScreen,
      page: () => HomeScreen(),
      bindings: [HomeScreenBinding()],
    ),
    GetPage(
      name: trainingCalendarScreen,
      page: () => TrainingCalendarScreen(),
      bindings: [TrainingCalendarBinding()],
    ),
    GetPage(
      name: trainingCalendarInitialPage,
      page: () => TrainingCalendarInitialPage(),
      bindings: [TrainingCalendarBinding()],
    ),
    GetPage(
      name: moodCalmPage,
      page: () => MoodCalmPage(),
      bindings: [MoodCalmBinding()],
    ),
    GetPage(
      name: appNavigationScreen,
      page: () => AppNavigationScreen(),
      bindings: [AppNavigationBinding()],
    ),
    GetPage(
      name: initialRoute,
      page: () => MainNavigationScreen(),
      bindings: [MainNavigationBinding()],
    ),
  ];
}