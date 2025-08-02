import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:helper_app/app/navigation/app_router.gr.dart';
import 'package:helper_app/presentation/cubits/drug/drug_cubit.dart';
import 'package:helper_app/presentation/cubits/language/language_cubit.dart';
import 'package:internationalization/internationalization.dart';

@RoutePage()
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late DrugCubit _drugCubit;
  late LanguageCubit _languageCubit;

  @override
  void initState() {
    super.initState();
    _drugCubit = context.read<DrugCubit>();
    _languageCubit = context.read<LanguageCubit>();
  }

  @override
  void dispose() {
    super.dispose();
    _drugCubit.close();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LanguageCubit, LanguageState>(
      bloc: _languageCubit,
      builder: (context, state) {
        final currentLocale = state.maybeWhen(
          orElse: () => 'ru',
          succeeded: (locale) => locale.languageCode,
        );
        _drugCubit.getDrugs(
          currentLocale,
        );
        return Scaffold(
          appBar: AppBar(
            title: Text(
              context.localization.title,
            ),
            centerTitle: true,
            leading: IconButton(
              onPressed: () {
                _drugCubit.getDrugs(currentLocale, isSync: true);
              },
              icon: const Icon(
                Icons.sync,
              ),
            ),
            actions: [
              IconButton(
                onPressed: () {
                  showModalBottomSheet<void>(
                    context: context,
                    isDismissible: true,
                    useSafeArea: true,
                    builder: (context) => Container(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(context.localization.language),
                          _languageTile(
                            text: context.localization.turkmen,
                            currentLocale: currentLocale,
                            languageCode: 'tr',
                          ),
                          _languageTile(
                            text: context.localization.russian,
                            currentLocale: currentLocale,
                            languageCode: 'ru',
                          ),
                        ],
                      ),
                    ),
                  );
                },
                icon: const Icon(
                  Icons.language,
                ),
              ),
            ],
          ),
          body: BlocBuilder<DrugCubit, DrugState>(
            bloc: _drugCubit,
            builder: (context, state) {
              return state.when(
                loading: () => Center(
                  child: CircularProgressIndicator(
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
                initial: () => Center(
                  child: CircularProgressIndicator(
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
                succeeded: (drugs) {
                  return Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                        ),
                        child: TextField(
                          decoration: InputDecoration(
                              hintText: context.localization.search),
                          onChanged: (value) {
                            _drugCubit.filter(value, currentLocale);
                          },
                        ),
                      ),
                      Expanded(
                        child: ListView.separated(
                          itemBuilder: (context, index) => ListTile(
                            title: Text(
                              drugs[index].fields[currentLocale]!.field1,
                            ),
                            onTap: () {
                              context.router.push(DrugDetailsRoute(
                                  field: drugs[index].fields[currentLocale]!));
                            },
                          ),
                          separatorBuilder: (context, index) => const Divider(),
                          itemCount: drugs.length,
                        ),
                      ),
                    ],
                  );
                },
                failed: () {
                  return const Center(
                    child: Text(
                      'Error',
                    ),
                  );
                },
              );
            },
          ),
        );
      },
    );
  }

  ListTile _languageTile(
      {required String text,
      required String currentLocale,
      required String languageCode}) {
    return ListTile(
      title: Text(
        text,
      ),
      onTap: () async {
        context.router.maybePop();
        await _changeTheme(languageCode);
      },
      trailing: currentLocale == languageCode ? const Icon(Icons.check) : null,
    );
  }

  Future<void> _changeTheme(String locale) async {
    _languageCubit.changeLocale(locale);
  }
}
