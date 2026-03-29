import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:easy_localization/easy_localization.dart';

import '../../../../core/widgets/custom_text_field.dart';
import '../../../../core/widgets/password_rules.dart';
import '../../../../core/widgets/language_switch.dart';
import '../../../../core/widgets/primary_button.dart';

import '../view_model/sign_up_cubit/sign_up_cubit.dart';
import '../view_model/sign_up_cubit/sign_up_state.dart';

class SignUpScreen extends StatelessWidget {
  SignUpScreen({super.key});

  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final phoneController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SignUpCubit(),
      child: Scaffold(
        body: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 10.h),

                  /// Language Switch
                  const LanguageSwitch(),

                  SizedBox(height: 10.h),

                  /// Logo
                  Center(
                    child: Image.asset("Assets/images/logo.png", height: 120.h),
                  ),

                  SizedBox(height: 30.h),

                  /// First Name
                  CustomTextField(
                    hint: "first_name".tr(),
                    controller: firstNameController,
                  ),

                  SizedBox(height: 20.h),

                  /// Last Name
                  CustomTextField(
                    hint: "last_name".tr(),
                    controller: lastNameController,
                  ),

                  SizedBox(height: 20.h),

                  /// Phone
                  CustomTextField(
                    hint: "phone".tr(),
                    controller: phoneController,
                    keyboardType: TextInputType.phone,
                  ),

                  SizedBox(height: 20.h),

                  /// Email
                  CustomTextField(
                    hint: "email".tr(),
                    controller: emailController,
                    keyboardType: TextInputType.emailAddress,
                  ),

                  SizedBox(height: 20.h),

                  /// Password
                  BlocBuilder<SignUpCubit, SignUpState>(
                    builder: (context, state) {
                      final cubit = context.read<SignUpCubit>();

                      return CustomTextField(
                        hint: "password".tr(),
                        controller: passwordController,
                        isPassword: !cubit.isPasswordVisible,
                        suffixIcon: IconButton(
                          icon: Icon(
                            cubit.isPasswordVisible
                                ? Icons.visibility
                                : Icons.visibility_off,
                          ),
                          onPressed: () {
                            cubit.togglePassword();
                          },
                        ),
                      );
                    },
                  ),

                  SizedBox(height: 20.h),

                  /// Password Rules
                  const PasswordRules(),

                  SizedBox(height: 30.h),

                  /// Create Account Button
                  PrimaryButton(
                    text: "create_account".tr(),
                    onPressed: () {
                      context.read<SignUpCubit>().signUp();
                    },
                  ),

                  SizedBox(height: 20.h),

                  /// Login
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
              ),
            ),
          ),
        ),
      ),
    );
  }
}
