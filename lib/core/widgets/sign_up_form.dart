import 'package:almasry/core/widgets/sign_up_footer.dart';
import 'package:almasry/core/widgets/sign_up_header.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:easy_localization/easy_localization.dart';

import '../../view_model/sign_up_cubit/sign_up_cubit.dart';
import '../../view_model/sign_up_cubit/sign_up_state.dart';

import '../../../../../core/widgets/custom_text_field.dart';
import '../../../../../core/widgets/password_rules.dart';
import '../../../../../core/widgets/language_switch.dart';
import '../../../../../core/widgets/primary_button.dart';
import '../../../../../core/utils/validators.dart';

class SignUpForm extends StatefulWidget {
  const SignUpForm({super.key});

  @override
  State<SignUpForm> createState() => _SignUpFormState();
}

class _SignUpFormState extends State<SignUpForm> {

  final _formKey = GlobalKey<FormState>();

  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final phoneController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  void dispose() {
    firstNameController.dispose();
    lastNameController.dispose();
    phoneController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                SizedBox(height: 10.h),

                const LanguageSwitch(),

                const SignUpHeader(),

                SizedBox(height: 30.h),

                /// First Name
                CustomTextField(
                  hint: "first_name".tr(),
                  controller: firstNameController,
                  validator: Validators.validateRequired,
                ),

                SizedBox(height: 20.h),

                /// Last Name
                CustomTextField(
                  hint: "last_name".tr(),
                  controller: lastNameController,
                  validator: Validators.validateRequired,
                ),

                SizedBox(height: 20.h),

                /// Phone
                CustomTextField(
                  hint: "phone".tr(),
                  controller: phoneController,
                  keyboardType: TextInputType.phone,
                  validator: Validators.validatePhone,
                ),

                SizedBox(height: 20.h),

                /// Email
                CustomTextField(
                  hint: "email".tr(),
                  controller: emailController,
                  keyboardType: TextInputType.emailAddress,
                  validator: Validators.validateEmail,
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
                      validator: Validators.validatePassword,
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

                const PasswordRules(),

                SizedBox(height: 30.h),

                /// Create Account Button
                PrimaryButton(
                  text: "create_account".tr(),
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      context.read<SignUpCubit>().signUp();
                    }
                  },
                ),

                SizedBox(height: 20.h),

                const SignUpFooter(),

              ],
            ),
          ),
        ),
      ),
    );
  }
}