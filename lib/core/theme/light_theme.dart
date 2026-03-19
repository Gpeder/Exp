import 'package:flutter/material.dart';
import 'package:gym_quest_app/core/theme/colors.dart';
import 'package:gym_quest_app/core/theme/text.dart';
import 'package:ionicons/ionicons.dart';

final lightTheme = ThemeData(
  useMaterial3: true,
  brightness: Brightness.light,
  scaffoldBackgroundColor: AppColors.lightBackground,
  primaryColor: AppColors.primary,
  dividerColor: AppColors.lightBorder,
  textTheme: AppTypography.lightTextTheme,
  colorScheme: const ColorScheme.light(
    primary: AppColors.primary,
    onPrimary: Colors.white,
    secondary: AppColors.secondary,
    onSecondary: AppColors.lightForeground,
    surface: AppColors.lightCard,
    onSurface: AppColors.lightForeground,
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: AppColors.primary,
      foregroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(6),
      ),
      textStyle: const TextStyle(fontWeight: FontWeight.bold),
    ),
  ),
  appBarTheme: AppBarTheme(
    backgroundColor: AppColors.lightBackground,
    elevation: 0,
    centerTitle: false,
    titleTextStyle: AppTypography.lightTextTheme.titleLarge,
    iconTheme: const IconThemeData(color: AppColors.lightForeground, size: 16),
  ),
  actionIconTheme: ActionIconThemeData(
    backButtonIconBuilder: (context) => const Icon(Ionicons.chevron_back_outline),
  ),
  iconButtonTheme: IconButtonThemeData(
    style: IconButton.styleFrom(
      padding: EdgeInsets.zero,
      minimumSize: Size.zero,
      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
      splashFactory: NoSplash.splashFactory,
      highlightColor: Colors.transparent,
      enableFeedback: false,
    ),
  ),
  listTileTheme: const ListTileThemeData(
    contentPadding: EdgeInsets.zero,
    visualDensity: VisualDensity.compact,
  ),
  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: AppColors.lightMuted,
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(6),
      borderSide: const BorderSide(color: AppColors.lightBorder),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(6),
      borderSide: const BorderSide(color: AppColors.primary),
    ),
  ),
);
