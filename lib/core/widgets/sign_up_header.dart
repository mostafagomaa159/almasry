import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SignUpHeader extends StatelessWidget {
  const SignUpHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [

        SizedBox(height: 10.h),

        Center(
          child: Image.asset(
            "assets/images/logo.png",
            height: 120.h,
          ),
        ),

      ],
    );
  }
}