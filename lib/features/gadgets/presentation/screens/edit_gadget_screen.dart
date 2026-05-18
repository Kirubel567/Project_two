import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:projecttwo/core/theme/app_theme.dart';
import 'package:projecttwo/features/gadgets/data/models/gadget.dart';
import 'package:projecttwo/features/gadgets/presentation/bloc/gadget_bloc.dart';
import 'package:projecttwo/features/gadgets/presentation/bloc/gadget_event.dart';
import 'package:projecttwo/features/gadgets/presentation/bloc/gadget_state.dart';

class EditGadgetScreen extends StatefulWidget {
  final Gadget gadget;
  const EditGadgetScreen({super.key, required this.gadget});

  @override
  State<EditGadgetScreen> createState() => _EditGadgetScreenState();
}

class _EditGadgetScreenState extends State<EditGadgetScreen> {
  final _formKey   = GlobalKey<FormState>();
  late TextEditingController _nameCtrl;
  late TextEditingController _priceCtrl;
  late TextEditingController _yearCtrl;
  late TextEditingController _descCtrl;
  late String _selectedCategory;

  final List<String> _categories = [
    'Laptop', 'Phone', 'Tablet', 'Wearable', 'Other',
  ];

  @override
  void initState() {
    super.initState();
    _nameCtrl  = TextEditingController(text: widget.gadget.name);
    _priceCtrl = TextEditingController(
        text: widget.gadget.data.price.toString());
    _yearCtrl  = TextEditingController(
        text: widget.gadget.data.year.toString());
    _descCtrl  = TextEditingController(
        text: widget.gadget.data.description);
    _selectedCategory = _categories.contains(widget.gadget.data.category)
        ? widget.gadget.data.category
        : 'Other';
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _priceCtrl.dispose();
    _yearCtrl.dispose();
    _descCtrl.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;

    final updated = Gadget(
      id: widget.gadget.id,
      name: _nameCtrl.text.trim(),
      data: GadgetData(
        year:        int.tryParse(_yearCtrl.text.trim()) ??
            widget.gadget.data.year,
        price:       double.tryParse(_priceCtrl.text.trim()) ??
            widget.gadget.data.price,
        category:    _selectedCategory,
        description: _descCtrl.text.trim(),
      ),
    );

    context.read<GadgetBloc>().add(UpdateGadget(widget.gadget.id, updated));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bgSurface,
      appBar: AppBar(
        backgroundColor: const Color(0xFF1A3A2E),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Edit Gadget'),
            Text('Update the gadget information',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  color: Colors.white.withOpacity(0.55),
                )),
          ],
        ),
        toolbarHeight: 64,
      ),
      body: BlocConsumer<GadgetBloc, GadgetState>(
        listener: (context, state) {
          if (state is GadgetOperationSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Row(children: [
                  const Icon(Icons.check_circle_outline,
                      color: Colors.white),
                  const SizedBox(width: 10),
                  Text(state.message),
                ]),
                backgroundColor: const Color(0xFF065F46),
                behavior: SnackBarBehavior.floating,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
                margin: const EdgeInsets.all(16),
              ),
            );
          }
          if (state is GadgetDetailLoaded) {
            Navigator.pop(context);
          }
          if (state is GadgetError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('Error: ${state.message}'),
                backgroundColor: AppTheme.dangerRed,
                behavior: SnackBarBehavior.floating,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
                margin: const EdgeInsets.all(16),
              ),
            );
          }
        },
        builder: (context, state) {
          final isLoading = state is GadgetLoading;
          return SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: AppTheme.bgCard,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                          color: AppTheme.borderLight, width: 0.5),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _Field(
                          label: 'GADGET NAME',
                          controller: _nameCtrl,
                          hint: 'Gadget name',
                          validator: (v) => v == null || v.isEmpty
                              ? 'Name is required'
                              : null,
                        ),
                        const SizedBox(height: 16),
                        const _Label('CATEGORY'),
                        const SizedBox(height: 6),
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                                color: AppTheme.borderLight,
                                width: 0.5),
                          ),
                          child: DropdownButtonHideUnderline(
                            child: DropdownButton<String>(
                              value: _selectedCategory,
                              isExpanded: true,
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 16),
                              borderRadius: BorderRadius.circular(12),
                              items: _categories
                                  .map((c) => DropdownMenuItem(
                                        value: c,
                                        child: Text(c),
                                      ))
                                  .toList(),
                              onChanged: (v) =>
                                  setState(() => _selectedCategory = v!),
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        _Field(
                          label: 'PRICE (USD)',
                          controller: _priceCtrl,
                          hint: '0.00',
                          keyboardType: TextInputType.number,
                          prefixText: '\$ ',
                          validator: (v) {
                            if (v == null || v.isEmpty)
                              return 'Price is required';
                            if (double.tryParse(v) == null)
                              return 'Enter a valid number';
                            return null;
                          },
                        ),
                        const SizedBox(height: 16),
                        _Field(
                          label: 'RELEASE YEAR',
                          controller: _yearCtrl,
                          hint: '2024',
                          keyboardType: TextInputType.number,
                          validator: (v) {
                            if (v == null || v.isEmpty)
                              return 'Year is required';
                            if (int.tryParse(v) == null)
                              return 'Enter a valid year';
                            return null;
                          },
                        ),
                        const SizedBox(height: 16),
                        _Field(
                          label: 'DESCRIPTION',
                          controller: _descCtrl,
                          hint: 'Specs, features…',
                          maxLines: 4,
                          validator: (v) => v == null || v.isEmpty
                              ? 'Description is required'
                              : null,
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 24),

                  SizedBox(
                    width: double.infinity,
                    height: 54,
                    child: ElevatedButton(
                      onPressed: isLoading ? null : _submit,
                      style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF1A3A2E)),
                      child: isLoading
                          ? const SizedBox(
                              width: 22, height: 22,
                              child: CircularProgressIndicator(
                                  color: Colors.white,
                                  strokeWidth: 2.5))
                          : const Text('Save Changes'),
                    ),
                  ),
                  const SizedBox(height: 32),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

// ── Shared form widgets (local to this feature) ────────────────────────────

class _Label extends StatelessWidget {
  final String text;
  const _Label(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(text,
        style: const TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w700,
          letterSpacing: 1.0,
          color: AppTheme.textMuted,
        ));
  }
}

class _Field extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final String hint;
  final int maxLines;
  final TextInputType? keyboardType;
  final String? prefixText;
  final String? Function(String?)? validator;

  const _Field({
    required this.label,
    required this.controller,
    required this.hint,
    this.maxLines = 1,
    this.keyboardType,
    this.prefixText,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _Label(label),
        const SizedBox(height: 6),
        TextFormField(
          controller: controller,
          maxLines: maxLines,
          keyboardType: keyboardType,
          validator: validator,
          style: const TextStyle(
              fontSize: 15,
              color: AppTheme.textPrimary,
              fontWeight: FontWeight.w500),
          decoration: InputDecoration(
            hintText: hint,
            prefixText: prefixText,
            hintStyle: const TextStyle(
                color: AppTheme.textMuted,
                fontWeight: FontWeight.w400,
                fontSize: 14),
          ),
        ),
      ],
    );
  }
}