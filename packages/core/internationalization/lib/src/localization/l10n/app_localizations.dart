import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ru.dart';
import 'app_localizations_tr.dart';

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates = <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ru'),
    Locale('tr')
  ];

  /// No description provided for @search.
  ///
  /// In ru, this message translates to:
  /// **'Поиск...'**
  String get search;

  /// No description provided for @language.
  ///
  /// In ru, this message translates to:
  /// **'Язык'**
  String get language;

  /// No description provided for @turkmen.
  ///
  /// In ru, this message translates to:
  /// **'Туркменский'**
  String get turkmen;

  /// No description provided for @russian.
  ///
  /// In ru, this message translates to:
  /// **'Русский'**
  String get russian;

  /// No description provided for @title.
  ///
  /// In ru, this message translates to:
  /// **'PROON Dermanlary'**
  String get title;

  /// No description provided for @instructions_of_use.
  ///
  /// In ru, this message translates to:
  /// **'Инструкции по применению препарата:'**
  String get instructions_of_use;

  /// No description provided for @drug_name.
  ///
  /// In ru, this message translates to:
  /// **'Торговое название препарата'**
  String get drug_name;

  /// No description provided for @drug_inter_name.
  ///
  /// In ru, this message translates to:
  /// **'⁠Международное непатентованное наименование'**
  String get drug_inter_name;

  /// No description provided for @drug_group.
  ///
  /// In ru, this message translates to:
  /// **'⁠Фармакотерапевтическая группа'**
  String get drug_group;

  /// No description provided for @drug_ingredients.
  ///
  /// In ru, this message translates to:
  /// **'⁠Состав, описание, форма выпуска (лекарственная форма, действующее вещество)'**
  String get drug_ingredients;

  /// No description provided for @drug_usage.
  ///
  /// In ru, this message translates to:
  /// **'Показания к применению'**
  String get drug_usage;

  /// No description provided for @drug_opposities.
  ///
  /// In ru, this message translates to:
  /// **'⁠Противопоказания'**
  String get drug_opposities;

  /// No description provided for @drug_pregnancy_usage.
  ///
  /// In ru, this message translates to:
  /// **'⁠Применение при беременности, в период грудного вскармливания, влияние на фертильность, рекомендации для пациентов детородного возраста'**
  String get drug_pregnancy_usage;

  /// No description provided for @drug_specialization.
  ///
  /// In ru, this message translates to:
  /// **'⁠Особые группы пациентов (педиатрические, гериатрические, с сопутствующей патологией )'**
  String get drug_specialization;

  /// No description provided for @drug_usage_method.
  ///
  /// In ru, this message translates to:
  /// **'⁠Способы применения и дозы (способ введения)'**
  String get drug_usage_method;

  /// No description provided for @drug_side_effects.
  ///
  /// In ru, this message translates to:
  /// **'⁠Побочные действия'**
  String get drug_side_effects;

  /// No description provided for @drug_overdose.
  ///
  /// In ru, this message translates to:
  /// **'⁠Передозировка (симптомы и методы лечения)'**
  String get drug_overdose;

  /// No description provided for @drug_usage_with_other.
  ///
  /// In ru, this message translates to:
  /// **'⁠Взаимодействие с другими лекарственными веществами, коррекция дозы'**
  String get drug_usage_with_other;

  /// No description provided for @drug_special_methods.
  ///
  /// In ru, this message translates to:
  /// **'⁠Особые указания'**
  String get drug_special_methods;

  /// No description provided for @drug_warnings.
  ///
  /// In ru, this message translates to:
  /// **'⁠Предупреждения'**
  String get drug_warnings;

  /// No description provided for @drug_transportation.
  ///
  /// In ru, this message translates to:
  /// **'Влияние на способность управлять транспортными средствами'**
  String get drug_transportation;

  /// No description provided for @drug_storage.
  ///
  /// In ru, this message translates to:
  /// **'Условия хранения'**
  String get drug_storage;

  /// No description provided for @drug_expire.
  ///
  /// In ru, this message translates to:
  /// **'Срок годности'**
  String get drug_expire;
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['ru', 'tr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {


  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ru': return AppLocalizationsRu();
    case 'tr': return AppLocalizationsTr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
