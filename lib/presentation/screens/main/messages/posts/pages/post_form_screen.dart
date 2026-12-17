import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import 'package:ui_kit/ui_kit.dart';

import 'package:ui_kit_form_bloc/ui_kit_form_bloc.dart';

import 'package:flutter_guidelines/core/index.dart';
import 'package:flutter_guidelines/domain/models/index.dart';
import 'package:flutter_guidelines/presentation/router/index.dart';

import 'post_form_bloc.dart';

@RoutePage()
class const PostFormScreen({
  super.key,
  final Post? post,
  final void Function(Post, bool)? onSuccess,
}) extends StatelessWidget implements AutoRouteWrapper {
  @override
  Widget wrappedRoute(BuildContext context) {
    final formBloc = getIt<PostFormBloc>(param1: post);

    return BlocProvider(
      create: (context) => formBloc,
      child: this,
    );
  }

  @override
  Widget build(BuildContext context) {
    final formBloc = context.read<PostFormBloc>();
    final isEditing = formBloc.isEditing;

    return CustomFormBlocListener<PostFormBloc, Post>(
      formBloc: formBloc,
      onSuccess: (_, state) {
        onSuccess?.call(state.response!, isEditing);

        context.showToast(
          title: isEditing ? 'Post updated' : 'Post created',
          type: .success,
        );
        unawaited(context.maybePop());
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(isEditing ? 'Edit post' : 'New post'),
        ),
        body: SafeArea(
          child: Padding(
            padding: AppInsets.page,
            child: Column(
              crossAxisAlignment: .stretch,
              children: [
                TextInputFormField(
                  fieldBloc: formBloc.name,
                  labelText: 'Name',
                  hintText: 'What is this post about?',
                  onSubmitted: (_) => formBloc.submit(),
                ),
                const Spacer(),
                FormSubmitButton(
                  formBloc: formBloc,
                  label: isEditing ? 'Save' : 'Create',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
