import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import 'package:ui_kit/ui_kit.dart';

import 'package:flutter_guidelines/core/index.dart';
import 'package:flutter_guidelines/presentation/router/index.dart';
import 'package:flutter_guidelines/presentation/widgets/index.dart';

import 'dashboard_bloc.dart';
import 'widgets/index.dart';

@RoutePage()
class const DashboardScreen({super.key})
    extends StatelessWidget
    implements AutoRouteWrapper {
  @override
  Widget wrappedRoute(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<DashboardBloc>()..lazyLoad(),
      child: this,
    );
  }

  @override
  Widget build(BuildContext context) {
    final dashboardBloc = context.read<DashboardBloc>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
        actions: const [MenuButton()],
      ),
      body: BlocBuilder<DashboardBloc, DashboardState>(
        builder: (context, state) {
          final DashboardState(:data, :status) = state;

          if (status.isFailure && data.posts.isEmpty) {
            return ErrorView(onRetry: dashboardBloc.load);
          }

          if (!status.isSuccess && data.posts.isEmpty) {
            return const Center(child: AppCircularProgressIndicator());
          }

          return RefreshIndicator(
            onRefresh: dashboardBloc.loadAsyncFuture,
            child: ListView(
              padding: AppInsets.page,
              children: [
                const DashboardGreeting(),
                const SizedBox(height: AppSpacing.section),
                DashboardStats(
                  postCount: data.posts.length,
                  chatCount: data.chats?.length,
                ),
                const SizedBox(height: AppSpacing.section),
                AppButton.primary(
                  label: 'New post',
                  leading: const Icon(AppIcons.add),
                  size: .lg,
                  onPressed: () => context.pushRoute(PostFormRoute()),
                ),
                const SizedBox(height: AppSpacing.section),
                RecentPosts(posts: data.posts),
              ],
            ),
          );
        },
      ),
    );
  }
}
