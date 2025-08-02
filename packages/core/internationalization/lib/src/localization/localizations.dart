import 'package:flutter/material.dart';
import 'package:internationalization/internationalization.dart';

extension AppLocalizationsExt on BuildContext {
  AppLocalizations get localization => AppLocalizations.of(this);
}
