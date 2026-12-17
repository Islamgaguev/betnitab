import 'package:material_ui/material_ui.dart';

import 'search_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => SplashScreenState();
}

class SplashScreenState extends State<SplashScreen> {
  double opacityLevel = 0.0;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      setState(() {
        opacityLevel = 1.0;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff080f2b),
      body: Center(
        child: AnimatedOpacity(
          opacity: opacityLevel,

          duration: const Duration(seconds: 4),
          onEnd: () {
            Navigator.of(context).pushReplacement(
              MaterialPageRoute(builder: (context) => const SearchScreen()),
            );
          },
          child: FractionallySizedBox(
            widthFactor: 0.4,
            heightFactor: 0.4,
            child: Image.asset("assets/logo.png"),
          ),
        ),
      ),
    );
  }
}
