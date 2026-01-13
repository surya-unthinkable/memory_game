import 'package:flutter/material.dart';
import 'package:memory_game/core/core.dart';
import 'package:memory_game/shared/uikit/uikit.dart';
import 'package:memory_game/shared/utils/extensions.dart';
import 'package:memory_game/features/match/constants/enums.dart';


class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: AppColor.black,
      child: SafeArea(
        child: Scaffold(
          backgroundColor: AppColor.white,
          body: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  AppColor.rose200.darken(0.2).desaturate(0.3),
                  AppColor.rose500.darken(0.1).desaturate(0.6),
                ],
              ),
            ),
            child: Stack(
              children: [
                Align(
                  alignment: Alignment.topCenter,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 72.0),
                    child: Text(
                      AppString.appTitle,
                      style: TextStyle(
                        fontFamily: Fonts.bangers,
                        fontSize: 72,
                        color: AppColor.white,
                        shadows: [
                          Shadow(
                            color: Colors.black38,
                            offset: Offset(4, 4),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Center(
                  child: Column(
                    spacing: 24,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      AppButton(
                        text: AppString.easy,
                        width: 180,
                        height: 60,
                        bgColor: AppColor.green500,
                        color: AppColor.white,
                        borderColor: AppColor.green700,
                        borderWidth: 4,
                        borderRadius: 16,
                        boxShadows: [
                          BoxShadow(
                            color: AppColor.green900.withAlpha(64),
                            offset: const Offset(4, 4),
                            blurRadius: 8,
                          ),
                        ],
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                        onTap: () => AppNavigator.router.go(RoutePaths.match, extra: {
                          "mode": MatchMode.easy,
                        }),
                      ),
                      AppButton(
                        text: AppString.normal,
                        width: 180,
                        height: 60,
                        bgColor: AppColor.yellow500,
                        color: AppColor.white,
                        borderColor: AppColor.yellow700,
                        borderWidth: 4,
                        borderRadius: 16,
                        boxShadows: [
                          BoxShadow(
                            color: AppColor.yellow900.withAlpha(64),
                            offset: const Offset(4, 4),
                            blurRadius: 8,
                          ),
                        ],
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                        onTap: () => AppNavigator.router.go(RoutePaths.match, extra: {
                          "mode": MatchMode.normal,
                        }),
                      ),
                      AppButton(
                        text: AppString.hard,
                        width: 180,
                        height: 60,
                        bgColor: AppColor.purple500.brighten(0.1),
                        color: AppColor.white,
                        borderColor: AppColor.purple700,
                        borderWidth: 4,
                        borderRadius: 16,
                        boxShadows: [
                          BoxShadow(
                            color: AppColor.purple900.withAlpha(64),
                            offset: const Offset(4, 4),
                            blurRadius: 8,
                          ),
                        ],
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                        onTap: () => AppNavigator.router.go(RoutePaths.match, extra: {
                          "mode": MatchMode.hard,
                        }),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
