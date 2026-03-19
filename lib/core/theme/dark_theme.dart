import 'package:flutter/material.dart';
import 'package:gym_quest_app/core/theme/colors.dart';
import 'package:gym_quest_app/core/theme/text.dart';
import 'package:ionicons/ionicons.dart';

final darkTheme = ThemeData(
  useMaterial3: true,
  brightness: Brightness.dark,
  scaffoldBackgroundColor: AppColors.darkBackground,
  primaryColor: AppColors.primary,
  dividerColor: AppColors.darkBorder,
  textTheme: AppTypography.darkTextTheme,
  colorScheme: const ColorScheme.dark(
    primary: AppColors.primary,
    onPrimary: Colors.white,
    secondary: AppColors.darkAccent,
    onSecondary: AppColors.darkAccentForeground,
    surface: AppColors.darkCard,
    onSurface: AppColors.darkForeground,
  ),
  appBarTheme: AppBarTheme(
    backgroundColor: AppColors.darkBackground,
    elevation: 0,
    centerTitle: false,
    titleTextStyle: AppTypography.darkTextTheme.titleLarge,
    iconTheme: const IconThemeData(color: AppColors.darkForeground, size: 16),
  ),
  actionIconTheme: ActionIconThemeData(
    backButtonIconBuilder: (context) =>
        const Icon(Ionicons.chevron_back_outline),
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
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: AppColors.primary,
      foregroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
      textStyle: const TextStyle(fontWeight: FontWeight.bold),
    ),
  ),
  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: AppColors.darkCard,
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(6),
      borderSide: const BorderSide(color: AppColors.darkBorder),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(6),
      borderSide: const BorderSide(color: AppColors.primary),
    ),
  ),
);
