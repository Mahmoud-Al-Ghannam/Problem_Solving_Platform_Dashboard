import 'package:flutter/material.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'package:problem_solving_dashboard/helper_methods.dart';
import 'package:problem_solving_dashboard/models/auth/login_response_model.dart';
import 'package:problem_solving_dashboard/services/in_memory_service.dart';
import 'package:problem_solving_dashboard/services/local_storage_service.dart';
import 'package:problem_solving_dashboard/ui/widgets/custom_error_widget.dart';
import 'package:problem_solving_dashboard/view_models/auth_token_view_model.dart';
import 'package:problem_solving_dashboard/view_models/user/login_view_model.dart';
import 'package:provider/provider.dart';
import '../../widgets/input_widgets/custom_button_widget.dart';
import '../../widgets/input_widgets/custom_text_field_widget.dart';
import '../home_view.dart';

class LoginView extends StatefulWidget {
  static const String id = "LoginView";

  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  late final LoginViewModel readLoginViewModel;
  late LoginViewModel watchLoginViewModel;
  late final AuthTokenViewModel readAuthTokenViewModel;
  late InMemoryService inMemoryService;

  @override
  void initState() {
    super.initState();
    readLoginViewModel = context.read<LoginViewModel>();
    readAuthTokenViewModel = context.read<AuthTokenViewModel>();
    inMemoryService = context.read<InMemoryService>();
  }

  @override
  Widget build(BuildContext context) {
    watchLoginViewModel = context.watch<LoginViewModel>();

    return Scaffold(
      body: watchLoginViewModel.error != null
          ? CustomErrorWidget(
              title: "Failed Login",
              content: watchLoginViewModel.error!,
              onRetryTap: () {
                readLoginViewModel.login(
                  _usernameController.text,
                  _passwordController.text,
                );
              },
              onCancelTap: () {
                readLoginViewModel.resetError();
              },
            )
          : _buildBody(),
    );
  }

  Widget _buildBody() {
    return ModalProgressHUD(
      inAsyncCall: watchLoginViewModel.isLoading,
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Center(
          child: SizedBox(
            width: 400,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  'Login',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 30),
                CustomTextFieldWidget(
                  controller: _usernameController,
                  label: 'Username',
                  hint: "Enter a username",
                  prefixIcon: Icons.account_circle_outlined,
                ),
                const SizedBox(height: 20),
                CustomTextFieldWidget(
                  controller: _passwordController,
                  obscure: true,
                  label: 'Password',
                  hint: "Enter a password",
                  prefixIcon: Icons.password,
                ),
                const SizedBox(height: 20),
                CustomButtonWidget(
                  width: double.infinity,
                  onTap: () => _onTabLoginButton(context),
                  text: 'Login',
                ),
                const SizedBox(height: 15),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _onTabLoginButton(BuildContext context) async {
    await readLoginViewModel.login(
      _usernameController.text,
      _passwordController.text,
    );

    if (readLoginViewModel.loginResponseModel != null &&
        readLoginViewModel.error == null) {
      readAuthTokenViewModel.putToken(
        readLoginViewModel.loginResponseModel!.token,
      );

      inMemoryService.putToken(readLoginViewModel.loginResponseModel!.token);
      inMemoryService.putUsername(_usernameController.text);
      inMemoryService.putPassword(_passwordController.text);
      Navigator.of(context).pushNamed(HomeView.id);
    }
  }
}
