import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:saferent/core/theme/saferent_colors.dart';
import '../../domain/entities/listing_entity.dart';
import '../../domain/repositories/listing_repository.dart';
import '../providers/listings_providers.dart';

class CreateListingPage extends ConsumerStatefulWidget {
  const CreateListingPage({super.key});

  @override
  ConsumerState<CreateListingPage> createState() => _CreateListingPageState();
}

class _CreateListingPageState extends ConsumerState<CreateListingPage> {
  final _formKey = GlobalKey<FormState>();

  void _nextStep() {
    final formState = ref.read(createListingFormProvider);
    if (formState.currentStep < 3) {
      if (formState.currentStep == 0 ||
          formState.currentStep == 1 ||
          formState.currentStep == 2) {
        if (!_formKey.currentState!.validate()) return;
        _formKey.currentState!.save();
      }
      ref.read(createListingFormProvider.notifier).nextStep();
    } else {
      _submit();
    }
  }

  void _prevStep() {
    final formState = ref.read(createListingFormProvider);
    if (formState.currentStep > 0) {
      ref.read(createListingFormProvider.notifier).prevStep();
    } else {
      context.pop();
    }
  }

  Future<void> _submit() async {
    final notifier = ref.read(createListingProvider.notifier);
    final formState = ref.read(createListingFormProvider);

    final params = CreateListingParams(
      categoryId: formState.categoryId,
      title: formState.title,
      description: formState.description,
      condition: formState.condition,
      dailyPrice: formState.dailyPrice,
      weeklyPrice: formState.weeklyPrice,
      depositAmount: formState.depositAmount,
      locationCity: formState.city,
      locationState: formState.stateStr,
      imagePaths: formState.imagePaths.isEmpty
          ? ['https://via.placeholder.com/400']
          : formState.imagePaths,
    );

    await notifier.createListing(params);
    if (!mounted) return;

    final uploadState = ref.read(createListingProvider);
    if (!uploadState.hasError) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('¡Publicación creada!')));
      context.go('/home/explore');
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Error: ${uploadState.error}')));
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<SafeRentColors>()!;
    final createListingState = ref.watch(createListingProvider);
    final formState = ref.watch(createListingFormProvider);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Nueva publicación'),
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: colors.darkMaroon),
          onPressed: _prevStep,
        ),
      ),
      body: createListingState.isLoading
          ? const Center(child: CircularProgressIndicator())
          : Form(
              key: _formKey,
              child: Column(
                children: [
                  LinearProgressIndicator(
                    value: (formState.currentStep + 1) / 4,
                    backgroundColor: colors.rose100,
                    color: colors.darkMaroon,
                  ),
                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.all(24),
                      child: _buildCurrentStep(colors, formState),
                    ),
                  ),
                  _buildBottomBar(colors, formState.currentStep),
                ],
              ),
            ),
    );
  }

  Widget _buildCurrentStep(
    SafeRentColors colors,
    CreateListingFormState formState,
  ) {
    switch (formState.currentStep) {
      case 0:
        return _buildStep1(colors, formState);
      case 1:
        return _buildStep2(colors, formState);
      case 2:
        return _buildStep3(colors, formState);
      case 3:
        return _buildStep4(colors, formState);
      default:
        return const SizedBox();
    }
  }

  Widget _buildStep1(SafeRentColors colors, CreateListingFormState formState) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Básico',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 24),
        TextFormField(
          decoration: const InputDecoration(labelText: 'Título del artículo'),
          initialValue: formState.title,
          validator: (v) => v!.isEmpty ? 'Requerido' : null,
          onSaved: (v) => ref
              .read(createListingFormProvider.notifier)
              .updateField(title: v!),
        ),
        const SizedBox(height: 16),
        TextFormField(
          decoration: const InputDecoration(labelText: 'Descripción'),
          initialValue: formState.description,
          maxLines: 4,
          validator: (v) => v!.isEmpty ? 'Requerido' : null,
          onSaved: (v) => ref
              .read(createListingFormProvider.notifier)
              .updateField(description: v!),
        ),
        const SizedBox(height: 16),
        DropdownButtonFormField<String>(
          initialValue: formState.categoryId,
          decoration: const InputDecoration(labelText: 'Categoría'),
          items: const [
            DropdownMenuItem(value: '1', child: Text('Herramientas')),
            DropdownMenuItem(value: '2', child: Text('Electrónica')),
          ],
          onChanged: (v) => ref
              .read(createListingFormProvider.notifier)
              .updateField(categoryId: v!),
        ),
        const SizedBox(height: 24),
        const Text('Condición', style: TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          children: ListingCondition.values.map((c) {
            return ChoiceChip(
              label: Text(c.label),
              selected: formState.condition == c,
              onSelected: (sel) {
                if (sel) {
                  ref
                      .read(createListingFormProvider.notifier)
                      .updateField(condition: c);
                }
              },
              selectedColor: colors.rose200,
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildStep2(SafeRentColors colors, CreateListingFormState formState) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Precio',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 24),
        TextFormField(
          decoration: const InputDecoration(labelText: 'Precio por día (MXN)'),
          initialValue: formState.dailyPrice > 0
              ? formState.dailyPrice.toString()
              : '',
          keyboardType: TextInputType.number,
          validator: (v) => v!.isEmpty ? 'Requerido' : null,
          onSaved: (v) => ref
              .read(createListingFormProvider.notifier)
              .updateField(dailyPrice: double.tryParse(v!) ?? 0),
          onChanged: (v) {
            final val = double.tryParse(v) ?? 0;
            ref
                .read(createListingFormProvider.notifier)
                .updateField(dailyPrice: val);
          },
        ),
        const SizedBox(height: 16),
        TextFormField(
          decoration: const InputDecoration(
            labelText: 'Precio por semana (Opcional)',
          ),
          initialValue: formState.weeklyPrice?.toString() ?? '',
          keyboardType: TextInputType.number,
          onSaved: (v) {
            if (v!.isEmpty) {
              ref
                  .read(createListingFormProvider.notifier)
                  .updateField(clearWeeklyPrice: true);
            } else {
              ref
                  .read(createListingFormProvider.notifier)
                  .updateField(weeklyPrice: double.tryParse(v));
            }
          },
        ),
        const SizedBox(height: 16),
        TextFormField(
          decoration: const InputDecoration(
            labelText: 'Depósito en garantía (MXN)',
          ),
          initialValue: formState.depositAmount > 0
              ? formState.depositAmount.toString()
              : '',
          keyboardType: TextInputType.number,
          validator: (v) => v!.isEmpty ? 'Requerido' : null,
          onSaved: (v) => ref
              .read(createListingFormProvider.notifier)
              .updateField(depositAmount: double.tryParse(v!) ?? 0),
        ),
        const SizedBox(height: 32),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: colors.rose100,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Ejemplo total (3 días):',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              Text(
                '\$${(formState.dailyPrice * 3).toStringAsFixed(2)} MXN',
                style: TextStyle(
                  color: colors.darkMaroon,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildStep3(SafeRentColors colors, CreateListingFormState formState) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Ubicación',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 24),
        TextFormField(
          decoration: const InputDecoration(labelText: 'Ciudad'),
          initialValue: formState.city,
          validator: (v) => v!.isEmpty ? 'Requerido' : null,
          onSaved: (v) => ref
              .read(createListingFormProvider.notifier)
              .updateField(city: v!),
        ),
        const SizedBox(height: 16),
        TextFormField(
          decoration: const InputDecoration(labelText: 'Estado'),
          initialValue: formState.stateStr,
          validator: (v) => v!.isEmpty ? 'Requerido' : null,
          onSaved: (v) => ref
              .read(createListingFormProvider.notifier)
              .updateField(stateStr: v!),
        ),
      ],
    );
  }

  Widget _buildStep4(SafeRentColors colors, CreateListingFormState formState) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Fotos',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        Text(
          'Añade fotos claras de tu artículo.',
          style: TextStyle(color: colors.textMuted),
        ),
        const SizedBox(height: 24),
        InkWell(
          onTap: () {
            ref
                .read(createListingFormProvider.notifier)
                .addImage('https://via.placeholder.com/400');
          },
          child: Container(
            height: 120,
            width: double.infinity,
            decoration: BoxDecoration(
              border: Border.all(
                color: colors.rose300,
                style: BorderStyle.solid,
              ),
              borderRadius: BorderRadius.circular(12),
              color: colors.rose100,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.add_a_photo, color: colors.darkMaroon, size: 32),
                const SizedBox(height: 8),
                Text('Añadir foto', style: TextStyle(color: colors.darkMaroon)),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        if (formState.imagePaths.isNotEmpty)
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: formState.imagePaths
                .map(
                  (path) => Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      image: DecorationImage(
                        image: NetworkImage(path),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                )
                .toList(),
          ),
      ],
    );
  }

  Widget _buildBottomBar(SafeRentColors colors, int currentStep) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 4,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Row(
        children: [
          if (currentStep > 0)
            TextButton(
              onPressed: _prevStep,
              child: Text(
                'Anterior',
                style: TextStyle(color: colors.textMuted),
              ),
            ),
          const Spacer(),
          ElevatedButton(
            onPressed: _nextStep,
            style: ElevatedButton.styleFrom(
              backgroundColor: colors.darkMaroon,
              foregroundColor: Colors.white,
            ),
            child: Text(currentStep == 3 ? 'Publicar' : 'Siguiente'),
          ),
        ],
      ),
    );
  }
}
