


import 'package:assignment_facebook/core/routing/app_routes.dart';
import 'package:assignment_facebook/feature/auth/login_screen.dart';
import 'package:assignment_facebook/feature/home/main_screen.dart';
import 'package:assignment_facebook/feature/splash_screen/splash_screen.dart';
import 'package:go_router/go_router.dart';

class RouterGenerationConfig {
  static GoRouter goRouter = GoRouter(
    initialLocation: AppRoutes.splashScreen,
    routes: [
      GoRoute(
        path: AppRoutes.splashScreen,
        builder: (context, state) => SplashScreen(),
        name: 'onBoardingScreen',
      ),
      GoRoute(
        path: AppRoutes.login,
        builder: (context, state) => LoginScreen(),
        name: 'loginScreen',
      ),
      
 
      GoRoute(
        path: AppRoutes.homeScreen,
        builder: (context, state) => HomeScreen(),
        name: 'homeScreen',
      ),
      
 
  
     
      
    ],
  );
}