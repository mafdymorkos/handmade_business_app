import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';
import '../models/template_view.dart';

class TemplatesRepository {
  TemplatesRepository(this._database);

  final AppDatabase _database;

  Stream<List<TemplateView>> watchTemplateViews() {
    final query = _database.select(_database.templates).join([
      innerJoin(
        _database.productTypes,
        _database.productTypes.id.equalsExp(_database.templates.productTypeId),
      ),
      innerJoin(
        _database.sizes,
        _database.sizes.id.equalsExp(_database.templates.sizeId),
      ),
      innerJoin(
        _database.threadTypes,
        _database.threadTypes.id.equalsExp(_database.templates.threadTypeId),
      ),
    ])
      ..orderBy([
        OrderingTerm(
          expression: _database.templates.updatedAt,
          mode: OrderingMode.desc,
        ),
      ]);

    return query.watch().map(
          (rows) => rows.map((row) {
            final template = row.readTable(_database.templates);
            final productType = row.readTable(_database.productTypes);
            final size = row.readTable(_database.sizes);
            final threadType = row.readTable(_database.threadTypes);

            return TemplateView(
              id: template.id,
              name: template.name,
              productTypeId: template.productTypeId,
              productTypeName: productType.name,
              sizeId: template.sizeId,
              sizeName: size.name,
              threadTypeId: template.threadTypeId,
              threadTypeName: threadType.name,
              threadCount: template.threadCount,
              selectedAccessoryIdsJson: template.selectedAccessoryIdsJson,
              selectedAdditionIdsJson: template.selectedAdditionIdsJson,
              manualAdjustment: template.manualAdjustment,
              notes: template.notes,
              finalCost: template.finalCost,
              updatedAt: template.updatedAt,
            );
          }).toList(),
        );
  }

  Future<void> createOrderFromTemplate({
    required String templateId,
  }) {
    return _database.insertOrderFromTemplate(templateId: templateId);
  }
}