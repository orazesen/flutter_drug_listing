import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:internationalization/internationalization.dart';
import 'package:models/models.dart';

@RoutePage()
class DrugDetailsPage extends StatelessWidget {
  const DrugDetailsPage({super.key, required this.field});
  final Field field;

  @override
  Widget build(BuildContext context) {
    final sectionTitle = Theme.of(context)
        .textTheme
        .bodyLarge
        ?.copyWith(fontWeight: FontWeight.bold);
    return Scaffold(
      appBar: AppBar(
        title: Text(field.field1),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              context.localization.drug_name,
              style: sectionTitle,
            ),
            Text(
              field.field2,
            ),
            Text(
              context.localization.drug_inter_name,
              style: sectionTitle,
            ),
            Text(
              field.field3,
            ),
            const Divider(),
            Text(
              context.localization.drug_group,
              style: sectionTitle,
            ),
            Text(
              field.field4,
            ),
            const Divider(),
            Text(
              context.localization.drug_ingredients,
              style: sectionTitle,
            ),
            Text(
              field.field5,
            ),
            const Divider(),
            Text(
              context.localization.drug_usage,
              style: sectionTitle,
            ),
            Text(
              field.field6,
            ),
            const Divider(),
            Text(
              context.localization.drug_opposities,
              style: sectionTitle,
            ),
            Text(
              field.field7,
            ),
            const Divider(),
            Text(
              context.localization.drug_pregnancy_usage,
              style: sectionTitle,
            ),
            Text(
              field.field8,
            ),
            const Divider(),
            Text(
              context.localization.drug_specialization,
              style: sectionTitle,
            ),
            Text(
              field.field9,
            ),
            const Divider(),
            Text(
              context.localization.drug_usage_method,
              style: sectionTitle,
            ),
            Text(
              field.field10,
            ),
            const Divider(),
            Text(
              context.localization.drug_side_effects,
              style: sectionTitle,
            ),
            Text(
              field.field11,
            ),
            const Divider(),
            Text(
              context.localization.drug_overdose,
              style: sectionTitle,
            ),
            Text(
              field.field12,
            ),
            const Divider(),
            Text(
              context.localization.drug_usage_with_other,
              style: sectionTitle,
            ),
            Text(
              field.field13,
            ),
            const Divider(),
            Text(
              context.localization.drug_special_methods,
              style: sectionTitle,
            ),
            Text(
              field.field14,
            ),
            const Divider(),
            Text(
              context.localization.drug_warnings,
              style: sectionTitle,
            ),
            Text(
              field.field15,
            ),
            const Divider(),
            Text(
              context.localization.drug_transportation,
              style: sectionTitle,
            ),
            Text(
              field.field16,
            ),
            const Divider(),
            Text(
              context.localization.drug_storage,
              style: sectionTitle,
            ),
            Text(
              field.field17,
            ),
            const Divider(),
            Text(
              context.localization.drug_expire,
              style: sectionTitle,
            ),
            Text(
              field.field18,
            ),
          ],
        ),
      ),
    );
  }
}
