import 'package:flutter/widgets.dart';

class AppColors {
  AppColors._();

  static const Color navy = Color(0xFF0F2854);
  static const Color blueDeep = Color(0xFF1C4D8D);
  static const Color blue = Color(0xFF4988C4);
  static const Color ice = Color(0xFFBDE8F5);
  static const Color white = Color(0xFFFFFFFF);

  static const Color bg = Color(0xFFFFFFFF);
  static const Color bg0 = Color(0xFFFFFFFF);
  static const Color bg1 = Color(0xFFFFFFFF);
  static const Color bg2 = Color(0xFFEFF3F8);

  static const Color glass = Color(0xFF0F2854);
  static const Color stroke = Color(0xFF14305C);

  static const Color textHi = Color(0xFF0F2854);
  static const Color textMid = Color(0xFF5C6B82);
  static const Color textLow = Color(0xFF93A0B2);

  static const Color primary = Color(0xFF2F6FE4);
  static const Color onPrimary = Color(0xFFFFFFFF);

  static const Color accent = Color(0xFF2F6FE4);
  static const Color accentLight = Color(0xFFBDE8F5);

  static const Color auroraViolet = Color(0xFF2F6FE4);
  static const Color auroraIndigo = Color(0xFF2F6FE4);
  static const Color auroraTeal = Color(0xFF1FA9A0);
  static const Color auroraCoral = Color(0xFFD451C5);
  static const Color auroraAmber = Color(0xFFF08A2A);
  static const Color auroraPink = Color(0xFF7A5AE0);

  static const List<Color> pillInk = [
    Color(0xFF2F6FE4),
    Color(0xFF34A853),
    Color(0xFFD451C5),
    Color(0xFFF08A2A),
    Color(0xFF7A5AE0),
  ];
  static const List<Color> pillCard = [
    Color(0xFFDDE9FC),
    Color(0xFFDBF0DA),
    Color(0xFFF8DEF5),
    Color(0xFFFCE7D2),
    Color(0xFFE7E1FB),
  ];
  static const List<Color> pillTile = pillInk;

  static const List<Color> pillSolid = pillInk;
  static const List<String> pillNames = [
    'Ko\'k',
    'Yashil',
    'Pushti',
    'Sariq',
    'Siyoh',
  ];

  static Color pill(int i) => pillInk[i % pillInk.length];
  static Color pillCardOf(int i) => pillCard[i % pillCard.length];
  static Color pillTileOf(int i) => pillTile[i % pillTile.length];

  static Color on(Color c) => c.computeLuminance() > 0.6 ? navy : white;

  static const Color success = Color(0xFF34A853);
  static const Color warning = Color(0xFFF08A2A);
  static const Color danger = Color(0xFFE0464E);
  static const Color info = Color(0xFF2F6FE4);

  static const Color _surfaceTint = Color(0xFF20406E);
  static const Color _borderTint = Color(0xFF23436F);

  static Color glassFill(double o) => Color.lerp(white, _surfaceTint, o)!;
  static Color strokeAt(double o) => Color.lerp(white, _borderTint, o)!;
}
