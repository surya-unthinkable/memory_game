import 'package:flutter/material.dart';

import 'package:memory_game/resources/values/colors.dart';


extension Ts on TextStyle {
  TextStyle fs(double s) => copyWith(fontSize: s);
  TextStyle col(int v) => copyWith(color: Color(v));
  TextStyle lh(double h) => copyWith(height: h / fontSize!);
  TextStyle ls(double l) => copyWith(letterSpacing: (l));
  TextStyle ws(double w) => copyWith(wordSpacing: (w));

  Widget text(String s) => Text(s, style: this);

  TextStyle get red50 => copyWith(color: AppColor.red50);
  TextStyle get red100 => copyWith(color: AppColor.red100);
  TextStyle get red200 => copyWith(color: AppColor.red200);
  TextStyle get red300 => copyWith(color: AppColor.red300);
  TextStyle get red400 => copyWith(color: AppColor.red400);
  TextStyle get red500 => copyWith(color: AppColor.red500);
  TextStyle get red600 => copyWith(color: AppColor.red600);
  TextStyle get red700 => copyWith(color: AppColor.red700);
  TextStyle get red800 => copyWith(color: AppColor.red800);
  TextStyle get red900 => copyWith(color: AppColor.red900);
  TextStyle get red950 => copyWith(color: AppColor.red950);

  TextStyle get orange50 => copyWith(color: AppColor.orange50);
  TextStyle get orange100 => copyWith(color: AppColor.orange100);
  TextStyle get orange200 => copyWith(color: AppColor.orange200);
  TextStyle get orange300 => copyWith(color: AppColor.orange300);
  TextStyle get orange400 => copyWith(color: AppColor.orange400);
  TextStyle get orange500 => copyWith(color: AppColor.orange500);
  TextStyle get orange600 => copyWith(color: AppColor.orange600);
  TextStyle get orange700 => copyWith(color: AppColor.orange700);
  TextStyle get orange800 => copyWith(color: AppColor.orange800);
  TextStyle get orange900 => copyWith(color: AppColor.orange900);
  TextStyle get orange950 => copyWith(color: AppColor.orange950);

  TextStyle get amber50 => copyWith(color: AppColor.amber50);
  TextStyle get amber100 => copyWith(color: AppColor.amber100);
  TextStyle get amber200 => copyWith(color: AppColor.amber200);
  TextStyle get amber300 => copyWith(color: AppColor.amber300);
  TextStyle get amber400 => copyWith(color: AppColor.amber400);
  TextStyle get amber500 => copyWith(color: AppColor.amber500);
  TextStyle get amber600 => copyWith(color: AppColor.amber600);
  TextStyle get amber700 => copyWith(color: AppColor.amber700);
  TextStyle get amber800 => copyWith(color: AppColor.amber800);
  TextStyle get amber900 => copyWith(color: AppColor.amber900);
  TextStyle get amber950 => copyWith(color: AppColor.amber950);

  TextStyle get yellow50 => copyWith(color: AppColor.yellow50);
  TextStyle get yellow100 => copyWith(color: AppColor.yellow100);
  TextStyle get yellow200 => copyWith(color: AppColor.yellow200);
  TextStyle get yellow300 => copyWith(color: AppColor.yellow300);
  TextStyle get yellow400 => copyWith(color: AppColor.yellow400);
  TextStyle get yellow500 => copyWith(color: AppColor.yellow500);
  TextStyle get yellow600 => copyWith(color: AppColor.yellow600);
  TextStyle get yellow700 => copyWith(color: AppColor.yellow700);
  TextStyle get yellow800 => copyWith(color: AppColor.yellow800);
  TextStyle get yellow900 => copyWith(color: AppColor.yellow900);
  TextStyle get yellow950 => copyWith(color: AppColor.yellow950);

  TextStyle get lime50 => copyWith(color: AppColor.lime50);
  TextStyle get lime100 => copyWith(color: AppColor.lime100);
  TextStyle get lime200 => copyWith(color: AppColor.lime200);
  TextStyle get lime300 => copyWith(color: AppColor.lime300);
  TextStyle get lime400 => copyWith(color: AppColor.lime400);
  TextStyle get lime500 => copyWith(color: AppColor.lime500);
  TextStyle get lime600 => copyWith(color: AppColor.lime600);
  TextStyle get lime700 => copyWith(color: AppColor.lime700);
  TextStyle get lime800 => copyWith(color: AppColor.lime800);
  TextStyle get lime900 => copyWith(color: AppColor.lime900);
  TextStyle get lime950 => copyWith(color: AppColor.lime950);

  TextStyle get green50 => copyWith(color: AppColor.green50);
  TextStyle get green100 => copyWith(color: AppColor.green100);
  TextStyle get green200 => copyWith(color: AppColor.green200);
  TextStyle get green300 => copyWith(color: AppColor.green300);
  TextStyle get green400 => copyWith(color: AppColor.green400);
  TextStyle get green500 => copyWith(color: AppColor.green500);
  TextStyle get green600 => copyWith(color: AppColor.green600);
  TextStyle get green700 => copyWith(color: AppColor.green700);
  TextStyle get green800 => copyWith(color: AppColor.green800);
  TextStyle get green900 => copyWith(color: AppColor.green900);
  TextStyle get green950 => copyWith(color: AppColor.green950);

  TextStyle get emerald50 => copyWith(color: AppColor.emerald50);
  TextStyle get emerald100 => copyWith(color: AppColor.emerald100);
  TextStyle get emerald200 => copyWith(color: AppColor.emerald200);
  TextStyle get emerald300 => copyWith(color: AppColor.emerald300);
  TextStyle get emerald400 => copyWith(color: AppColor.emerald400);
  TextStyle get emerald500 => copyWith(color: AppColor.emerald500);
  TextStyle get emerald600 => copyWith(color: AppColor.emerald600);
  TextStyle get emerald700 => copyWith(color: AppColor.emerald700);
  TextStyle get emerald800 => copyWith(color: AppColor.emerald800);
  TextStyle get emerald900 => copyWith(color: AppColor.emerald900);
  TextStyle get emerald950 => copyWith(color: AppColor.emerald950);

  TextStyle get teal50 => copyWith(color: AppColor.teal50);
  TextStyle get teal100 => copyWith(color: AppColor.teal100);
  TextStyle get teal200 => copyWith(color: AppColor.teal200);
  TextStyle get teal300 => copyWith(color: AppColor.teal300);
  TextStyle get teal400 => copyWith(color: AppColor.teal400);
  TextStyle get teal500 => copyWith(color: AppColor.teal500);
  TextStyle get teal600 => copyWith(color: AppColor.teal600);
  TextStyle get teal700 => copyWith(color: AppColor.teal700);
  TextStyle get teal800 => copyWith(color: AppColor.teal800);
  TextStyle get teal900 => copyWith(color: AppColor.teal900);
  TextStyle get teal950 => copyWith(color: AppColor.teal950);

  TextStyle get cyan50 => copyWith(color: AppColor.cyan50);
  TextStyle get cyan100 => copyWith(color: AppColor.cyan100);
  TextStyle get cyan200 => copyWith(color: AppColor.cyan200);
  TextStyle get cyan300 => copyWith(color: AppColor.cyan300);
  TextStyle get cyan400 => copyWith(color: AppColor.cyan400);
  TextStyle get cyan500 => copyWith(color: AppColor.cyan500);
  TextStyle get cyan600 => copyWith(color: AppColor.cyan600);
  TextStyle get cyan700 => copyWith(color: AppColor.cyan700);
  TextStyle get cyan800 => copyWith(color: AppColor.cyan800);
  TextStyle get cyan900 => copyWith(color: AppColor.cyan900);
  TextStyle get cyan950 => copyWith(color: AppColor.cyan950);

  TextStyle get sky50 => copyWith(color: AppColor.sky50);
  TextStyle get sky100 => copyWith(color: AppColor.sky100);
  TextStyle get sky200 => copyWith(color: AppColor.sky200);
  TextStyle get sky300 => copyWith(color: AppColor.sky300);
  TextStyle get sky400 => copyWith(color: AppColor.sky400);
  TextStyle get sky500 => copyWith(color: AppColor.sky500);
  TextStyle get sky600 => copyWith(color: AppColor.sky600);
  TextStyle get sky700 => copyWith(color: AppColor.sky700);
  TextStyle get sky800 => copyWith(color: AppColor.sky800);
  TextStyle get sky900 => copyWith(color: AppColor.sky900);
  TextStyle get sky950 => copyWith(color: AppColor.sky950);

  TextStyle get blue50 => copyWith(color: AppColor.blue50);
  TextStyle get blue100 => copyWith(color: AppColor.blue100);
  TextStyle get blue200 => copyWith(color: AppColor.blue200);
  TextStyle get blue300 => copyWith(color: AppColor.blue300);
  TextStyle get blue400 => copyWith(color: AppColor.blue400);
  TextStyle get blue500 => copyWith(color: AppColor.blue500);
  TextStyle get blue600 => copyWith(color: AppColor.blue600);
  TextStyle get blue700 => copyWith(color: AppColor.blue700);
  TextStyle get blue800 => copyWith(color: AppColor.blue800);
  TextStyle get blue900 => copyWith(color: AppColor.blue900);
  TextStyle get blue950 => copyWith(color: AppColor.blue950);

  TextStyle get indigo50 => copyWith(color: AppColor.indigo50);
  TextStyle get indigo100 => copyWith(color: AppColor.indigo100);
  TextStyle get indigo200 => copyWith(color: AppColor.indigo200);
  TextStyle get indigo300 => copyWith(color: AppColor.indigo300);
  TextStyle get indigo400 => copyWith(color: AppColor.indigo400);
  TextStyle get indigo500 => copyWith(color: AppColor.indigo500);
  TextStyle get indigo600 => copyWith(color: AppColor.indigo600);
  TextStyle get indigo700 => copyWith(color: AppColor.indigo700);
  TextStyle get indigo800 => copyWith(color: AppColor.indigo800);
  TextStyle get indigo900 => copyWith(color: AppColor.indigo900);
  TextStyle get indigo950 => copyWith(color: AppColor.indigo950);

  TextStyle get violet50 => copyWith(color: AppColor.violet50);
  TextStyle get violet100 => copyWith(color: AppColor.violet100);
  TextStyle get violet200 => copyWith(color: AppColor.violet200);
  TextStyle get violet300 => copyWith(color: AppColor.violet300);
  TextStyle get violet400 => copyWith(color: AppColor.violet400);
  TextStyle get violet500 => copyWith(color: AppColor.violet500);
  TextStyle get violet600 => copyWith(color: AppColor.violet600);
  TextStyle get violet700 => copyWith(color: AppColor.violet700);
  TextStyle get violet800 => copyWith(color: AppColor.violet800);
  TextStyle get violet900 => copyWith(color: AppColor.violet900);
  TextStyle get violet950 => copyWith(color: AppColor.violet950);

  TextStyle get purple50 => copyWith(color: AppColor.purple50);
  TextStyle get purple100 => copyWith(color: AppColor.purple100);
  TextStyle get purple200 => copyWith(color: AppColor.purple200);
  TextStyle get purple300 => copyWith(color: AppColor.purple300);
  TextStyle get purple400 => copyWith(color: AppColor.purple400);
  TextStyle get purple500 => copyWith(color: AppColor.purple500);
  TextStyle get purple600 => copyWith(color: AppColor.purple600);
  TextStyle get purple700 => copyWith(color: AppColor.purple700);
  TextStyle get purple800 => copyWith(color: AppColor.purple800);
  TextStyle get purple900 => copyWith(color: AppColor.purple900);
  TextStyle get purple950 => copyWith(color: AppColor.purple950);

  TextStyle get fuchsia50 => copyWith(color: AppColor.fuchsia50);
  TextStyle get fuchsia100 => copyWith(color: AppColor.fuchsia100);
  TextStyle get fuchsia200 => copyWith(color: AppColor.fuchsia200);
  TextStyle get fuchsia300 => copyWith(color: AppColor.fuchsia300);
  TextStyle get fuchsia400 => copyWith(color: AppColor.fuchsia400);
  TextStyle get fuchsia500 => copyWith(color: AppColor.fuchsia500);
  TextStyle get fuchsia600 => copyWith(color: AppColor.fuchsia600);
  TextStyle get fuchsia700 => copyWith(color: AppColor.fuchsia700);
  TextStyle get fuchsia800 => copyWith(color: AppColor.fuchsia800);
  TextStyle get fuchsia900 => copyWith(color: AppColor.fuchsia900);
  TextStyle get fuchsia950 => copyWith(color: AppColor.fuchsia950);

  TextStyle get pink50 => copyWith(color: AppColor.pink50);
  TextStyle get pink100 => copyWith(color: AppColor.pink100);
  TextStyle get pink200 => copyWith(color: AppColor.pink200);
  TextStyle get pink300 => copyWith(color: AppColor.pink300);
  TextStyle get pink400 => copyWith(color: AppColor.pink400);
  TextStyle get pink500 => copyWith(color: AppColor.pink500);
  TextStyle get pink600 => copyWith(color: AppColor.pink600);
  TextStyle get pink700 => copyWith(color: AppColor.pink700);
  TextStyle get pink800 => copyWith(color: AppColor.pink800);
  TextStyle get pink900 => copyWith(color: AppColor.pink900);
  TextStyle get pink950 => copyWith(color: AppColor.pink950);

  TextStyle get rose50 => copyWith(color: AppColor.rose50);
  TextStyle get rose100 => copyWith(color: AppColor.rose100);
  TextStyle get rose200 => copyWith(color: AppColor.rose200);
  TextStyle get rose300 => copyWith(color: AppColor.rose300);
  TextStyle get rose400 => copyWith(color: AppColor.rose400);
  TextStyle get rose500 => copyWith(color: AppColor.rose500);
  TextStyle get rose600 => copyWith(color: AppColor.rose600);
  TextStyle get rose700 => copyWith(color: AppColor.rose700);
  TextStyle get rose800 => copyWith(color: AppColor.rose800);
  TextStyle get rose900 => copyWith(color: AppColor.rose900);
  TextStyle get rose950 => copyWith(color: AppColor.rose950);

  TextStyle get slate50 => copyWith(color: AppColor.slate50);
  TextStyle get slate100 => copyWith(color: AppColor.slate100);
  TextStyle get slate200 => copyWith(color: AppColor.slate200);
  TextStyle get slate300 => copyWith(color: AppColor.slate300);
  TextStyle get slate400 => copyWith(color: AppColor.slate400);
  TextStyle get slate500 => copyWith(color: AppColor.slate500);
  TextStyle get slate600 => copyWith(color: AppColor.slate600);
  TextStyle get slate700 => copyWith(color: AppColor.slate700);
  TextStyle get slate800 => copyWith(color: AppColor.slate800);
  TextStyle get slate900 => copyWith(color: AppColor.slate900);
  TextStyle get slate950 => copyWith(color: AppColor.slate950);

  TextStyle get gray50 => copyWith(color: AppColor.gray50);
  TextStyle get gray100 => copyWith(color: AppColor.gray100);
  TextStyle get gray200 => copyWith(color: AppColor.gray200);
  TextStyle get gray300 => copyWith(color: AppColor.gray300);
  TextStyle get gray400 => copyWith(color: AppColor.gray400);
  TextStyle get gray500 => copyWith(color: AppColor.gray500);
  TextStyle get gray600 => copyWith(color: AppColor.gray600);
  TextStyle get gray700 => copyWith(color: AppColor.gray700);
  TextStyle get gray800 => copyWith(color: AppColor.gray800);
  TextStyle get gray900 => copyWith(color: AppColor.gray900);
  TextStyle get gray950 => copyWith(color: AppColor.gray950);

  TextStyle get zinc50 => copyWith(color: AppColor.zinc50);
  TextStyle get zinc100 => copyWith(color: AppColor.zinc100);
  TextStyle get zinc200 => copyWith(color: AppColor.zinc200);
  TextStyle get zinc300 => copyWith(color: AppColor.zinc300);
  TextStyle get zinc400 => copyWith(color: AppColor.zinc400);
  TextStyle get zinc500 => copyWith(color: AppColor.zinc500);
  TextStyle get zinc600 => copyWith(color: AppColor.zinc600);
  TextStyle get zinc700 => copyWith(color: AppColor.zinc700);
  TextStyle get zinc800 => copyWith(color: AppColor.zinc800);
  TextStyle get zinc900 => copyWith(color: AppColor.zinc900);
  TextStyle get zinc950 => copyWith(color: AppColor.zinc950);

  TextStyle get neutral50 => copyWith(color: AppColor.neutral50);
  TextStyle get neutral100 => copyWith(color: AppColor.neutral100);
  TextStyle get neutral200 => copyWith(color: AppColor.neutral200);
  TextStyle get neutral300 => copyWith(color: AppColor.neutral300);
  TextStyle get neutral400 => copyWith(color: AppColor.neutral400);
  TextStyle get neutral500 => copyWith(color: AppColor.neutral500);
  TextStyle get neutral600 => copyWith(color: AppColor.neutral600);
  TextStyle get neutral700 => copyWith(color: AppColor.neutral700);
  TextStyle get neutral800 => copyWith(color: AppColor.neutral800);
  TextStyle get neutral900 => copyWith(color: AppColor.neutral900);
  TextStyle get neutral950 => copyWith(color: AppColor.neutral950);

  TextStyle get stone50 => copyWith(color: AppColor.stone50);
  TextStyle get stone100 => copyWith(color: AppColor.stone100);
  TextStyle get stone200 => copyWith(color: AppColor.stone200);
  TextStyle get stone300 => copyWith(color: AppColor.stone300);
  TextStyle get stone400 => copyWith(color: AppColor.stone400);
  TextStyle get stone500 => copyWith(color: AppColor.stone500);
  TextStyle get stone600 => copyWith(color: AppColor.stone600);
  TextStyle get stone700 => copyWith(color: AppColor.stone700);
  TextStyle get stone800 => copyWith(color: AppColor.stone800);
  TextStyle get stone900 => copyWith(color: AppColor.stone900);
  TextStyle get stone950 => copyWith(color: AppColor.stone950);
}


extension IterableExtension<T> on Iterable<T> {

  /// Provides index, element based mapping
  Iterable<R> mapIndexed<R>(R Function(int index, T element) f) sync* {
    var index = 0;
    for (final element in this) {
      yield f(index, element);
      index++;
    }
  }

  /// Provides pair based mapping
  Iterable<R> mapPairwise<R>(R Function(T a, T b) f) sync* {
    final it = iterator;
    if (!it.moveNext()) return;
    var prev = it.current;

    while (it.moveNext()) {
      yield f(prev, it.current);
      prev = it.current;
    }
  }
}

extension ColorExt on Color {
  /// Returns a brighter version of this color by [amount] (0.0–1.0).
  Color brighten([double amount = 0.1]) {
    assert(amount >= 0 && amount <= 1);
    final hsl = HSLColor.fromColor(this);
    final hslBright = hsl.withLightness((hsl.lightness + amount).clamp(0.0, 1.0));
    return hslBright.toColor();
  }

  /// Returns a darker version of this color by [amount] (0.0–1.0).
  Color darken([double amount = 0.1]) {
    assert(amount >= 0 && amount <= 1);
    final hsl = HSLColor.fromColor(this);
    final hslDark = hsl.withLightness((hsl.lightness - amount).clamp(0.0, 1.0));
    return hslDark.toColor();
  }

  /// Returns a desaturated version of this color by [amount] (0.0–1.0)
  Color desaturate([double amount = 0.1]) {
    assert(amount >= 0 && amount <= 1);
    final hsl = HSLColor.fromColor(this);
    final hslDesat = hsl.withSaturation((hsl.saturation - amount).clamp(0.0, 1.0));
    return hslDesat.toColor();
  }

  /// Returns a more saturated version of this color by [amount] (0.0–1.0)
  Color saturate([double amount = 0.1]) {
    assert(amount >= 0 && amount <= 1);
    final hsl = HSLColor.fromColor(this);
    final hslSat = hsl.withSaturation((hsl.saturation + amount).clamp(0.0, 1.0));
    return hslSat.toColor();
  }
}
