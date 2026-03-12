import 'package:bookai/core/components/app_images.dart';
import 'package:bookai/core/functions/navigtion.dart';
import 'package:bookai/core/functions/validations.dart';
import 'package:bookai/core/routes/routes.dart';
import 'package:bookai/core/style/colors.dart';
import 'package:bookai/core/style/text_style.dart';
import 'package:bookai/core/widgets/custom_svg_picture.dart';
import 'package:bookai/core/widgets/custom_text_form_feild.dart';
import 'package:bookai/core/widgets/dialogs.dart';
import 'package:bookai/core/widgets/main_button.dart';
import 'package:bookai/core/widgets/my_body_view.dart';
import 'package:bookai/core/widgets/password_text_form_feild.dart';
import 'package:bookai/feature/auth/presentation/cubit/auth_cubit.dart';
import 'package:bookai/feature/auth/presentation/cubit/auth_state.dart';
import 'package:bookai/feature/auth/presentation/widgets/social_login_bottons.dart';
import 'package:bookai/main/main_app_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AuthCubit(),
      child: Scaffold(
        appBar: AppBar(
          centerTitle: false,
          automaticallyImplyLeading: false,
          title: GestureDetector(
            onTap: () => pop(context),
            child: CustomSvgPicture(path: AppImages.back),
          ),
        ),
        body: _loginBody(),
        bottomNavigationBar: Padding(
          padding: const EdgeInsets.fromLTRB(22, 5, 22, 22),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Don\'t have an account?', style: TextStyles.caption1),
              Gap(5),
              GestureDetector(
                onTap: () {},
                child: Text(
                  'Register',
                  style: TextStyles.caption1.copyWith(
                    color: AppColors.primaryColor,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _loginBody() {
    return BlocConsumer<AuthCubit, AuthState>(
      listener: (context, state) {
        if (state is AuthSuccessState) {
          pop(context);
          pushToBase(context, Routes.maain);
        } else if (state is AuthErrorState) {
          pop(context);
          showErrorDialog(context, state.message);
        } else if (state is AuthLoadingState) {
          showLoadingDialog(context);
        }
      },
      builder: (context, state) {
        var cubit = context.read<AuthCubit>();
        return MyBodyView(
          child: Form(
            key: cubit.formKey,
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Text(
                    'Welcome back! Glad to see you, Again!',
                    style: TextStyles.headline,
                  ),
                  Gap(32),
                  CustomTextFormFeild(
                    controller: cubit.emailController,
                    hintText: 'Enter your email',
                    keyboardType: TextInputType.emailAddress,
                    validator: (value) {
                      if (value!.isEmpty) {
                        return 'Please enter your email';
                      } else if (!isEmailValid(value)) {
                        return 'Please enter a valid email';
                      }
                      return null;
                    },
                  ),
                  Gap(15),
                  PasswordTextFormFeild(
                    controller: cubit.passwordController,
                    hintText: 'Enter your password',
                  ),
                  Gap(15),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      GestureDetector(
                        onTap: () {},
                        child: Text(
                          'Forgot Password?',
                          style: TextStyles.caption1.copyWith(
                            color: AppColors.darkGreyColor,
                          ),
                        ),
                      ),
                    ],
                  ),
                  Gap(30),
                  MainButton(
                    text: 'Login',
                    onPressed: () {
                      if (cubit.formKey.currentState!.validate()) {
                        cubit.login();
                      }
                    },
                  ),
                  Gap(35),
                  SocialLoginButtons(),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
