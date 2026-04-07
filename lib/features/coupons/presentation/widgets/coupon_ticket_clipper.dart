import 'package:flutter/material.dart';

class CouponTicketClipper extends StatelessWidget {
  final Widget child;

  const CouponTicketClipper({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        child,
        // Left cut-out
        Positioned(
          left: -10,
          top: 0,
          bottom: 0,
          child: Center(
            child: Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                color: Theme.of(context).scaffoldBackgroundColor,
                shape: BoxShape.circle,
              ),
            ),
          ),
        ),
        // Right cut-out
        Positioned(
          right: -10,
          top: 0,
          bottom: 0,
          child: Center(
            child: Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                color: Theme.of(context).scaffoldBackgroundColor,
                shape: BoxShape.circle,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
