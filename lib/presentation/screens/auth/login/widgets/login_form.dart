import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import 'package:ui_kit/ui_kit.dart';

import 'package:flutter_guidelines/presentation/widgets/index.dart';

import '../login_form_bloc.dart';

class const LoginForm({super.key}) extends StatefulWidget {
  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState() extends State<LoginForm> {
  final _passwordFocusNode = FocusNode();

  @override
  void dispose() {
    _passwordFocusNode.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final formBloc = context.read<LoginFormBloc>();

    return AutofillGroup(
      child: Column(
        mainAxisSize: .min,
        crossAxisAlignment: .stretch,
        spacing: AppSpacing.lg,
        children: [
          TextInputFormField(
            key: const Key('username'),
            fieldBloc: formBloc.username,
            label: 'Username',
            hintText: 'Enter your username',
            autofillHints: const [AutofillHints.username],
            nextFieldFocusNode: _passwordFocusNode,
          ),
          TextInputFormField(
            key: const Key('password'),
            fieldBloc: formBloc.password,
            label: 'Password',
            hintText: 'At least 6 characters',
            isObscureText: true,
            autofillHints: const [AutofillHints.password],
            fieldFocusNode: _passwordFocusNode,
            onSubmit: formBloc.submit,
          ),
          const SizedBox(height: AppSpacing.xs),
          FormSubmitButton(formBloc: formBloc, label: 'Sign in'),
        ],
      ),
    );
  }
}
