import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:projecttwo/core/theme/app_theme.dart';
import 'package:projecttwo/features/gadgets/data/models/gadget.dart';
import 'package:projecttwo/features/gadgets/presentation/bloc/gadget_bloc.dart';
import 'package:projecttwo/features/gadgets/presentation/bloc/gadget_event.dart';
import 'package:projecttwo/features/gadgets/presentation/bloc/gadget_state.dart';
import 'gadget_detail_screen.dart';
import 'add_gadget_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _selectedCategory = 'All';

  final List<String> _categories = [
    'All', 'Laptop', 'Phone', 'Tablet', 'Wearable',
  ];

  List<Gadget> _filtered(List<Gadget> all) {
    if (_selectedCategory == 'All') return all;
    return all.where((g) =>
        g.data.category.toLowerCase() == _selectedCategory.toLowerCase()
    ).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bgSurface,
      body: Column(
        children: [
          _buildHeader(context),
          _buildCategoryRow(),
          Expanded(
            child: BlocBuilder<GadgetBloc, GadgetState>(
              builder: (context, state) {
                if (state is GadgetLoading) {
                  return const Center(
                    child: CircularProgressIndicator(
                      color: AppTheme.surfaceDark, strokeWidth: 2),
                  );
                }
                if (state is GadgetError) {
                  return _buildErrorState(context, state.message);
                }
                if (state is GadgetsLoaded) {
                  final gadgets = _filtered(state.gadgets);
                  if (gadgets.isEmpty) return _buildEmptyState();

                  return RefreshIndicator(
                    color: AppTheme.surfaceDark,
                    onRefresh: () async =>
                        context.read<GadgetBloc>().add(LoadGadgets()),
                    child: GridView.builder(
                      padding: const EdgeInsets.fromLTRB(16, 8, 16, 100),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        childAspectRatio: 0.75,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                      ),
                      itemCount: gadgets.length,
                      itemBuilder: (_, i) => _GadgetCard(gadget: gadgets[i]),
                    ),
                  );
                }
                return const SizedBox.shrink();
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const AddGadgetScreen()),
        ),
        child: const Icon(Icons.add, size: 28),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      color: AppTheme.surfaceDark,
      padding: EdgeInsets.only(
        top: MediaQuery.of(context).padding.top + 12,
        left: 20, right: 20, bottom: 16,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Tech Vault',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 26,
                          fontWeight: FontWeight.w800,
                          letterSpacing: -0.5,
                        )),
                    SizedBox(height: 2),
                    Text('Your personal gadget catalog',
                        style: TextStyle(
                          color: Colors.white60, fontSize: 13)),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: BlocBuilder<GadgetBloc, GadgetState>(
                  builder: (context, state) {
                    final count = state is GadgetsLoaded
                        ? state.gadgets.length
                        : 0;
                    return Text('$count items',
                        style: const TextStyle(
                          color: Colors.white70, fontSize: 12,
                          fontWeight: FontWeight.w600));
                  },
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.08),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                Icon(Icons.search,
                    color: Colors.white.withOpacity(0.4), size: 18),
                const SizedBox(width: 10),
                Text('Search gadgets…',
                    style: TextStyle(
                        color: Colors.white.withOpacity(0.35), fontSize: 14)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryRow() {
    return Container(
      color: AppTheme.surfaceDark,
      child: Container(
        decoration: const BoxDecoration(
          color: AppTheme.bgSurface,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(24),
            topRight: Radius.circular(24),
          ),
        ),
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 4),
        child: SizedBox(
          height: 36,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: _categories.length,
            separatorBuilder: (_, __) => const SizedBox(width: 8),
            itemBuilder: (_, i) {
              final cat = _categories[i];
              final active = cat == _selectedCategory;
              return GestureDetector(
                onTap: () => setState(() => _selectedCategory = cat),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: const EdgeInsets.symmetric(
                      horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    color: active
                        ? AppTheme.surfaceDark
                        : Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: active
                          ? AppTheme.surfaceDark
                          : AppTheme.borderLight,
                      width: 0.5,
                    ),
                  ),
                  child: Text(cat,
                      style: TextStyle(
                        color: active
                            ? Colors.white
                            : AppTheme.textSecondary,
                        fontSize: 12,
                        fontWeight: active
                            ? FontWeight.w700
                            : FontWeight.w500,
                      )),
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildErrorState(BuildContext context, String message) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.wifi_off_rounded,
                size: 56, color: Color(0xFFCCCCCC)),
            const SizedBox(height: 16),
            const Text('Something went wrong',
                style: TextStyle(
                    fontSize: 17, fontWeight: FontWeight.w700)),
            const SizedBox(height: 8),
            Text(message,
                style: const TextStyle(
                    fontSize: 13, color: AppTheme.textMuted),
                textAlign: TextAlign.center),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () =>
                  context.read<GadgetBloc>().add(LoadGadgets()),
              child: const Text('Try again'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.devices_other_outlined,
              size: 56, color: Color(0xFFCCCCCC)),
          SizedBox(height: 16),
          Text('No gadgets here',
              style: TextStyle(
                  fontSize: 17, fontWeight: FontWeight.w700)),
          SizedBox(height: 8),
          Text('Add your first gadget using the + button.',
              style: TextStyle(fontSize: 13, color: AppTheme.textMuted)),
        ],
      ),
    );
  }
}

// ── Gadget Card ──────────────────────────────────────────────────────────────

class _GadgetCard extends StatelessWidget {
  final Gadget gadget;
  const _GadgetCard({required this.gadget});

  String _categoryEmoji(String cat) {
    switch (cat.toLowerCase()) {
      case 'laptop':   return '💻';
      case 'phone':    return '📱';
      case 'tablet':   return '🖥️';
      case 'wearable': return '⌚';
      default:         return '🔌';
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => BlocProvider.value(
            value: context.read<GadgetBloc>(),
            child: GadgetDetailScreen(gadgetId: gadget.id),
          ),
        ),
      ),
      child: Container(
        decoration: BoxDecoration(
          color: AppTheme.bgCard,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppTheme.borderLight, width: 0.5),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image / icon area
            Expanded(
              child: ClipRRect(
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(16),
                  topRight: Radius.circular(16),
                ),
                child: Container(
                  width: double.infinity,
                  color: AppTheme.categoryColor(gadget.data.category),
                  child: Center(
                    child: Text(
                      _categoryEmoji(gadget.data.category),
                      style: const TextStyle(fontSize: 40),
                    ),
                  ),
                ),
              ),
            ),
            // Info
            Padding(
              padding: const EdgeInsets.fromLTRB(10, 8, 10, 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 7, vertical: 3),
                    decoration: BoxDecoration(
                      color: AppTheme.categoryColor(gadget.data.category),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      gadget.data.category,
                      style: TextStyle(
                        fontSize: 9,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.categoryTextColor(
                            gadget.data.category),
                      ),
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(gadget.name,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.textPrimary,
                        height: 1.3,
                      )),
                  const SizedBox(height: 5),
                  Text('\$${gadget.data.price.toStringAsFixed(2)}',
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w800,
                        color: AppTheme.surfaceDark,
                      )),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}