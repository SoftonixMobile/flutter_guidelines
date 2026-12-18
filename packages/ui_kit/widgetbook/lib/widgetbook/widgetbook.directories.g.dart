// dart format width=80
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_import, prefer_relative_imports, directives_ordering

// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AppGenerator
// **************************************************************************

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:ui_kit_widgetbook/widgetbook/use_cases/app_avatar.dart'
    as _ui_kit_widgetbook_widgetbook_use_cases_app_avatar;
import 'package:ui_kit_widgetbook/widgetbook/use_cases/app_badge.dart'
    as _ui_kit_widgetbook_widgetbook_use_cases_app_badge;
import 'package:ui_kit_widgetbook/widgetbook/use_cases/app_bottom_navigation_bar.dart'
    as _ui_kit_widgetbook_widgetbook_use_cases_app_bottom_navigation_bar;
import 'package:ui_kit_widgetbook/widgetbook/use_cases/app_bottom_sheet.dart'
    as _ui_kit_widgetbook_widgetbook_use_cases_app_bottom_sheet;
import 'package:ui_kit_widgetbook/widgetbook/use_cases/app_button.dart'
    as _ui_kit_widgetbook_widgetbook_use_cases_app_button;
import 'package:ui_kit_widgetbook/widgetbook/use_cases/app_card.dart'
    as _ui_kit_widgetbook_widgetbook_use_cases_app_card;
import 'package:ui_kit_widgetbook/widgetbook/use_cases/app_circular_progress_indicator.dart'
    as _ui_kit_widgetbook_widgetbook_use_cases_app_circular_progress_indicator;
import 'package:ui_kit_widgetbook/widgetbook/use_cases/app_dialog.dart'
    as _ui_kit_widgetbook_widgetbook_use_cases_app_dialog;
import 'package:ui_kit_widgetbook/widgetbook/use_cases/app_dropdown.dart'
    as _ui_kit_widgetbook_widgetbook_use_cases_app_dropdown;
import 'package:ui_kit_widgetbook/widgetbook/use_cases/app_field_decorator.dart'
    as _ui_kit_widgetbook_widgetbook_use_cases_app_field_decorator;
import 'package:ui_kit_widgetbook/widgetbook/use_cases/app_icon_tile.dart'
    as _ui_kit_widgetbook_widgetbook_use_cases_app_icon_tile;
import 'package:ui_kit_widgetbook/widgetbook/use_cases/app_list_item.dart'
    as _ui_kit_widgetbook_widgetbook_use_cases_app_list_item;
import 'package:ui_kit_widgetbook/widgetbook/use_cases/app_pressable.dart'
    as _ui_kit_widgetbook_widgetbook_use_cases_app_pressable;
import 'package:ui_kit_widgetbook/widgetbook/use_cases/app_search_input.dart'
    as _ui_kit_widgetbook_widgetbook_use_cases_app_search_input;
import 'package:ui_kit_widgetbook/widgetbook/use_cases/app_tab_bar.dart'
    as _ui_kit_widgetbook_widgetbook_use_cases_app_tab_bar;
import 'package:ui_kit_widgetbook/widgetbook/use_cases/app_text_area.dart'
    as _ui_kit_widgetbook_widgetbook_use_cases_app_text_area;
import 'package:ui_kit_widgetbook/widgetbook/use_cases/app_text_input.dart'
    as _ui_kit_widgetbook_widgetbook_use_cases_app_text_input;
import 'package:ui_kit_widgetbook/widgetbook/use_cases/app_toast.dart'
    as _ui_kit_widgetbook_widgetbook_use_cases_app_toast;
import 'package:ui_kit_widgetbook/widgetbook/use_cases/colors.dart'
    as _ui_kit_widgetbook_widgetbook_use_cases_colors;
import 'package:ui_kit_widgetbook/widgetbook/use_cases/effects.dart'
    as _ui_kit_widgetbook_widgetbook_use_cases_effects;
import 'package:ui_kit_widgetbook/widgetbook/use_cases/icons.dart'
    as _ui_kit_widgetbook_widgetbook_use_cases_icons;
import 'package:ui_kit_widgetbook/widgetbook/use_cases/layout.dart'
    as _ui_kit_widgetbook_widgetbook_use_cases_layout;
import 'package:ui_kit_widgetbook/widgetbook/use_cases/motion.dart'
    as _ui_kit_widgetbook_widgetbook_use_cases_motion;
import 'package:ui_kit_widgetbook/widgetbook/use_cases/selection_controls.dart'
    as _ui_kit_widgetbook_widgetbook_use_cases_selection_controls;
import 'package:ui_kit_widgetbook/widgetbook/use_cases/typography.dart'
    as _ui_kit_widgetbook_widgetbook_use_cases_typography;
import 'package:widgetbook/widgetbook.dart' as _widgetbook;

final directories = <_widgetbook.WidgetbookNode>[
  _widgetbook.WidgetbookCategory(
    name: 'Foundations',
    children: [
      _widgetbook.WidgetbookFolder(
        name: 'Theme',
        children: [
          _widgetbook.WidgetbookComponent(
            name: 'AppColorsTheme',
            useCases: [
              _widgetbook.WidgetbookUseCase(
                name: 'Theme colors',
                builder: _ui_kit_widgetbook_widgetbook_use_cases_colors
                    .buildThemeColors,
              ),
            ],
          ),
          _widgetbook.WidgetbookComponent(
            name: 'AppGradientsTheme',
            useCases: [
              _widgetbook.WidgetbookUseCase(
                name: 'Glass',
                builder: _ui_kit_widgetbook_widgetbook_use_cases_effects
                    .buildGradients,
              ),
            ],
          ),
          _widgetbook.WidgetbookComponent(
            name: 'AppShadowsTheme',
            useCases: [
              _widgetbook.WidgetbookUseCase(
                name: 'Elevations',
                builder: _ui_kit_widgetbook_widgetbook_use_cases_effects
                    .buildShadows,
              ),
            ],
          ),
          _widgetbook.WidgetbookComponent(
            name: 'AppTypographyTheme',
            useCases: [
              _widgetbook.WidgetbookUseCase(
                name: 'Playground',
                builder: _ui_kit_widgetbook_widgetbook_use_cases_typography
                    .buildTypographyPlayground,
              ),
              _widgetbook.WidgetbookUseCase(
                name: 'Scale',
                builder: _ui_kit_widgetbook_widgetbook_use_cases_typography
                    .buildTypographyScale,
              ),
            ],
          ),
        ],
      ),
      _widgetbook.WidgetbookFolder(
        name: 'Tokens',
        children: [
          _widgetbook.WidgetbookComponent(
            name: 'AppBorderWidth',
            useCases: [
              _widgetbook.WidgetbookUseCase(
                name: 'Scale',
                builder: _ui_kit_widgetbook_widgetbook_use_cases_layout
                    .buildBorderWidth,
              ),
            ],
          ),
          _widgetbook.WidgetbookComponent(
            name: 'AppColors',
            useCases: [
              _widgetbook.WidgetbookUseCase(
                name: 'Palette',
                builder:
                    _ui_kit_widgetbook_widgetbook_use_cases_colors.buildPalette,
              ),
            ],
          ),
          _widgetbook.WidgetbookComponent(
            name: 'AppCurves',
            useCases: [
              _widgetbook.WidgetbookUseCase(
                name: 'Curves & durations',
                builder:
                    _ui_kit_widgetbook_widgetbook_use_cases_motion.buildMotion,
              ),
            ],
          ),
          _widgetbook.WidgetbookComponent(
            name: 'AppIconSize',
            useCases: [
              _widgetbook.WidgetbookUseCase(
                name: 'Scale',
                builder: _ui_kit_widgetbook_widgetbook_use_cases_layout
                    .buildIconSize,
              ),
            ],
          ),
          _widgetbook.WidgetbookComponent(
            name: 'AppIcons',
            useCases: [
              _widgetbook.WidgetbookUseCase(
                name: 'All icons',
                builder:
                    _ui_kit_widgetbook_widgetbook_use_cases_icons.buildIcons,
              ),
            ],
          ),
          _widgetbook.WidgetbookComponent(
            name: 'AppInsets',
            useCases: [
              _widgetbook.WidgetbookUseCase(
                name: 'Insets',
                builder:
                    _ui_kit_widgetbook_widgetbook_use_cases_layout.buildInsets,
              ),
            ],
          ),
          _widgetbook.WidgetbookComponent(
            name: 'AppRadius',
            useCases: [
              _widgetbook.WidgetbookUseCase(
                name: 'Scale',
                builder:
                    _ui_kit_widgetbook_widgetbook_use_cases_layout.buildRadius,
              ),
            ],
          ),
          _widgetbook.WidgetbookComponent(
            name: 'AppSpacing',
            useCases: [
              _widgetbook.WidgetbookUseCase(
                name: 'Roles',
                builder:
                    _ui_kit_widgetbook_widgetbook_use_cases_layout.buildSpacing,
              ),
            ],
          ),
        ],
      ),
    ],
  ),
  _widgetbook.WidgetbookFolder(
    name: 'widgets',
    children: [
      _widgetbook.WidgetbookFolder(
        name: 'avatars',
        children: [
          _widgetbook.WidgetbookComponent(
            name: 'AppAvatar',
            useCases: [
              _widgetbook.WidgetbookUseCase(
                name: 'Playground',
                builder: _ui_kit_widgetbook_widgetbook_use_cases_app_avatar
                    .buildAppAvatarPlayground,
              ),
              _widgetbook.WidgetbookUseCase(
                name: 'States',
                builder: _ui_kit_widgetbook_widgetbook_use_cases_app_avatar
                    .buildAppAvatarStates,
              ),
            ],
          ),
        ],
      ),
      _widgetbook.WidgetbookFolder(
        name: 'badges',
        children: [
          _widgetbook.WidgetbookComponent(
            name: 'AppBadge',
            useCases: [
              _widgetbook.WidgetbookUseCase(
                name: 'Playground',
                builder: _ui_kit_widgetbook_widgetbook_use_cases_app_badge
                    .buildAppBadgePlayground,
              ),
              _widgetbook.WidgetbookUseCase(
                name: 'States',
                builder: _ui_kit_widgetbook_widgetbook_use_cases_app_badge
                    .buildAppBadgeStates,
              ),
            ],
          ),
        ],
      ),
      _widgetbook.WidgetbookFolder(
        name: 'buttons',
        children: [
          _widgetbook.WidgetbookComponent(
            name: 'AppButton',
            useCases: [
              _widgetbook.WidgetbookUseCase(
                name: 'Playground',
                builder: _ui_kit_widgetbook_widgetbook_use_cases_app_button
                    .buildAppButtonPlayground,
              ),
              _widgetbook.WidgetbookUseCase(
                name: 'States',
                builder: _ui_kit_widgetbook_widgetbook_use_cases_app_button
                    .buildAppButtonStates,
              ),
            ],
          ),
          _widgetbook.WidgetbookComponent(
            name: 'AppPressable',
            useCases: [
              _widgetbook.WidgetbookUseCase(
                name: 'Playground',
                builder: _ui_kit_widgetbook_widgetbook_use_cases_app_pressable
                    .buildAppPressablePlayground,
              ),
            ],
          ),
        ],
      ),
      _widgetbook.WidgetbookFolder(
        name: 'cards',
        children: [
          _widgetbook.WidgetbookComponent(
            name: 'AppCard',
            useCases: [
              _widgetbook.WidgetbookUseCase(
                name: 'Playground',
                builder: _ui_kit_widgetbook_widgetbook_use_cases_app_card
                    .buildAppCardPlayground,
              ),
              _widgetbook.WidgetbookUseCase(
                name: 'States',
                builder: _ui_kit_widgetbook_widgetbook_use_cases_app_card
                    .buildAppCardStates,
              ),
            ],
          ),
          _widgetbook.WidgetbookComponent(
            name: 'AppListItem',
            useCases: [
              _widgetbook.WidgetbookUseCase(
                name: 'Playground',
                builder: _ui_kit_widgetbook_widgetbook_use_cases_app_list_item
                    .buildAppListItemPlayground,
              ),
              _widgetbook.WidgetbookUseCase(
                name: 'States',
                builder: _ui_kit_widgetbook_widgetbook_use_cases_app_list_item
                    .buildAppListItemStates,
              ),
            ],
          ),
        ],
      ),
      _widgetbook.WidgetbookFolder(
        name: 'decorators',
        children: [
          _widgetbook.WidgetbookComponent(
            name: 'AppFieldDecorator',
            useCases: [
              _widgetbook.WidgetbookUseCase(
                name: 'Playground',
                builder:
                    _ui_kit_widgetbook_widgetbook_use_cases_app_field_decorator
                        .buildAppFieldDecoratorPlayground,
              ),
              _widgetbook.WidgetbookUseCase(
                name: 'States',
                builder:
                    _ui_kit_widgetbook_widgetbook_use_cases_app_field_decorator
                        .buildAppFieldDecoratorStates,
              ),
            ],
          ),
          _widgetbook.WidgetbookComponent(
            name: 'AppFieldOuterDecorator',
            useCases: [
              _widgetbook.WidgetbookUseCase(
                name: 'Playground',
                builder:
                    _ui_kit_widgetbook_widgetbook_use_cases_app_field_decorator
                        .buildAppFieldOuterDecoratorPlayground,
              ),
              _widgetbook.WidgetbookUseCase(
                name: 'States',
                builder:
                    _ui_kit_widgetbook_widgetbook_use_cases_app_field_decorator
                        .buildAppFieldOuterDecoratorStates,
              ),
            ],
          ),
        ],
      ),
      _widgetbook.WidgetbookFolder(
        name: 'dialogs',
        children: [
          _widgetbook.WidgetbookComponent(
            name: 'AppDialog',
            useCases: [
              _widgetbook.WidgetbookUseCase(
                name: 'Playground',
                builder: _ui_kit_widgetbook_widgetbook_use_cases_app_dialog
                    .buildAppDialogPlayground,
              ),
              _widgetbook.WidgetbookUseCase(
                name: 'States',
                builder: _ui_kit_widgetbook_widgetbook_use_cases_app_dialog
                    .buildAppDialogStates,
              ),
            ],
          ),
        ],
      ),
      _widgetbook.WidgetbookFolder(
        name: 'dropdowns',
        children: [
          _widgetbook.WidgetbookComponent(
            name: 'AppDropdown',
            useCases: [
              _widgetbook.WidgetbookUseCase(
                name: 'Playground',
                builder: _ui_kit_widgetbook_widgetbook_use_cases_app_dropdown
                    .buildAppDropdownPlayground,
              ),
              _widgetbook.WidgetbookUseCase(
                name: 'States',
                builder: _ui_kit_widgetbook_widgetbook_use_cases_app_dropdown
                    .buildAppDropdownStates,
              ),
            ],
          ),
        ],
      ),
      _widgetbook.WidgetbookFolder(
        name: 'icon_tiles',
        children: [
          _widgetbook.WidgetbookComponent(
            name: 'AppIconTile',
            useCases: [
              _widgetbook.WidgetbookUseCase(
                name: 'Playground',
                builder: _ui_kit_widgetbook_widgetbook_use_cases_app_icon_tile
                    .buildAppIconTilePlayground,
              ),
              _widgetbook.WidgetbookUseCase(
                name: 'States',
                builder: _ui_kit_widgetbook_widgetbook_use_cases_app_icon_tile
                    .buildAppIconTileStates,
              ),
            ],
          ),
        ],
      ),
      _widgetbook.WidgetbookFolder(
        name: 'inputs',
        children: [
          _widgetbook.WidgetbookComponent(
            name: 'AppSearchInput',
            useCases: [
              _widgetbook.WidgetbookUseCase(
                name: 'Playground',
                builder:
                    _ui_kit_widgetbook_widgetbook_use_cases_app_search_input
                        .buildAppSearchInputPlayground,
              ),
              _widgetbook.WidgetbookUseCase(
                name: 'States',
                builder:
                    _ui_kit_widgetbook_widgetbook_use_cases_app_search_input
                        .buildAppSearchInputStates,
              ),
            ],
          ),
          _widgetbook.WidgetbookComponent(
            name: 'AppTextArea',
            useCases: [
              _widgetbook.WidgetbookUseCase(
                name: 'Playground',
                builder: _ui_kit_widgetbook_widgetbook_use_cases_app_text_area
                    .buildAppTextAreaPlayground,
              ),
              _widgetbook.WidgetbookUseCase(
                name: 'States',
                builder: _ui_kit_widgetbook_widgetbook_use_cases_app_text_area
                    .buildAppTextAreaStates,
              ),
            ],
          ),
          _widgetbook.WidgetbookComponent(
            name: 'AppTextInput',
            useCases: [
              _widgetbook.WidgetbookUseCase(
                name: 'Playground',
                builder: _ui_kit_widgetbook_widgetbook_use_cases_app_text_input
                    .buildAppTextInputPlayground,
              ),
              _widgetbook.WidgetbookUseCase(
                name: 'States',
                builder: _ui_kit_widgetbook_widgetbook_use_cases_app_text_input
                    .buildAppTextInputStates,
              ),
            ],
          ),
        ],
      ),
      _widgetbook.WidgetbookFolder(
        name: 'navigation',
        children: [
          _widgetbook.WidgetbookComponent(
            name: 'AppBottomNavigationBar',
            useCases: [
              _widgetbook.WidgetbookUseCase(
                name: 'Playground',
                builder:
                    _ui_kit_widgetbook_widgetbook_use_cases_app_bottom_navigation_bar
                        .buildAppBottomNavigationBarPlayground,
              ),
              _widgetbook.WidgetbookUseCase(
                name: 'States',
                builder:
                    _ui_kit_widgetbook_widgetbook_use_cases_app_bottom_navigation_bar
                        .buildAppBottomNavigationBarStates,
              ),
            ],
          ),
          _widgetbook.WidgetbookComponent(
            name: 'AppTabBar',
            useCases: [
              _widgetbook.WidgetbookUseCase(
                name: 'Playground',
                builder: _ui_kit_widgetbook_widgetbook_use_cases_app_tab_bar
                    .buildAppTabBarPlayground,
              ),
              _widgetbook.WidgetbookUseCase(
                name: 'States',
                builder: _ui_kit_widgetbook_widgetbook_use_cases_app_tab_bar
                    .buildAppTabBarStates,
              ),
            ],
          ),
        ],
      ),
      _widgetbook.WidgetbookFolder(
        name: 'progress_indicators',
        children: [
          _widgetbook.WidgetbookComponent(
            name: 'AppCircularProgressIndicator',
            useCases: [
              _widgetbook.WidgetbookUseCase(
                name: 'Playground',
                builder:
                    _ui_kit_widgetbook_widgetbook_use_cases_app_circular_progress_indicator
                        .buildAppCircularProgressIndicatorPlayground,
              ),
              _widgetbook.WidgetbookUseCase(
                name: 'States',
                builder:
                    _ui_kit_widgetbook_widgetbook_use_cases_app_circular_progress_indicator
                        .buildAppCircularProgressIndicatorStates,
              ),
            ],
          ),
        ],
      ),
      _widgetbook.WidgetbookFolder(
        name: 'selection_controls',
        children: [
          _widgetbook.WidgetbookComponent(
            name: 'AppCheckbox',
            useCases: [
              _widgetbook.WidgetbookUseCase(
                name: 'Playground',
                builder:
                    _ui_kit_widgetbook_widgetbook_use_cases_selection_controls
                        .buildAppCheckboxPlayground,
              ),
              _widgetbook.WidgetbookUseCase(
                name: 'States',
                builder:
                    _ui_kit_widgetbook_widgetbook_use_cases_selection_controls
                        .buildAppCheckboxStates,
              ),
            ],
          ),
          _widgetbook.WidgetbookComponent(
            name: 'AppRadio',
            useCases: [
              _widgetbook.WidgetbookUseCase(
                name: 'Playground',
                builder:
                    _ui_kit_widgetbook_widgetbook_use_cases_selection_controls
                        .buildAppRadioPlayground,
              ),
              _widgetbook.WidgetbookUseCase(
                name: 'States',
                builder:
                    _ui_kit_widgetbook_widgetbook_use_cases_selection_controls
                        .buildAppRadioStates,
              ),
            ],
          ),
          _widgetbook.WidgetbookComponent(
            name: 'AppSwitch',
            useCases: [
              _widgetbook.WidgetbookUseCase(
                name: 'Playground',
                builder:
                    _ui_kit_widgetbook_widgetbook_use_cases_selection_controls
                        .buildAppSwitchPlayground,
              ),
              _widgetbook.WidgetbookUseCase(
                name: 'States',
                builder:
                    _ui_kit_widgetbook_widgetbook_use_cases_selection_controls
                        .buildAppSwitchStates,
              ),
            ],
          ),
        ],
      ),
      _widgetbook.WidgetbookFolder(
        name: 'sheets',
        children: [
          _widgetbook.WidgetbookComponent(
            name: 'AppBottomSheet',
            useCases: [
              _widgetbook.WidgetbookUseCase(
                name: 'Playground',
                builder:
                    _ui_kit_widgetbook_widgetbook_use_cases_app_bottom_sheet
                        .buildAppBottomSheetPlayground,
              ),
            ],
          ),
        ],
      ),
      _widgetbook.WidgetbookFolder(
        name: 'toasts',
        children: [
          _widgetbook.WidgetbookComponent(
            name: 'AppToast',
            useCases: [
              _widgetbook.WidgetbookUseCase(
                name: 'Playground',
                builder: _ui_kit_widgetbook_widgetbook_use_cases_app_toast
                    .buildAppToastPlayground,
              ),
              _widgetbook.WidgetbookUseCase(
                name: 'States',
                builder: _ui_kit_widgetbook_widgetbook_use_cases_app_toast
                    .buildAppToastStates,
              ),
            ],
          ),
        ],
      ),
    ],
  ),
];
