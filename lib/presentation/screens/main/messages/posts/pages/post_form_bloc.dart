import 'dart:async';

import 'package:injectable/injectable.dart';
import 'package:stx_flutter_form_bloc/stx_flutter_form_bloc.dart';

import 'package:flutter_guidelines/domain/models/index.dart';
import 'package:flutter_guidelines/domain/repositories/index.dart';
import 'package:flutter_guidelines/presentation/utils/index.dart';

@injectable
class PostFormBloc(
  @factoryParam final Post? initial,
  final PostsRepository _postsRepository,
) extends FormBloc<Post, String> {
  static const descriptionMaxLength = 500;

  late final TextFieldBloc name;
  late final TextFieldBloc description;
  late final BooleanFieldBloc isExclusive;

  this : super(customSubmit: false, isEditing: initial != null) {
    name = TextFieldBloc(
      initialValue: initial?.name ?? '',
      required: true,
    );

    description = TextFieldBloc(
      initialValue: initial?.description ?? '',
      customValidators: {FieldValidators.maxLength(descriptionMaxLength)},
    );

    isExclusive = BooleanFieldBloc(
      initialValue: initial?.isExclusive ?? false,
    );

    addFields([
      name,
      description,
      isExclusive,
    ]);
  }

  @override
  FutureOr<void> onSubmit() async {
    final payload = (initial ?? const Post()).copyWith(
      name: name.value ?? '',
      description: description.value ?? '',
      isExclusive: isExclusive.value ?? false,
    );

    final response = isCreating
        ? await _postsRepository.createPost(payload)
        : await _postsRepository.updatePost(payload);

    emitSuccess(response);
  }
}
