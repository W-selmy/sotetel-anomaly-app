import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../shared/enums/criticality.dart';
import '../../../rules/domain/entities/rule_definition.dart';
import '../../../rules/domain/services/rule_engine.dart';
import '../../../rules/presentation/providers/rule_provider.dart';
import '../../domain/entities/anomaly.dart';
import '../providers/anomaly_provider.dart';

class EditAnomalyPage extends ConsumerStatefulWidget {
  const EditAnomalyPage({required this.anomaly, super.key});

  final Anomaly anomaly;

  @override
  ConsumerState<EditAnomalyPage> createState() => _EditAnomalyPageState();
}

class _EditAnomalyPageState extends ConsumerState<EditAnomalyPage> {
  late final TextEditingController _titleController;
  late final TextEditingController _descriptionController;
  late final TextEditingController _equipmentCodeController;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.anomaly.title);
    _descriptionController = TextEditingController(
      text: widget.anomaly.description,
    );
    _equipmentCodeController = TextEditingController(
      text: widget.anomaly.equipmentCode,
    );
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _equipmentCodeController.dispose();
    super.dispose();
  }

  Future<void> _save(RuleCatalog catalog) async {
    if (_titleController.text.trim().length < 4 ||
        _descriptionController.text.trim().length < 10) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Vérifiez le titre et la description de la panne.'),
        ),
      );
      return;
    }
    setState(() => _saving = true);
    try {
      final match = RuleEngine(catalog).match(
        category: widget.anomaly.category,
        incidentType: widget.anomaly.incidentType,
        description: _descriptionController.text,
      );
      await ref
          .read(anomalyActionsProvider)
          .update(
            widget.anomaly.copyWith(
              title: _titleController.text.trim(),
              description: _descriptionController.text.trim(),
              equipmentCode: _equipmentCodeController.text.trim(),
              criticality: match.criticality == null
                  ? Criticality.unknown
                  : Criticality.fromDatabase(match.criticality!),
              recommendation: match.recommendation,
              matchedRuleId: match.ruleId,
              matchScore: match.score,
            ),
          );
      if (mounted) Navigator.of(context).pop(true);
    } on Object catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Modification impossible : $error')),
        );
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final rules = ref.watch(ruleCatalogProvider);
    return Scaffold(
      appBar: AppBar(title: Text('Modifier ${widget.anomaly.reference}')),
      body: rules.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stackTrace) => const Center(
          child: Text('Les règles locales ne peuvent pas être chargées.'),
        ),
        data: (catalog) => ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  children: [
                    TextField(
                      controller: _titleController,
                      textCapitalization: TextCapitalization.sentences,
                      decoration: const InputDecoration(
                        labelText: 'Titre',
                        prefixIcon: Icon(Icons.title),
                      ),
                    ),
                    const SizedBox(height: 14),
                    TextField(
                      controller: _descriptionController,
                      minLines: 6,
                      maxLines: 10,
                      textCapitalization: TextCapitalization.sentences,
                      decoration: const InputDecoration(
                        labelText: 'Description détaillée',
                        alignLabelWithHint: true,
                        prefixIcon: Icon(Icons.notes_outlined),
                      ),
                    ),
                    const SizedBox(height: 14),
                    TextField(
                      controller: _equipmentCodeController,
                      decoration: const InputDecoration(
                        labelText: 'Code équipement',
                        prefixIcon: Icon(Icons.qr_code_outlined),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: _saving ? null : () => _save(catalog),
              icon: _saving
                  ? const SizedBox.square(
                      dimension: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.save_outlined),
              label: const Text('Enregistrer les modifications'),
            ),
          ],
        ),
      ),
    );
  }
}
