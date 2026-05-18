import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:projecttwo/core/theme/app_theme.dart';
import 'package:projecttwo/features/products/data/models/product.dart';
import 'package:projecttwo/features/products/presentation/bloc/product_bloc.dart';
import 'package:projecttwo/features/products/presentation/bloc/product_event.dart';
import 'package:projecttwo/features/products/presentation/bloc/product_state.dart';

class AddProductScreen extends StatefulWidget {
  const AddProductScreen({super.key});

  @override
  State<AddProductScreen> createState() => _AddProductScreenState();
}

class _AddProductScreenState extends State<AddProductScreen> {
  final _formKey    = GlobalKey<FormState>();
  final _titleCtrl  = TextEditingController();
  final _priceCtrl  = TextEditingController();
  final _descCtrl   = TextEditingController();
  final _imageCtrl  = TextEditingController();
  String _selectedCategory = 'electronics';

  static const List<String> _categories = [
    'electronics',
    'jewelery',
    "men's clothing",
    "women's clothing",
  ];

  @override
  void dispose() {
    _titleCtrl.dispose();
    _priceCtrl.dispose();
    _descCtrl.dispose();
    _imageCtrl.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;

    final product = Product(
      id:          0, // server assigns
      title:       _titleCtrl.text.trim(),
      price:       double.tryParse(_priceCtrl.text.trim()) ?? 0.0,
      description: _descCtrl.text.trim(),
      category:    _selectedCategory,
      image:       _imageCtrl.text.trim().isNotEmpty
          ? _imageCtrl.text.trim()
          : 'https://fakestoreapi.com/img/81fAn9...',
      rating:      const ProductRating(rate: 0.0, count: 0),
    );

    context.read<ProductBloc>().add(CreateProduct(product));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bgSurface,
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Add Product'),
            Text('Fill in the product details',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  color: Colors.white.withOpacity(0.55),
                )),
          ],
        ),
        toolbarHeight: 64,
      ),
      body: BlocConsumer<ProductBloc, ProductState>(
        listener: (context, state) {
          if (state is ProductOperationSuccess) {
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
          if (state is ProductsLoaded) {
            Navigator.pop(context);
          }
          if (state is ProductError) {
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
          final isLoading = state is ProductLoading;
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
                          color: AppTheme.borderLight,
                          width: 0.5),
                    ),
                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,
                      children: [
                        _Field(
                          label: 'PRODUCT TITLE',
                          controller: _titleCtrl,
                          hint: 'e.g. Wireless Earbuds Pro',
                          validator: (v) =>
                              v == null || v.isEmpty
                                  ? 'Title is required'
                                  : null,
                        ),
                        const SizedBox(height: 16),
                        const _Label('CATEGORY'),
                        const SizedBox(height: 6),
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius:
                                BorderRadius.circular(12),
                            border: Border.all(
                                color: AppTheme.borderLight,
                                width: 0.5),
                          ),
                          child: DropdownButtonHideUnderline(
                            child: DropdownButton<String>(
                              value: _selectedCategory,
                              isExpanded: true,
                              padding:
                                  const EdgeInsets.symmetric(
                                      horizontal: 16),
                              borderRadius:
                                  BorderRadius.circular(12),
                              items: _categories
                                  .map((c) =>
                                      DropdownMenuItem(
                                          value: c,
                                          child: Text(c)))
                                  .toList(),
                              onChanged: (v) => setState(
                                  () => _selectedCategory = v!),
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        _Field(
                          label: 'PRICE (USD)',
                          controller: _priceCtrl,
                          hint: 'e.g. 49.99',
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
                          label: 'IMAGE URL',
                          controller: _imageCtrl,
                          hint: 'https://example.com/img.jpg',
                        ),
                        const SizedBox(height: 16),
                        _Field(
                          label: 'DESCRIPTION',
                          controller: _descCtrl,
                          hint: 'Product details…',
                          maxLines: 4,
                          validator: (v) =>
                              v == null || v.isEmpty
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
                      child: isLoading
                          ? const SizedBox(
                              width: 22,
                              height: 22,
                              child: CircularProgressIndicator(
                                  color: Colors.white,
                                  strokeWidth: 2.5))
                          : const Text('Add Product'),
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

class _Field extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final String? hint;
  final TextInputType? keyboardType;
  final String? prefixText;
  final int maxLines;
  final String? Function(String?)? validator;

  const _Field({
    required this.label,
    required this.controller,
    this.hint,
    this.keyboardType,
    this.prefixText,
    this.maxLines = 1,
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
          keyboardType: keyboardType,
          maxLines: maxLines,
          validator: validator,
          decoration: InputDecoration(
            hintText: hint,
            prefixText: prefixText,
          ),
        ),
      ],
    );
  }
}

class _Label extends StatelessWidget {
  final String text;
  const _Label(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w500,
        color: Colors.black87,
        letterSpacing: 0.5,
      ),
    );
  }
}