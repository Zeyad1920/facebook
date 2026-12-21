import 'package:assignment_facebook/core/routing/app_routes.dart';
import 'package:assignment_facebook/core/styles/app_asset.dart';
import 'package:assignment_facebook/core/styles/app_color.dart';
import 'package:assignment_facebook/core/styles/app_textStyle.dart';
import 'package:assignment_facebook/core/widgets/custom_text_field_widget.dart';
import 'package:assignment_facebook/core/widgets/outline_button_widget.dart';
import 'package:assignment_facebook/core/widgets/primary_button_widget.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool isPasswordHidden = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                children: [
                  const SizedBox(height: 50),
                  Image.asset(AppAsset.facebook, height: 70),
                  const SizedBox(height: 50),
                  const CustomTextField(
                    hintText: 'Mobile Number or Email Address',
                    keyboardType: TextInputType.emailAddress,
                  ),
                  const SizedBox(height: 15),
                  CustomTextField(
                    hintText: 'Password',
                    obscureText: isPasswordHidden,
                    suffixIcon: IconButton(
                      icon: Icon(
                        isPasswordHidden
                            ? Icons.visibility_off
                            : Icons.visibility,
                        color: Colors.grey,
                      ),
                      onPressed: () {
                        setState(() {
                          isPasswordHidden = !isPasswordHidden;
                        });
                      },
                    ),
                  ),
                  const SizedBox(height: 20),
                  PrimaryButtonWidget(
                    text: 'Login',
                    color: AppColors.blueColor,
                    textColor: Colors.white,
                    onPressed: () {
                      context.go('/homeScreen'); 
                    },
                  ),
                  const SizedBox(height: 15),
                  TextButton(
                    onPressed: () {},
                    child: Text(
                      'Forgotten password?',
                      style: AppTextStyle.bodyLarge,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 200),

              OutlineButtonWidget(text: 'create Account', onPressed: () {}),
              const SizedBox(height: 15),
              Image.asset(AppAsset.meta, height: 40),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
