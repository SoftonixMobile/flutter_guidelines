import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import 'package:ui_kit/ui_kit.dart';

import 'package:flutter_guidelines/core/index.dart';
import 'package:flutter_guidelines/presentation/router/index.dart';
import 'package:flutter_guidelines/presentation/theme/index.dart';
import 'package:flutter_guidelines/presentation/widgets/index.dart';

import 'login_form_bloc.dart';
import 'widgets/index.dart';

@RoutePage()
class const LoginScreen({super.key})
    extends StatelessWidget
    implements AutoRouteWrapper {
  static const _maxContentWidth = 480.0;

  @override
  Widget wrappedRoute(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<LoginFormBloc>(),
      child: this,
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    final (colors, typography, shadows) = (
      theme.colorsTheme,
      theme.typographyTheme,
      theme.shadowsTheme,
    );

    return CustomFormBlocListener<LoginFormBloc, bool>(
      child: Scaffold(
        backgroundColor: colors.background,
        body: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: AppInsets.page,
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: _maxContentWidth),
                child: Column(
                  mainAxisSize: .min,
                  crossAxisAlignment: .stretch,
                  children: [
                    Assets.images.logo.image(height: AppSpacing.xl4),
                    const SizedBox(height: AppSpacing.xl3),
                    Container(
                      padding: const .all(AppSpacing.xl2),
                      decoration: BoxDecoration(
                        color: colors.surface,
                        borderRadius: const .all(.circular(AppRadius.xl)),
                        boxShadow: shadows.lg,
                      ),
                      child: const LoginForm(),
                    ),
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
