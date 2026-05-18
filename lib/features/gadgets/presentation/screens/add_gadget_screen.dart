import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:projecttwo/core/theme/app_theme.dart';
import 'package:projecttwo/features/gadgets/data/models/gadget.dart';
import 'package:projecttwo/features/gadgets/presentation/bloc/gadget_bloc.dart';
import 'package:projecttwo/features/gadgets/presentation/bloc/gadget_event.dart';
import 'package:projecttwo/features/gadgets/presentation/bloc/gadget_state.dart';

class AddGadgetScreen extends StatefulWidget {
  const AddGadgetScreen({super.key});

  @override
  State<AddGadgetScreen> createState() => _AddGadgetScreenState();
}

class _AddGadgetScreenState extends State<AddGadgetScreen> {
  final _formKey   = GlobalKey<FormState>();
  final _nameCtrl  = TextEditingController();
  final _priceCtrl = TextEditingController();
  final _yearCtrl  = TextEditingController(
      text: DateTime.now().year.toString());
  final _descCtrl  = TextEditingController();
  String _selectedCategory = 'Laptop';

  final List<String> _categories = [
    'Laptop', 'Phone', 'Tablet', 'Wearable', 'Other',
  ];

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

    final gadget = Gadget(
      id: '',
      name: _nameCtrl.text.trim(),
      data: GadgetData(
        year:        int.tryParse(_yearCtrl.text.trim()) ??
            DateTime.now().year,
        price:       double.tryParse(_priceCtrl.text.trim()) ?? 0.0,
        category:    _selectedCategory,
        description: _descCtrl.text.trim(),
      ),
    );

    context.read<GadgetBloc>().add(CreateGadget(gadget));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bgSurface,
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Add Gadget'),
            Text('Fill in the details below',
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
          if (state is GadgetsLoaded) {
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
                  // ── Form card ──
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
                          hint: 'e.g. MacBook Pro 16"',
                          validator: (v) => v == null || v.isEmpty
                              ? 'Name is required'
                              : null,
                        ),
                        const SizedBox(height: 16),

                        // Category dropdown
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
                          hint: 'e.g. 1299.99',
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

                  // ── Submit button ──
                  SizedBox(
                    width: double.infinity,
                    height: 54,
                    child: ElevatedButton(
                      onPressed: isLoading ? null : _submit,
                      child: isLoading
                          ? const SizedBox(
                              width: 22, height: 22,
                              child: CircularProgressIndicator(
                                  color: Colors.white,
                                  strokeWidth: 2.5))
                          : const Text('Add Gadget'),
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