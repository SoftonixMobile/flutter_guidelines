import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import 'package:ui_kit/ui_kit.dart';

import 'package:flutter_guidelines/presentation/blocs/index.dart';
import 'package:flutter_guidelines/presentation/utils/index.dart';

class const DashboardGreeting({super.key}) extends StatelessWidget {
  String _greeting(DateTime now) => switch (now.hour) {
    < 12 => 'Good morning',
    < 18 => 'Good afternoon',
    _ => 'Good evening',
  };

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    final (colors, typography) = (theme.colorsTheme, theme.typographyTheme);

    final now = DateTime.now();
    final greeting = _greeting(now);

    return Column(
      crossAxisAlignment: .start,
      spacing: AppSpacing.text,
      children: [
        Text(
          DateFormatters.weekdayDate(now),
          style: typography.bodySm.withColor(colors.textSecondary),
        ),
        BlocSelector<UserBloc, UserState, String>(
          selector: (state) => state.data.userName,
          builder: (context, userName) {
            return Text(
              userName.isEmpty ? greeting : '$greeting, $userName',
              style: typography.displaySm.withColor(colors.textPrimary),
            );
          },
        ),
      ],
    );
  }
}
