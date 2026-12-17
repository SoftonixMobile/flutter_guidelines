import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import 'package:ui_kit/ui_kit.dart';

import 'package:flutter_guidelines/presentation/blocs/index.dart';

Future<void> showSignOutDialog(BuildContext context) {
  final sessionBloc = context.read<SessionBloc>();

  return showAppDialog<void>(
    context: context,
    routeName: 'SignOutDialog',
    builder: (_) => AppDialog(
      type: .destructive,
      icon: AppIcons.logout,
      title: 'Sign out?',
      message: 'You will need to sign in again to use the app.',
      actions: [
        AppDialogAction(
          label: 'Sign out',
          onPressed: () => sessionBloc.add(const SessionEvent.signOut()),
        ),
        const AppDialogAction.cancel(),
      ],
    ),
  );
}
