import 'package:flutter/material.dart';
import '../main.dart';

class EmptyState extends StatelessWidget {
  const EmptyState({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.only(bottom: 45),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: 115,
              height: 85,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Positioned(
                    width: 368,
                    height: 300,
                    child: Image.asset('assets/images/homeempty.png'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 60),
            const Text(
              'There is No Contacts Added Here',
              style: TextStyle(
                color: AppColors.cream,
                fontSize: 20,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
