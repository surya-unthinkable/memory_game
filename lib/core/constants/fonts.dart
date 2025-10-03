import 'dart:ui';


abstract class Fonts {
  static String get bangers => "Bangers";
  static String get poppins => "Poppins";
  static String get nunito => "Nunito";
  static String get noto => "Noto";
}

class Bangers {
  static TextStyle get regular => TextStyle(fontFamily: Fonts.bangers, fontWeight: FontWeight.w400);
}

class Poppins {
  static TextStyle get regular => TextStyle(fontFamily: Fonts.poppins, fontWeight: FontWeight.w400);
  static TextStyle get medium => TextStyle(fontFamily: Fonts.poppins, fontWeight: FontWeight.w500);
  static TextStyle get semibold => TextStyle(fontFamily: Fonts.poppins, fontWeight: FontWeight.w600);
  static TextStyle get bold => TextStyle(fontFamily: Fonts.poppins, fontWeight: FontWeight.w700);
}

class Nunito {
  static TextStyle get regular => TextStyle(fontFamily: Fonts.nunito, fontWeight: FontWeight.w400);
  static TextStyle get medium => TextStyle(fontFamily: Fonts.nunito, fontWeight: FontWeight.w500);
  static TextStyle get semibold => TextStyle(fontFamily: Fonts.nunito, fontWeight: FontWeight.w600);
  static TextStyle get bold => TextStyle(fontFamily: Fonts.nunito, fontWeight: FontWeight.w700);
}

class Noto {
  static TextStyle get regular => TextStyle(fontFamily: Fonts.noto, fontWeight: FontWeight.w400);
}