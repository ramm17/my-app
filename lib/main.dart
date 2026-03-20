import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:myapp/navigation/checkout.dart';
import 'package:myapp/navigation/dashboard.dart';
import 'package:myapp/navigation/login.dart';
import 'package:myapp/navigation/onboarding.dart';
import 'package:myapp/navigation/product_detail.dart';
import 'package:myapp/navigation/route.dart';
import 'package:myapp/navigation/splash.dart';
import 'package:myapp/navigation/success.dart';
import 'package:page_transition/page_transition.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        primarySwatch: Colors.indigo,
        useMaterial3: false,
        scaffoldBackgroundColor: Colors.white,
        checkboxTheme: CheckboxThemeData(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
        ),
        textTheme: GoogleFonts.tajawalTextTheme(
          TextTheme(headlineSmall: TextStyle(color: Colors.black)),
        ),
      ),
      onGenerateRoute: (settings) {
        if (settings.name == Routes.splash) {
          return PageTransition(
            child: SplashScreeen(),
            settings: settings,
            type: PageTransitionType.fade,
          );
        } else if (settings.name == Routes.onboarding) {
          return PageTransition(
            child: OnboardingScreen(),
            settings: settings,
            type: PageTransitionType.fade,
          );
        } else if (settings.name == Routes.login) {
          return PageTransition(
            child: LoginScreen(),
            settings: settings,
            type: PageTransitionType.fade,
          );
        } else if (settings.name == Routes.dashboard) {
          return PageTransition(
            child: Dashboard(),
            settings: settings,
            type: PageTransitionType.fade,
          );
        } else if (settings.name == Routes.productDetail) {
          return PageTransition(
            child: ProductDetail(),
            settings: settings,
            type: PageTransitionType.fade,
          );
        } else if (settings.name == Routes.checkout) {
          return PageTransition(
            child: Checkout(),
            settings: settings,
            type: PageTransitionType.fade,
          );
        } else if (settings.name == Routes.success) {
          return PageTransition(
            child: SuccessScreen(),
            settings: settings,
            type: PageTransitionType.fade,
          );
        }
      },
    );
  }
}
