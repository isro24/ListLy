import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class NavBarTransitionExample extends StatefulWidget {
  const NavBarTransitionExample({super.key});

  @override
  State<NavBarTransitionExample> createState() =>
      _NavBarTransitionExampleState();
}

class _NavBarTransitionExampleState extends State<NavBarTransitionExample> {
  bool isTransparent = true;

  void _toggleStyle() {
    setState(() {
      isTransparent = !isTransparent;
    });

    SystemChrome.setSystemUIOverlayStyle(
      isTransparent ? transparentSystemUiStyle : defaultSystemUiStyle,
    );
  }

  @override
  void initState() {
    super.initState();
    SystemChrome.setSystemUIOverlayStyle(transparentSystemUiStyle);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: Stack(
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 4000),
            curve: Curves.easeInOut,
            color: isTransparent
                ? Colors.transparent
                : Colors.white.withAlpha(242), 
          ),
          Center(
            child: ElevatedButton(
              onPressed: _toggleStyle,
              child: const Text("Toggle Navigation Bar Style"),
            ),
          )
        ],
      ),
    );
  }
}

const SystemUiOverlayStyle defaultSystemUiStyle = SystemUiOverlayStyle(
  systemNavigationBarColor: Colors.white,
  systemNavigationBarIconBrightness: Brightness.dark,
  statusBarColor: Colors.transparent,
  statusBarIconBrightness: Brightness.light,
);

const SystemUiOverlayStyle transparentSystemUiStyle = SystemUiOverlayStyle(
  systemNavigationBarColor: Colors.transparent,
  systemNavigationBarIconBrightness: Brightness.light,
  statusBarColor: Colors.transparent,
  statusBarIconBrightness: Brightness.light,
);
