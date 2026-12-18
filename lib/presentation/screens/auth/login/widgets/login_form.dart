import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import 'package:ui_kit/ui_kit.dart';

import 'package:ui_kit_form_bloc/ui_kit_form_bloc.dart';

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
        children: [
          TextInputFormField(
            key: const Key('username'),
            fieldBloc: formBloc.username,
            labelText: 'Username',
            hintText: 'Enter your username',
            autofillHints: const [AutofillHints.username],
            nextFocusNode: _passwordFocusNode,
          ),
          const SizedBox(height: AppSpacing.stack),
          TextInputFormField(
            key: const Key('password'),
            fieldBloc: formBloc.password,
            labelText: 'Password',
            hintText: 'At least 6 characters',
            obscureText: true,
            autofillHints: const [AutofillHints.password],
            focusNode: _passwordFocusNode,
            onSubmitted: (_) => formBloc.submit(),
          ),
          const SizedBox(height: AppSpacing.section),
          FormSubmitButton(formBloc: formBloc, label: 'Sign in'),
        ],
      ),
    );
  }
}
