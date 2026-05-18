import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:projecttwo/core/theme/app_theme.dart';
import 'package:projecttwo/features/gadgets/presentation/bloc/gadget_bloc.dart';
import 'package:projecttwo/features/gadgets/presentation/bloc/gadget_event.dart';
import 'package:projecttwo/features/gadgets/presentation/bloc/gadget_state.dart';
import 'edit_gadget_screen.dart';

class GadgetDetailScreen extends StatefulWidget {
  final String gadgetId;
  const GadgetDetailScreen({super.key, required this.gadgetId});

  @override
  State<GadgetDetailScreen> createState() => _GadgetDetailScreenState();
}

class _GadgetDetailScreenState extends State<GadgetDetailScreen> {
  @override
  void initState() {
    super.initState();
    context.read<GadgetBloc>().add(LoadGadget(widget.gadgetId));
  }

  Future<void> _confirmDelete(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20)),
        title: const Text('Delete gadget?',
            style: TextStyle(fontWeight: FontWeight.w700, fontSize: 18)),
        content: const Text('This action cannot be undone.',
            style: TextStyle(color: AppTheme.textSecondary)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel',
                style: TextStyle(color: AppTheme.textSecondary)),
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
      context.read<GadgetBloc>().add(DeleteGadget(widget.gadgetId));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bgSurface,
      body: BlocConsumer<GadgetBloc, GadgetState>(
        // listener handles side effects: navigation + SnackBars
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
            // After delete the next state is GadgetsLoaded — pop
          }
          if (state is GadgetsLoaded) {
            Navigator.pop(context);
          }
        },
        // builder renders UI
        builder: (context, state) {
          if (state is GadgetLoading) {
            return const Center(
              child: CircularProgressIndicator(
                  color: AppTheme.surfaceDark, strokeWidth: 2),
            );
          }
          if (state is GadgetError) {
            return Center(
              child: Text('Error: ${state.message}',
                  style: const TextStyle(color: AppTheme.dangerRed)),
            );
          }
          if (state is GadgetDetailLoaded) {
            final gadget = state.gadget;
            final emoji = _emoji(gadget.data.category);

            return Stack(
              children: [
                CustomScrollView(
                  slivers: [
                    // ── SliverAppBar with emoji hero ──
                    SliverAppBar(
                      expandedHeight: 260,
                      pinned: true,
                      backgroundColor: AppTheme.surfaceDark,
                      leading: GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: Container(
                          margin: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.9),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                              Icons.arrow_back_ios_new_rounded,
                              color: AppTheme.surfaceDark,
                              size: 18),
                        ),
                      ),
                      flexibleSpace: FlexibleSpaceBar(
                        background: Container(
                          color: AppTheme.categoryColor(
                              gadget.data.category),
                          child: Center(
                            child: Text(emoji,
                                style:
                                    const TextStyle(fontSize: 80)),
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
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 10, vertical: 5),
                                  decoration: BoxDecoration(
                                    color: AppTheme.categoryColor(
                                        gadget.data.category),
                                    borderRadius:
                                        BorderRadius.circular(20),
                                  ),
                                  child: Text(gadget.data.category,
                                      style: TextStyle(
                                        fontSize: 11,
                                        fontWeight: FontWeight.w700,
                                        color: AppTheme.categoryTextColor(
                                            gadget.data.category),
                                      )),
                                ),
                                const Spacer(),
                                Text('${gadget.data.year}',
                                    style: const TextStyle(
                                        fontSize: 12,
                                        color: AppTheme.textMuted)),
                              ],
                            ),
                            const SizedBox(height: 12),
                            Text(gadget.name,
                                style: const TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.w800,
                                  color: AppTheme.textPrimary,
                                  height: 1.25,
                                  letterSpacing: -0.4,
                                )),
                            const SizedBox(height: 10),
                            Text(
                              '\$${gadget.data.price.toStringAsFixed(2)}',
                              style: const TextStyle(
                                fontSize: 30,
                                fontWeight: FontWeight.w900,
                                color: AppTheme.surfaceDark,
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
                            Text(gadget.data.description,
                                style: const TextStyle(
                                  fontSize: 15,
                                  color: AppTheme.textSecondary,
                                  height: 1.65,
                                )),
                            const SizedBox(height: 20),
                            // Specs row
                            _SpecChip(
                                label: 'Year',
                                value: '${gadget.data.year}'),
                            const SizedBox(height: 8),
                            _SpecChip(
                                label: 'ID',
                                value: gadget.id),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),

                // ── Bottom action bar ──
                Positioned(
                  bottom: 0, left: 0, right: 0,
                  child: Container(
                    padding: EdgeInsets.fromLTRB(
                      20, 12, 20,
                      MediaQuery.of(context).padding.bottom + 12,
                    ),
                    decoration: const BoxDecoration(
                      color: AppTheme.bgSurface,
                      border: Border(
                        top: BorderSide(
                            color: AppTheme.borderLight, width: 0.5),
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
                                  builder: (_) => BlocProvider.value(
                                    value: context.read<GadgetBloc>(),
                                    child: EditGadgetScreen(
                                        gadget: gadget),
                                  ),
                                ),
                              );
                              // Re-load detail after returning from edit
                              if (context.mounted) {
                                context.read<GadgetBloc>().add(
                                    LoadGadget(widget.gadgetId));
                              }
                            },
                            icon: const Icon(Icons.edit_outlined,
                                size: 18),
                            label: const Text('Edit Gadget'),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Container(
                          height: 52,
                          decoration: BoxDecoration(
                            color: AppTheme.dangerLight,
                            borderRadius: BorderRadius.circular(14),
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
                                size: 22),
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

  String _emoji(String cat) {
    switch (cat.toLowerCase()) {
      case 'laptop':   return '💻';
      case 'phone':    return '📱';
      case 'tablet':   return '🖥️';
      case 'wearable': return '⌚';
      default:         return '🔌';
    }
  }
}

class _SpecChip extends StatelessWidget {
  final String label;
  final String value;
  const _SpecChip({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppTheme.borderLight, width: 0.5),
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