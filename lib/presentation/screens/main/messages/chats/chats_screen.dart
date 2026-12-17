import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import 'package:ui_kit/ui_kit.dart';

import 'package:flutter_guidelines/core/index.dart';
import 'package:flutter_guidelines/presentation/router/index.dart';
import 'package:flutter_guidelines/presentation/widgets/index.dart';

import 'bloc/chats_bloc.dart';

@RoutePage()
class const ChatsScreen({super.key})
    extends StatelessWidget
    implements AutoRouteWrapper {
  @override
  Widget wrappedRoute(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<ChatsBloc>()..add(const ChatsEvent.load()),
      child: this,
    );
  }

  @override
  Widget build(BuildContext context) {
    final chatsBloc = context.read<ChatsBloc>();

    void load() => chatsBloc.add(const ChatsEvent.load());

    return RefreshIndicator(
      onRefresh: () {
        load();

        return chatsBloc.stream.firstWhere(
          (state) => state.status != .loading,
        );
      },
      child: CustomScrollView(
        slivers: [
          BlocBuilder<ChatsBloc, ChatsState>(
            builder: (context, state) {
              return switch (state.status) {
                .initial || .loading => const SliverFillRemaining(
                  child: Center(child: AppCircularProgressIndicator()),
                ),
                .success => SliverPadding(
                  padding: AppInsets.page,
                  sliver: SliverList.separated(
                    itemCount: state.chats.length,
                    separatorBuilder: (_, _) =>
                        const SizedBox(height: AppSpacing.sm),
                    itemBuilder: (context, index) {
                      final chat = state.chats[index];

                      return AppListItem(
                        leading: AppAvatar(name: chat.name),
                        title: chat.name,
                        subtitle: 'Chat #${chat.id}',
                        onPressed: () => context.pushRoute(
                          ChatDetailsRoute(chat: chat),
                        ),
                      );
                    },
                  ),
                ),
                .failure => SliverFillRemaining(
                  child: ErrorView(
                    message: state.errorMessage,
                    onRetry: load,
                  ),
                ),
              };
            },
          ),
        ],
      ),
    );
  }
}
