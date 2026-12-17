import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import 'package:ui_kit/ui_kit.dart';

import 'package:flutter_guidelines/core/index.dart';
import 'package:flutter_guidelines/domain/models/index.dart';
import 'package:flutter_guidelines/presentation/router/index.dart';
import 'package:flutter_guidelines/presentation/widgets/index.dart';

import 'posts_bloc.dart';

@RoutePage()
class const PostsScreen({super.key})
    extends StatelessWidget
    implements AutoRouteWrapper {
  @override
  Widget wrappedRoute(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<PostsBloc>()..lazyLoad(),
      child: this,
    );
  }

  void _openForm(BuildContext context, {Post? post}) {
    final postsBloc = context.read<PostsBloc>();

    unawaited(
      context.pushRoute(
        PostFormRoute(
          post: post,
          onSuccess: (post, isEditing) {
            if (isEditing) {
              postsBloc.editItem(post);
            } else {
              postsBloc.addItem(post);
            }
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final postsBloc = context.read<PostsBloc>();

    return Stack(
      children: [
        RefreshIndicator(
          onRefresh: postsBloc.loadAsyncFuture,
          child: CustomScrollView(
            slivers: [
              BlocBuilder<PostsBloc, PostsState>(
                builder: (context, state) {
                  return switch (state.status) {
                    .initial || .loading => const SliverFillRemaining(
                      child: Center(child: AppCircularProgressIndicator()),
                    ),
                    .success => SliverPadding(
                      padding: AppInsets.page.copyWith(
                        bottom: AppSpacing.xl5 * 2,
                      ),
                      sliver: SliverList.separated(
                        itemCount: state.data.length,
                        separatorBuilder: (_, _) =>
                            const SizedBox(height: AppSpacing.sm),
                        itemBuilder: (context, index) {
                          final post = state.data[index];

                          return AppListItem(
                            leading: AppAvatar(name: post.name),
                            title: post.name,
                            subtitle: 'Post #${post.id}',
                            trailing: const Icon(AppIcons.edit),
                            onPressed: () => _openForm(context, post: post),
                          );
                        },
                      ),
                    ),
                    .failure => SliverFillRemaining(
                      child: ErrorView(onRetry: postsBloc.load),
                    ),
                  };
                },
              ),
            ],
          ),
        ),
        Positioned(
          left: AppSpacing.none,
          right: AppSpacing.none,
          bottom: AppSpacing.xl2,
          child: Center(
            child: AppButton.primary(
              label: 'New post',
              leading: const Icon(AppIcons.add),
              surface: .glass,
              size: .lg,
              onPressed: () => _openForm(context),
            ),
          ),
        ),
      ],
    );
  }
}
