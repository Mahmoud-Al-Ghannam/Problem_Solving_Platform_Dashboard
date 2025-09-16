import 'package:flutter/material.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'package:problem_solving_dashboard/services/user_api_service.dart';
import 'package:problem_solving_dashboard/ui/widgets/custom_error_widget.dart';
import 'package:problem_solving_dashboard/ui/widgets/input_widgets/custom_button_widget.dart';
import 'package:problem_solving_dashboard/ui/widgets/input_widgets/custom_text_field_widget.dart';
import 'package:problem_solving_dashboard/view_models/user/change_password_view_model.dart';
import 'package:provider/provider.dart';

import '../custom_card.dart';

class ChangePasswordWidget extends StatefulWidget {
  const ChangePasswordWidget({super.key});

  @override
  State<ChangePasswordWidget> createState() => _ChangePasswordWidgetState();
}

class _ChangePasswordWidgetState extends State<ChangePasswordWidget> {
  late ChangePasswordViewModel readChangePasswordViewModel,
      watchChangePasswordViewModel;
  late TextEditingController _oldPasswordController, _newPasswordController;
  String oldPassword = "", newPassword = "";

  @override
  void initState() {
    super.initState();
    readChangePasswordViewModel = context.read<ChangePasswordViewModel>();
  }

  @override
  Widget build(BuildContext context) {
    watchChangePasswordViewModel = context.watch<ChangePasswordViewModel>();

    oldPassword = watchChangePasswordViewModel.state.oldPassword;
    newPassword = watchChangePasswordViewModel.state.newPassword;
    _oldPasswordController = TextEditingController(text: oldPassword);
    _newPasswordController = TextEditingController(text: newPassword);

    if (watchChangePasswordViewModel.state.error != null) {
      return SizedBox(
        width: 300,
        child: CustomErrorWidget(
          title: "Failed change password",
          content: watchChangePasswordViewModel.state.error.toString(),
          onRetryTap: () {
            readChangePasswordViewModel.changePassword(oldPassword, newPassword);
          },
          onCancelTap: () {
            readChangePasswordViewModel.resetError();
          },
        ),
      );
    }

    return IntrinsicHeight(
      child: ModalProgressHUD(
        inAsyncCall: watchChangePasswordViewModel.state.isLoading,
        child: CustomCard(
          title: "Change Password",
          child: Column(
            children: [
              CustomTextFieldWidget(
                label: "Old Password",
                controller: _oldPasswordController,
                onUnfocus: (value) {
                  readChangePasswordViewModel.changeState(oldPassword: value);
                },
              ),
              SizedBox(
                height: 8,
              ),
              CustomTextFieldWidget(
                label: "New Password",
                controller: _newPasswordController,
                onUnfocus: (value) {
                  readChangePasswordViewModel.changeState(newPassword: value);
                },
              ),
              SizedBox(
                height: 8,
              ),
              CustomButtonWidget(
                text: "Change Password",
                onTap: () {
                  readChangePasswordViewModel.changePassword(
                      oldPassword, newPassword);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
