import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:easy_localization/easy_localization.dart';

class SignUpFooter extends StatelessWidget {
  const SignUpFooter({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [

        Center(
          child: TextButton(
            onPressed: () {},
            child: Text(
              "login".tr(),
              style: TextStyle(fontSize: 16.sp),
            ),
          ),
        ),

        SizedBox(height: 20.h),

      ],
    );
  }
}