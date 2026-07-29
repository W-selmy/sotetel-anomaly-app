import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../shared/enums/criticality.dart';
import '../../../rules/domain/entities/reference_catalog.dart';
import '../../../rules/domain/entities/rule_definition.dart';
import '../../../rules/domain/entities/rule_match_result.dart';
import '../../../rules/domain/services/rule_engine.dart';
import '../../../rules/presentation/providers/rule_provider.dart';
import '../providers/anomaly_provider.dart';

class CreateAnomalyPage extends ConsumerStatefulWidget {
  const CreateAnomalyPage({super.key});

  @override
  ConsumerState<CreateAnomalyPage> createState() => _CreateAnomalyPageState();
}

class _CreateAnomalyPageState extends ConsumerState<CreateAnomalyPage> {
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _customSiteController = TextEditingController();
  final _equipmentCodeController = TextEditingController();
  final _picker = ImagePicker();

  var _currentStep = 0;
  String? _siteId;
  String? _category;
  String? _incidentType;
  String? _equipmentType;
  Position? _position;
  final _photoPaths = <String>[];
  RuleMatchResult _match = RuleMatchResult.noMatch();
  bool _locating = false;
  bool _submitting = false;

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _customSiteController.dispose();
    _equipmentCodeController.dispose();
    super.dispose();
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  void _updateRecommendation(RuleCatalog catalog) {
    final category = _category;
    final incidentType = _incidentType;
    if (category == null || incidentType == null) {
      setState(() => _match = RuleMatchResult.noMatch());
      return;
    }
    setState(() {
      _match = RuleEngine(catalog).match(
        category: category,
        incidentType: incidentType,
        description: _descriptionController.text,
      );
    });
  }

  bool _validateStep(int step) {
    if (step == 0) {
      if (_siteId == null || _category == null || _incidentType == null) {
        _showMessage('Sélectionnez le site, la catégorie et le type de panne.');
        return false;
      }
      if (_siteId == 'OTHER' && _customSiteController.text.trim().isEmpty) {
        _showMessage('Indiquez le nom du site.');
        return false;
      }
    }
    if (step == 1) {
      if (_titleController.text.trim().length < 4) {
        _showMessage('Le titre doit contenir au moins 4 caractères.');
        return false;
      }
      if (_descriptionController.text.trim().length < 10) {
        _showMessage('Décrivez la panne avec au moins 10 caractères.');
        return false;
      }
    }
    return true;
  }

  Future<void> _captureLocation() async {
    setState(() => _locating = true);
    try {
      if (!await Geolocator.isLocationServiceEnabled()) {
        _showMessage('Activez la localisation de l’appareil.');
        return;
      }
      var permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        _showMessage(
          permission == LocationPermission.deniedForever
              ? 'Autorisez la localisation depuis les réglages Android.'
              : 'Permission de localisation refusée.',
        );
        return;
      }
      final position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
          timeLimit: Duration(seconds: 20),
        ),
      );
      if (mounted) {
        setState(() => _position = position);
      }
    } on Object {
      if (mounted) {
        _showMessage('La position n’a pas pu être obtenue.');
      }
    } finally {
      if (mounted) {
        setState(() => _locating = false);
      }
    }
  }

  Future<void> _addPhoto() async {
    if (_photoPaths.length >= 4) {
      _showMessage('Quatre photos maximum par anomalie.');
      return;
    }
    final source = await showModalBottomSheet<ImageSource>(
      context: context,
      builder: (context) => SafeArea(
        child: Wrap(
          children: [
            ListTile(
              leading: const Icon(Icons.camera_alt_outlined),
              title: const Text('Prendre une photo'),
              onTap: () => Navigator.pop(context, ImageSource.camera),
            ),
            ListTile(
              leading: const Icon(Icons.photo_library_outlined),
              title: const Text('Choisir dans la galerie'),
              onTap: () => Navigator.pop(context, ImageSource.gallery),
            ),
          ],
        ),
      ),
    );
    if (source == null) return;
    try {
      final photo = await _picker.pickImage(
        source: source,
        imageQuality: 82,
        maxWidth: 1920,
      );
      if (photo != null && mounted) {
        setState(() => _photoPaths.add(photo.path));
      }
    } on Object {
      if (mounted) _showMessage('Impossible d’ajouter cette photo.');
    }
  }

  Future<void> _submit(RuleCatalog catalog) async {
    if (!_validateStep(0) || !_validateStep(1)) return;
    _updateRecommendation(catalog);
    setState(() => _submitting = true);
    try {
      final result = RuleEngine(catalog).match(
        category: _category!,
        incidentType: _incidentType!,
        description: _descriptionController.text,
      );
      await ref
          .read(anomalyActionsProvider)
          .create(
            CreateAnomalyInput(
              siteId: _siteId!,
              customSiteName: _siteId == 'OTHER'
                  ? _customSiteController.text.trim()
                  : null,
              equipmentType: _equipmentType,
              equipmentCode: _equipmentCodeController.text.trim().isEmpty
                  ? null
                  : _equipmentCodeController.text.trim(),
              title: _titleController.text,
              description: _descriptionController.text,
              category: _category!,
              incidentType: _incidentType!,
              criticality: result.criticality == null
                  ? Criticality.unknown
                  : Criticality.fromDatabase(result.criticality!),
              recommendation: result.recommendation,
              matchedRuleId: result.ruleId,
              matchScore: result.score,
              latitude: _position?.latitude,
              longitude: _position?.longitude,
              locationAccuracy: _position?.accuracy,
              locationCapturedAtUtc:
                  _position?.timestamp.toUtc() ?? DateTime.now().toUtc(),
              pendingPhotoPaths: List.unmodifiable(_photoPaths),
            ),
          );
      if (mounted) Navigator.of(context).pop(true);
    } on Object catch (error) {
      if (mounted) _showMessage('Enregistrement impossible : $error');
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final references = ref.watch(referenceCatalogProvider);
    final rules = ref.watch(ruleCatalogProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Nouvelle anomalie')),
      body: references.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stackTrace) => const _LoadError(),
        data: (referenceCatalog) => rules.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (error, stackTrace) => const _LoadError(),
          data: (ruleCatalog) => Stepper(
            currentStep: _currentStep,
            onStepTapped: (step) {
              if (step <= _currentStep || _validateStep(_currentStep)) {
                setState(() => _currentStep = step);
              }
            },
            onStepContinue: () {
              if (!_validateStep(_currentStep)) return;
              if (_currentStep == 1) _updateRecommendation(ruleCatalog);
              if (_currentStep < 3) {
                setState(() => _currentStep++);
              } else {
                _submit(ruleCatalog);
              }
            },
            onStepCancel: _currentStep == 0
                ? null
                : () => setState(() => _currentStep--),
            controlsBuilder: (context, details) => Padding(
              padding: const EdgeInsets.only(top: 20),
              child: Row(
                children: [
                  FilledButton(
                    onPressed: _submitting ? null : details.onStepContinue,
                    child: _submitting && _currentStep == 3
                        ? const SizedBox.square(
                            dimension: 20,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : Text(_currentStep == 3 ? 'Enregistrer' : 'Continuer'),
                  ),
                  if (_currentStep > 0) ...[
                    const SizedBox(width: 8),
                    TextButton(
                      onPressed: _submitting ? null : details.onStepCancel,
                      child: const Text('Retour'),
                    ),
                  ],
                ],
              ),
            ),
            steps: [
              Step(
                title: const Text('Identification'),
                subtitle: const Text('Site et type de panne'),
                isActive: _currentStep >= 0,
                content: _IdentificationStep(
                  catalog: referenceCatalog,
                  ruleCatalog: ruleCatalog,
                  siteId: _siteId,
                  category: _category,
                  incidentType: _incidentType,
                  customSiteController: _customSiteController,
                  onSiteChanged: (value) => setState(() => _siteId = value),
                  onCategoryChanged: (value) {
                    final types = _incidentTypes(ruleCatalog, value);
                    setState(() {
                      _category = value;
                      _incidentType = types.isEmpty
                          ? 'OTHER'
                          : types.first.incidentType;
                    });
                  },
                  onIncidentChanged: (value) =>
                      setState(() => _incidentType = value),
                ),
              ),
              Step(
                title: const Text('Diagnostic'),
                subtitle: const Text('Description du technicien'),
                isActive: _currentStep >= 1,
                content: Column(
                  children: [
                    TextField(
                      controller: _titleController,
                      textCapitalization: TextCapitalization.sentences,
                      decoration: const InputDecoration(
                        labelText: 'Titre de l’anomalie',
                        prefixIcon: Icon(Icons.title),
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: _descriptionController,
                      minLines: 5,
                      maxLines: 8,
                      textCapitalization: TextCapitalization.sentences,
                      decoration: const InputDecoration(
                        labelText: 'Description détaillée',
                        alignLabelWithHint: true,
                        prefixIcon: Icon(Icons.notes_outlined),
                        helperText:
                            'Décrivez les symptômes observés sur le terrain.',
                      ),
                    ),
                  ],
                ),
              ),
              Step(
                title: const Text('Contexte'),
                subtitle: const Text('Équipement, GPS et photos'),
                isActive: _currentStep >= 2,
                content: _ContextStep(
                  catalog: referenceCatalog,
                  equipmentType: _equipmentType,
                  equipmentCodeController: _equipmentCodeController,
                  position: _position,
                  locating: _locating,
                  photoPaths: _photoPaths,
                  onEquipmentChanged: (value) =>
                      setState(() => _equipmentType = value),
                  onCaptureLocation: _captureLocation,
                  onAddPhoto: _addPhoto,
                  onRemovePhoto: (index) =>
                      setState(() => _photoPaths.removeAt(index)),
                ),
              ),
              Step(
                title: const Text('Recommandation'),
                subtitle: const Text('Vérification avant enregistrement'),
                isActive: _currentStep >= 3,
                content: _RecommendationStep(
                  match: _match,
                  criticality: _match.criticality == null
                      ? Criticality.unknown
                      : Criticality.fromDatabase(_match.criticality!),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  static List<RuleDefinition> _incidentTypes(
    RuleCatalog catalog,
    String? category,
  ) {
    final seen = <String>{};
    return [
      for (final rule in catalog.rules)
        if (rule.enabled &&
            rule.category == category &&
            seen.add(rule.incidentType))
          rule,
    ];
  }
}

class _IdentificationStep extends StatelessWidget {
  const _IdentificationStep({
    required this.catalog,
    required this.ruleCatalog,
    required this.siteId,
    required this.category,
    required this.incidentType,
    required this.customSiteController,
    required this.onSiteChanged,
    required this.onCategoryChanged,
    required this.onIncidentChanged,
  });

  final ReferenceCatalog catalog;
  final RuleCatalog ruleCatalog;
  final String? siteId;
  final String? category;
  final String? incidentType;
  final TextEditingController customSiteController;
  final ValueChanged<String?> onSiteChanged;
  final ValueChanged<String?> onCategoryChanged;
  final ValueChanged<String?> onIncidentChanged;

  @override
  Widget build(BuildContext context) {
    final types = _CreateAnomalyPageState._incidentTypes(ruleCatalog, category);
    return Column(
      children: [
        DropdownButtonFormField<String>(
          initialValue: siteId,
          decoration: const InputDecoration(
            labelText: 'Site',
            prefixIcon: Icon(Icons.location_city_outlined),
          ),
          items: [
            for (final option in catalog.sites)
              DropdownMenuItem(value: option.id, child: Text(option.label)),
          ],
          onChanged: onSiteChanged,
        ),
        if (siteId == 'OTHER') ...[
          const SizedBox(height: 12),
          TextField(
            controller: customSiteController,
            decoration: const InputDecoration(
              labelText: 'Nom du site',
              prefixIcon: Icon(Icons.edit_location_alt_outlined),
            ),
          ),
        ],
        const SizedBox(height: 12),
        DropdownButtonFormField<String>(
          initialValue: category,
          decoration: const InputDecoration(
            labelText: 'Catégorie',
            prefixIcon: Icon(Icons.category_outlined),
          ),
          items: [
            for (final option in catalog.categories)
              DropdownMenuItem(value: option.id, child: Text(option.label)),
          ],
          onChanged: onCategoryChanged,
        ),
        const SizedBox(height: 12),
        DropdownButtonFormField<String>(
          initialValue: types.any((rule) => rule.incidentType == incidentType)
              ? incidentType
              : null,
          decoration: const InputDecoration(
            labelText: 'Type de panne',
            prefixIcon: Icon(Icons.report_problem_outlined),
          ),
          items: types.isEmpty
              ? const [
                  DropdownMenuItem(
                    value: 'OTHER',
                    child: Text('Autre anomalie'),
                  ),
                ]
              : [
                  for (final rule in types)
                    DropdownMenuItem(
                      value: rule.incidentType,
                      child: Text(rule.title),
                    ),
                ],
          onChanged: onIncidentChanged,
        ),
      ],
    );
  }
}

class _ContextStep extends StatelessWidget {
  const _ContextStep({
    required this.catalog,
    required this.equipmentType,
    required this.equipmentCodeController,
    required this.position,
    required this.locating,
    required this.photoPaths,
    required this.onEquipmentChanged,
    required this.onCaptureLocation,
    required this.onAddPhoto,
    required this.onRemovePhoto,
  });

  final ReferenceCatalog catalog;
  final String? equipmentType;
  final TextEditingController equipmentCodeController;
  final Position? position;
  final bool locating;
  final List<String> photoPaths;
  final ValueChanged<String?> onEquipmentChanged;
  final VoidCallback onCaptureLocation;
  final VoidCallback onAddPhoto;
  final ValueChanged<int> onRemovePhoto;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        DropdownButtonFormField<String>(
          initialValue: equipmentType,
          decoration: const InputDecoration(
            labelText: 'Type d’équipement (facultatif)',
            prefixIcon: Icon(Icons.router_outlined),
          ),
          items: [
            for (final option in catalog.equipmentTypes)
              DropdownMenuItem(value: option.id, child: Text(option.label)),
          ],
          onChanged: onEquipmentChanged,
        ),
        const SizedBox(height: 12),
        TextField(
          controller: equipmentCodeController,
          decoration: const InputDecoration(
            labelText: 'Code équipement (facultatif)',
            prefixIcon: Icon(Icons.qr_code_outlined),
          ),
        ),
        const SizedBox(height: 16),
        OutlinedButton.icon(
          onPressed: locating ? null : onCaptureLocation,
          icon: locating
              ? const SizedBox.square(
                  dimension: 18,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : Icon(position == null ? Icons.my_location : Icons.check_circle),
          label: Text(
            position == null
                ? 'Capturer la position GPS'
                : '${position!.latitude.toStringAsFixed(5)}, '
                      '${position!.longitude.toStringAsFixed(5)}',
          ),
        ),
        const SizedBox(height: 12),
        OutlinedButton.icon(
          onPressed: photoPaths.length >= 4 ? null : onAddPhoto,
          icon: const Icon(Icons.add_a_photo_outlined),
          label: Text('Ajouter une photo (${photoPaths.length}/4)'),
        ),
        if (photoPaths.isNotEmpty) ...[
          const SizedBox(height: 12),
          SizedBox(
            height: 92,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: photoPaths.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (context, index) => Stack(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.file(
                      File(photoPaths[index]),
                      width: 92,
                      height: 92,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Positioned(
                    top: 4,
                    right: 4,
                    child: IconButton.filledTonal(
                      constraints: const BoxConstraints.tightFor(
                        width: 32,
                        height: 32,
                      ),
                      padding: EdgeInsets.zero,
                      onPressed: () => onRemovePhoto(index),
                      icon: const Icon(Icons.close, size: 18),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ],
    );
  }
}

class _RecommendationStep extends StatelessWidget {
  const _RecommendationStep({required this.match, required this.criticality});

  final RuleMatchResult match;
  final Criticality criticality;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: match.matched
            ? colors.primaryContainer
            : colors.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                match.matched
                    ? Icons.auto_awesome_outlined
                    : Icons.manage_search,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  match.matched
                      ? 'Recommandation prédéfinie'
                      : 'Diagnostic manuel requis',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text('Criticité : ${criticality.label}'),
          const SizedBox(height: 8),
          Text(match.recommendation),
          if (match.matched) ...[
            const SizedBox(height: 12),
            Text(
              'Règle ${match.ruleId} • score ${match.score.round()}',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ],
      ),
    );
  }
}

class _LoadError extends StatelessWidget {
  const _LoadError();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Padding(
        padding: EdgeInsets.all(24),
        child: Text(
          'Impossible de charger les fichiers de configuration locaux.',
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
