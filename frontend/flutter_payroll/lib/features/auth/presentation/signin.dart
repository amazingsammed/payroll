
import 'package:eakac_payroll_flutter/shared/extensions/buttons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../../shared/constant/colors.dart';
import '../../../shared/routes/app_routes.dart';
import '../../../shared/ui/snackbars.dart';
import '../../../shared/widgets/button_c.dart';
import '../../../shared/widgets/ktextfields.dart';
import '../../../shared/widgets/responsive.dart';
import '../controller/authcontroller.dart';

class SignInScreen extends StatelessWidget {
  SignInScreen({
    super.key,
  });

  final _formKey = GlobalKey<FormBuilderState>();
  final FocusNode emailNode = FocusNode();
  final FocusNode passwordNode = FocusNode();
  final FocusNode button = FocusNode();

  Future<void> _handleLogin() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }
    authController.loading.value = true;
    var results = await authController.signIn(
      email: _formKey.currentState?.fields['email']!.value,
      password: _formKey.currentState?.fields['password']!.value,
    );
    authController.loading.value = false;

    if (!results) {
      return showErrorSnackbar(message: "Signin not successful");
    }
    Get.toNamed(Routes.home);
  }

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      emailNode.requestFocus();
    });
    return Scaffold(
      body: ResponsiveLayout(
        desktopWidget: Scaffold(
          body: KeyboardListener(
              autofocus: true,
              focusNode: FocusNode(),
              child: Center(
                  child: AlertDialog(
                content: SizedBox(
                  //height: 320,
                  width: 400,
                  child: Padding(
                    padding: const EdgeInsets.all(25),
                    child: FormBuilder(
                      key: _formKey,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Text(
                            "Sign In",
                            style: TextStyle(
                                fontSize: 25, fontWeight: FontWeight.w900),
                          ),
                          kSizedbox5,
                          const Text(
                            "Enter your credentials to access your account",
                            style: TextStyle(),
                            textAlign: TextAlign.center,
                          ),
                          kSizedbox20,
                          KTextField(
                            label: "Email",
                            id: 'email',
                            showTitle: true,
                            prefixIcon: const Icon(Icons.person),
                            focusNode: emailNode,
                            validator: FormBuilderValidators.compose([
                              FormBuilderValidators.required(
                                  errorText: "Email or userid cannot be empty"),
                            ]),
                            onSubmitted: (value) {
                              passwordNode.requestFocus();
                            },
                          ),
                          kSizedbox20,
                          KTextFieldPassWord(
                            title: "Password",
                            id: 'password',
                            // showTitle: false,
                            prefixIcon: const Icon(Icons.lock),
                            validator: FormBuilderValidators.compose([
                              FormBuilderValidators.required(
                                  errorText: "Password cannot be empty"),
                              FormBuilderValidators.minLength(5,
                                  errorText: "Password must be greater than 10")
                            ]),
                            focusNode: passwordNode,
                            onSubmitted: (value) {
                              button.requestFocus();
                            },
                          ),
                          kSizedbox20,
                          PrimaryButton(
                            onTap: () {
                              // _formKey.currentState?.fields['email']!.didChange("Admin@gmail.com");
                              //  _formKey.currentState?.fields['password']!.didChange("Admin@gmail.com");
                              _formKey.currentState?.fields['email']!
                                  .didChange("admin@gmail.com");
                              _formKey.currentState?.fields['password']!
                                  .didChange("admin@gmail.com");
                            },
                            title: 'fill',
                          ),
                          kSizedbox10,
                          PrimaryButton(
                            focusNode: button,
                            title: "Login",
                            onTap: _handleLogin,
                          ).withLoading(loading: authController.loading),
                        ],
                      ),
                    ),
                  ),
                ),
              ))),
        ),
        mobileWidget: Scaffold(
          body: Center(
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 20),
              child: FormBuilder(
                key: _formKey,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                      "Sign In",
                      style:
                          TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
                    ),
                    kSizedbox5,
                    const Text(
                      "Enter your credentials to access your account",
                      textAlign: TextAlign.center,
                    ),
                    kSizedbox30,
                    KTextField(
                      label: "Email",
                      id: 'email',
                      showTitle: false,
                      prefixIcon: const Icon(Icons.person),
                      focusNode: emailNode,
                      onSubmitted: (value) {
                        passwordNode.requestFocus();
                      },
                    ),
                    kSizedbox20,
                    KTextFieldPassWord(
                      title: "Password",
                      id: 'password',
                      showTitle: false,
                      prefixIcon: const Icon(Icons.lock),
                      focusNode: passwordNode,
                      onSubmitted: (value) {
                        button.requestFocus();
                      },
                    ),
                    kSizedbox20,
                    PrimaryButton(
                            focusNode: button,
                            title: "Login",
                            onTap: _handleLogin)
                        .withLoading(loading: authController.loading)
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
