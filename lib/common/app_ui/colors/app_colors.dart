import 'package:flutter/material.dart';

/// Defines the color palette for the App UI Kit.
abstract class AppColors {
  /// Black
  static const Color black = Color(0xFF000000);

  /// The background color.
  static const Color background = Color.fromARGB(255, 32, 30, 30);

  /// White
  static const Color white = Color(0xFFFFFFFF);

  /// Transparent
  static const Color transparent = Color(0x00000000);

  /// The light blue color.
  static const Color lightBlue = Color.fromARGB(255, 100, 181, 246);

  /// The blue primary color and swatch.
  static const Color blue = Color(0xFF3898EC);
    /// The blue primary color and swatch.
 

  /// The deep blue color.
  static const Color deepBlue = Color(0xff337eff);

  /// The border outline color.
  static const Color borderOutline = Color.fromARGB(45, 250, 250, 250);

  /// Light dark.
  static const Color lightDark = Color.fromARGB(164, 120, 119, 119);

  /// Dark.
  static const Color dark = Color.fromARGB(255, 58, 58, 58);

  /// Primary dark blue color.
  static const Color primaryDarkBlue = Color(0xff1c1e22);

  /// Grey.
  static const Color grey = Colors.grey;

  /// The bright grey color.
  static const Color brightGrey = Color.fromARGB(255, 224, 224, 224);

  /// The dark grey color.
  static const Color darkGrey = Color.fromARGB(255, 66, 66, 66);

  /// The emphasize grey color.
  static const Color emphasizeGrey = Color.fromARGB(255, 97, 97, 97);

  /// The emphasize dark grey color.
  static const Color emphasizeDarkGrey = Color.fromARGB(255, 40, 37, 37);

  /// Red material color.
  static const MaterialColor red = Colors.red;

   static const Color blackPure = Color(0xFF000000);
  static const Color whitePure = Color(0xFFFFFFFF);
  static const Color themeGradient1 = Color(0xFFD97ACB);
  static const Color themeGradient2 = Color(0xFFC35CFE);
  static const Color themeAccentSolid = Color(0xFFB754F9);
  static const Color themeColor = Color(0xFF15161A);
  static const Color textDarkGrey = Color(0xFF454545);
  static const Color textLightGrey = Color(0xFF8B8B8B);
  static const Color orange = Color(0xFFFF7A19);
  static const Color green = Color(0xFF009821);
  static const Color green1 = Color(0xFF34D948);
  static const Color likeRed = Color(0xFFFF5751);
  static const Color textStoryBgGradient2 = Color(0xFFFF5757);
  static const Color blueFollow = Color(0xFF3E8BFF);
  static const Color battleProgressColor = Color(0xFF2CC3FF);
  static const Color bgLightGrey = Color(0xFFF9F9F9);
  static const Color bgGrey = Color(0xFFF0F0F0);
  static const Color bgMediumGrey = Color(0xFFF5F5F5);
  static const Color disabledGrey = Color(0xFFC8C8C8);

  /// The primary Instagram gradient pallete.
  static const primaryGradient = <Color>[
    Color(0xFF833AB4), // Purple
    Color(0xFFF77737), // Orange
    Color(0xFFE1306C), // Red-pink
    Color(0xFFC13584), // Red-purple
    Color(0xFF833AB4), // Duplicate of the first color
  ];

  /// The primary Telegram gradient chat background pallete.
  static const primaryBackgroundGradient = <Color>[
    Color.fromARGB(255, 119, 69, 121),
    Color.fromARGB(255, 141, 124, 189),
    Color.fromARGB(255, 50, 94, 170),
    Color.fromARGB(255, 111, 156, 189),
  ];

  /// The primary Telegram gradient chat message bubble pallete.
  static const primaryMessageBubbleGradient = <Color>[
    Color.fromARGB(255, 226, 128, 53),
    Color.fromARGB(255, 228, 96, 182),
    Color.fromARGB(255, 107, 73, 195),
    Color.fromARGB(255, 78, 173, 195),
  ];
}
