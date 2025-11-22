import 'package:bookingtest/core/custom_widgets/buttons/custom_button.dart';
import 'package:bookingtest/core/custom_widgets/custom_form_field/custom_form_field.dart';
import 'package:bookingtest/core/custom_widgets/validation/validation_helper.dart';
import 'package:bookingtest/core/enum/cubit_state/cubit_state.dart';
import 'package:bookingtest/core/routes/app_routers_import.dart';
import 'package:bookingtest/core/routes/routes_name.dart';
import 'package:bookingtest/core/theme/app_text_style.dart';
import 'package:bookingtest/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:bookingtest/features/auth/presentation/cubit/auth_states.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LoginScreen extends StatelessWidget {
  final emailController = TextEditingController(text: "khalid@test.com");
  final passwordController = TextEditingController(text: "12345678");

  LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocConsumer<AuthCubit, AuthStates>(
        listenWhen: (previous, current) =>
            previous.loginState != current.loginState,
        buildWhen: (previous, current) =>
            previous.loginState != current.loginState,
        listener: (context, state) {
          if (state.loginState == CubitState.success) {
            final user = state.user!;
            if (user.role == "business") {
              Navigator.pushReplacementNamed(context, '/businessDashboard');
            } else {
              Navigator.pushReplacementNamed(
                context,
                RoutesName.customerHomeScreen,
              );
            }
          }

          if (state.loginState == CubitState.failure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.errorMessage ?? "Login error")),
            );
          }
        },
        builder: (context, state) {
          return AbsorbPointer(
            absorbing: state.loginState == CubitState.loading,
            child: Padding(
              padding: EdgeInsets.all(20.w),
              child: Column(
                // mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  50.verticalSpace,
                  Text(
                    "Log In to Your Account",
                    style: AppTextStyle.text18SSecond(context),
                  ),
                  50.verticalSpace,

                  CustomFormField(
                    controller: emailController,
                    keyboardType: TextInputType.emailAddress,
                    validator: (value) =>
                        ValidationHelper().validateEmail(value),
                    hintText: "Email",
                  ),
                  20.verticalSpace,
                  CustomFormField(
                    controller: passwordController,
                    hintText: "Password",
                    isPassword: true,
                  ),

                  20.verticalSpace,

                  CustomButton(
                    text: "Log In",
                    cubitState: state.loginState,
                    onPressed: () {
                      final email = emailController.text.trim();
                      final password = passwordController.text.trim();
                      context.read<AuthCubit>().login(email, password);
                    },
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
