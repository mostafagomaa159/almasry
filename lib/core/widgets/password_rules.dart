import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:easy_localization/easy_localization.dart';

class PasswordRules extends StatelessWidget {
  const PasswordRules({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _rule("password_rule_1".tr()),
        SizedBox(height: 5.h),
        _rule("password_rule_2".tr()),
        SizedBox(height: 5.h),
        _rule("password_rule_3".tr()),
      ],
    );
  }

  Widget _rule(String text) {
    return Row(
      children: [
        CircleAvatar(radius: 3.r, backgroundColor: Colors.grey),
        SizedBox(width: 8.w),
        Text(text, style: TextStyle(fontSize: 14.sp)),
      ],
    );
  }
}
