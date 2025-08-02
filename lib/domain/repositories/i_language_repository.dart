abstract class ILanguageRepository {
  String getLocale();
  Future<bool> setLocale(String locale);
}
