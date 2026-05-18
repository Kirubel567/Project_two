import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:projecttwo/core/theme/app_theme.dart';
import 'package:projecttwo/features/products/presentation/bloc/product_bloc.dart';
import 'package:projecttwo/features/products/presentation/bloc/product_event.dart';
import 'package:projecttwo/features/products/presentation/bloc/product_state.dart';
import 'edit_product_screen.dart';

class ProductDetailScreen extends StatefulWidget {
  final int productId;
  const ProductDetailScreen({super.key, required this.productId});

  @override
  State<ProductDetailScreen> createState() =>
      _ProductDetailScreenState();
}

class _ProductDetailScreenState
    extends State<ProductDetailScreen> {
  @override
  void initState() {
    super.initState();
    context
        .read<ProductBloc>()
        .add(LoadProduct(widget.productId));
  }

  Future<void> _confirmDelete(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20)),
        title: const Text('Delete product?',
            style: TextStyle(
                fontWeight: FontWeight.w700, fontSize: 18)),
        content: const Text('This action cannot be undone.',
            style: TextStyle(color: AppTheme.textSecondary)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel',
                style:
                    TextStyle(color: AppTheme.textSecondary)),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.dangerRed,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10)),
            ),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (confirmed == true && context.mounted) {
      context
          .read<ProductBloc>()
          .add(DeleteProduct(widget.productId));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bgSurface,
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
        },
        builder: (context, state) {
          if (state is ProductLoading) {
            return const Center(
              child: CircularProgressIndicator(
                  color: AppTheme.headerDark, strokeWidth: 2),
            );
          }
          if (state is ProductError) {
            return Center(
              child: Text('Error: ${state.message}',
                  style: const TextStyle(
                      color: AppTheme.dangerRed)));
          }
          if (state is ProductDetailLoaded) {
            final product = state.product;

            return Stack(
              children: [
                CustomScrollView(
                  slivers: [
                    // ── Hero image AppBar ──
                    SliverAppBar(
                      expandedHeight: 300,
                      pinned: true,
                      backgroundColor: AppTheme.headerDark,
                      leading: GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: Container(
                          margin: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color:
                                Colors.white.withOpacity(0.9),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.arrow_back_ios_new_rounded,
                            color: AppTheme.headerDark,
                            size: 18,
                          ),
                        ),
                      ),
                      flexibleSpace: FlexibleSpaceBar(
                        background: Container(
                          color: Colors.white,
                          padding: const EdgeInsets.all(24),
                          child: CachedNetworkImage(
                            imageUrl: product.image,
                            fit: BoxFit.contain,
                            placeholder: (_, __) => const Center(
                              child: CircularProgressIndicator(
                                  strokeWidth: 1.5,
                                  color: AppTheme.textMuted),
                            ),
                            errorWidget: (_, __, ___) =>
                                const Icon(
                                    Icons.broken_image_outlined,
                                    size: 64,
                                    color: AppTheme.textMuted),
                          ),
                        ),
                      ),
                    ),

                    // ── Detail content ──
                    SliverToBoxAdapter(
                      child: Container(
                        color: AppTheme.bgSurface,
                        padding: const EdgeInsets.fromLTRB(
                            20, 24, 20, 120),
                        child: Column(
                          crossAxisAlignment:
                              CrossAxisAlignment.start,
                          children: [
                            // Category + rating row
                            Row(
                              children: [
                                Container(
                                  padding:
                                      const EdgeInsets.symmetric(
                                          horizontal: 10,
                                          vertical: 5),
                                  decoration: BoxDecoration(
                                    color: AppTheme.categoryBg(
                                        product.category),
                                    borderRadius:
                                        BorderRadius.circular(20),
                                  ),
                                  child: Text(product.category,
                                      style: TextStyle(
                                        fontSize: 11,
                                        fontWeight:
                                            FontWeight.w700,
                                        color: AppTheme
                                            .categoryText(
                                                product.category),
                                      )),
                                ),
                                const Spacer(),
                                const Icon(Icons.star_rounded,
                                    size: 16,
                                    color: AppTheme.accentAmber),
                                const SizedBox(width: 4),
                                Text(
                                  '${product.rating.rate} (${product.rating.count})',
                                  style: const TextStyle(
                                      fontSize: 12,
                                      color:
                                          AppTheme.textSecondary,
                                      fontWeight:
                                          FontWeight.w600),
                                ),
                              ],
                            ),
                            const SizedBox(height: 14),
                            // Title
                            Text(product.title,
                                style: const TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.w800,
                                  color: AppTheme.textPrimary,
                                  height: 1.3,
                                  letterSpacing: -0.3,
                                )),
                            const SizedBox(height: 10),
                            // Price
                            Text(
                              '\$${product.price.toStringAsFixed(2)}',
                              style: const TextStyle(
                                fontSize: 32,
                                fontWeight: FontWeight.w900,
                                color: AppTheme.headerDark,
                                letterSpacing: -0.5,
                              ),
                            ),
                            const SizedBox(height: 20),
                            const Divider(
                                height: 1,
                                color: AppTheme.borderLight),
                            const SizedBox(height: 20),
                            const Text('DESCRIPTION',
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 1.2,
                                  color: AppTheme.textMuted,
                                )),
                            const SizedBox(height: 8),
                            Text(product.description,
                                style: const TextStyle(
                                  fontSize: 15,
                                  color: AppTheme.textSecondary,
                                  height: 1.65,
                                )),
                            const SizedBox(height: 20),
                            // ID chip
                            _SpecChip(
                                label: 'Product ID',
                                value: '#${product.id}'),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),

                // ── Bottom action bar ──
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: Container(
                    padding: EdgeInsets.fromLTRB(
                      20,
                      12,
                      20,
                      MediaQuery.of(context).padding.bottom + 12,
                    ),
                    decoration: const BoxDecoration(
                      color: AppTheme.bgSurface,
                      border: Border(
                        top: BorderSide(
                            color: AppTheme.borderLight,
                            width: 0.5),
                      ),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: ElevatedButton.icon(
                            onPressed: () async {
                              await Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) =>
                                      BlocProvider.value(
                                    value: context
                                        .read<ProductBloc>(),
                                    child: EditProductScreen(
                                        product: product),
                                  ),
                                ),
                              );
                              if (context.mounted) {
                                context.read<ProductBloc>().add(
                                    LoadProduct(
                                        widget.productId));
                              }
                            },
                            icon: const Icon(
                                Icons.edit_outlined,
                                size: 18),
                            label: const Text('Edit Product'),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Container(
                          height: 52,
                          decoration: BoxDecoration(
                            color: AppTheme.dangerLight,
                            borderRadius:
                                BorderRadius.circular(14),
                            border: Border.all(
                                color: AppTheme.dangerBorder,
                                width: 0.5),
                          ),
                          child: IconButton(
                            onPressed: () =>
                                _confirmDelete(context),
                            icon: const Icon(
                              Icons.delete_outline_rounded,
                              color: AppTheme.dangerRed,
                              size: 22,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }
}

class _SpecChip extends StatelessWidget {
  final String label;
  final String value;
  const _SpecChip({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding:
          const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border:
            Border.all(color: AppTheme.borderLight, width: 0.5),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text('$label: ',
              style: const TextStyle(
                  fontSize: 12,
                  color: AppTheme.textMuted,
                  fontWeight: FontWeight.w500)),
          Text(value,
              style: const TextStyle(
                  fontSize: 12,
                  color: AppTheme.textPrimary,
                  fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }
}