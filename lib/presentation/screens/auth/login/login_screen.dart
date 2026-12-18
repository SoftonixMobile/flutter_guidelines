import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import 'package:ui_kit/ui_kit.dart';

import 'package:ui_kit_form_bloc/ui_kit_form_bloc.dart';

import 'package:flutter_guidelines/core/index.dart';
import 'package:flutter_guidelines/presentation/router/index.dart';
import 'package:flutter_guidelines/presentation/theme/index.dart';

import 'login_form_bloc.dart';
import 'widgets/index.dart';

@RoutePage()
class const LoginScreen({super.key})
    extends StatelessWidget
    implements AutoRouteWrapper {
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
    const maxContentWidth = 480.0;
    const logoHeight = 40.0;

    return CustomFormBlocListener<LoginFormBloc, bool>(
      child: Scaffold(
        backgroundColor: colors.background,
        body: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: AppInsets.page,
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: maxContentWidth),
                child: Column(
                  mainAxisSize: .min,
                  crossAxisAlignment: .stretch,
                  children: [
                    Assets.images.logo.image(height: logoHeight),
                    const SizedBox(height: AppSpacing.section),
                    Container(
                      padding: AppInsets.panel,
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
