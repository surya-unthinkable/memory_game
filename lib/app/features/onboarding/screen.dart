import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:memory_game/app/shared/navigation/index.dart';
import 'package:memory_game/app/models/user.dart';
import 'package:memory_game/resources/values/constants.dart';
import 'package:memory_game/services/storage/hive_db.dart';


class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final _nameController =  TextEditingController();
  final _buttonEnabled = ValueNotifier(false);

  @override
  void initState() {
    super.initState();
    _nameController.addListener(_updateButtonState);
    _updateButtonState();
  }

  @override
  void dispose() {
    _nameController.removeListener(_updateButtonState);
    _nameController.dispose();
    super.dispose();
  }

  void _updateButtonState() {
    final name = _nameController.text.trim();
    _buttonEnabled.value = (
      AppConstants.nameMinLength < name.length
      && name.length <= AppConstants.nameMaxLength
    );
  }

  Future<void> _submit() async {
    final user = UserDataModel(name: _nameController.text);
    await HiveDB.instance.saveUser(user);
    AppNavigator.goto(RoutePaths.home);
  }

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: Colors.black,
      child: SafeArea(
        child: Scaffold(
          backgroundColor: Colors.white,
          body: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              spacing: 10,
              children: [
                Text("You Name"),
                TextFormField(
                  controller: _nameController,
                  keyboardType: TextInputType.name,
                  inputFormatters: [
                    LengthLimitingTextInputFormatter(AppConstants.nameMaxLength),
                    FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z0-9]')),
                  ],
                ),
                ValueListenableBuilder(
                  valueListenable: _buttonEnabled,
                  builder: (context, enabled, child) {
                    if (!enabled) return const SizedBox.shrink();

                    return TextButton(
                      onPressed: _submit,
                      child: Text("Submit"),
                    );
                  }
                ),
              ],
            ),
          )
        ),
      ),
    );
  }
}
