import 'package:flutter/material.dart';

class RouteLogo extends StatelessWidget {
  const RouteLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      height: 42,
      child: Align(
        alignment: Alignment.centerLeft,
        child: Image(
          image: AssetImage('assets/images/splashroute.png'),
          height: 39,
          width: 117,
        ),
      ),
    );
  }
}
