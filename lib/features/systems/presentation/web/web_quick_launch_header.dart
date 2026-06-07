import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:waseela_systems/features/systems/domain/entities/system_card.dart';
import 'package:waseela_systems/features/systems/presentation/cubit/systems_cubit.dart';
import 'package:waseela_systems/features/systems/presentation/cubit/systems_state.dart';

class WebQuickLaunchHeader extends StatelessWidget {
  const WebQuickLaunchHeader({super.key, required this.onLaunch});

  final ValueChanged<String> onLaunch;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SystemsCubit, SystemsState>(
      builder: (context, state) {
        final systems = state.filteredItems;

        final dropdown = LayoutBuilder(
          builder: (context, constraints) {
            return DropdownMenu<SystemCard>(
              width: constraints.maxWidth,
              hintText: 'Search systems...',
              enableFilter: true,
              enableSearch: true,
              requestFocusOnTap: true,
              leadingIcon: const Icon(Icons.search, color: Colors.white70),
              textStyle: const TextStyle(color: Colors.white, fontFamily: 'Diodrum'),
              inputDecorationTheme: InputDecorationTheme(
                filled: true,
                fillColor: Colors.white.withValues(alpha: 0.12),
                hintStyle: TextStyle(
                  color: Colors.white.withValues(alpha: 0.6),
                  fontFamily: 'Diodrum',
                ),
                prefixIconColor: Colors.white70,
                suffixIconColor: Colors.white70,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              ),
              menuStyle: MenuStyle(
                backgroundColor: WidgetStateProperty.all(const Color(0xFF1835D6)),
                elevation: WidgetStateProperty.all(8),
                maximumSize: WidgetStateProperty.all(const Size.fromHeight(300)),
                shape: WidgetStateProperty.all(
                  RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                    side: BorderSide(color: Colors.white.withValues(alpha: 0.2)),
                  ),
                ),
              ),
              dropdownMenuEntries: systems.map((system) {
                return DropdownMenuEntry<SystemCard>(
                  value: system,
                  label: system.name,
                  labelWidget: Text(
                    system.name,
                    style: const TextStyle(color: Colors.white, fontFamily: 'Diodrum'),
                  ),
                );
              }).toList(),
              onSelected: (system) {
                if (system != null) {
                  onLaunch(system.url);
                }
              },
            );
          },
        );

        final placeholderDropdown = LayoutBuilder(
          builder: (context, constraints) {
            return DropdownMenu<String>(
              width: constraints.maxWidth,
              hintText: 'Filter by category...',
              enabled: true,
              leadingIcon: const Icon(Icons.filter_list, color: Colors.white38),
              textStyle: const TextStyle(color: Colors.white38, fontFamily: 'Diodrum'),
              inputDecorationTheme: InputDecorationTheme(
                filled: true,
                fillColor: Colors.white.withValues(alpha: 0.06),
                hintStyle: TextStyle(
                  color: Colors.white.withValues(alpha: 0.38),
                  fontFamily: 'Diodrum',
                ),
                prefixIconColor: Colors.white38,
                suffixIconColor: Colors.white38,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              ),
              dropdownMenuEntries: const [],
            );
          },
        );

        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Align(
                alignment: Alignment.topLeft,
                child: dropdown,
              ),
            ),
            Expanded(
              flex: 2,
              child: Column(
                children: [
                  Text(
                    'Quick Launch Systems',
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w800,
                      fontFamily: 'Diodrum',
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 10),
                  Container(
                    width: 120,
                    height: 6,
                    decoration: BoxDecoration(
                      color: const Color(0xFFF46200),
                      borderRadius: BorderRadius.circular(999),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'Click any system to launch instantly',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: Colors.white.withValues(alpha: 0.95),
                      fontFamily: 'Diodrum',
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 20),
                  Center(
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      physics: const BouncingScrollPhysics(),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: state.categories.map((category) {
                          final isSelected = state.selectedCategoryId == category.id;
                          return Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 6),
                            child: InkWell(
                              onTap: () {
                                context.read<SystemsCubit>().selectCategory(category.id);
                              },
                              borderRadius: BorderRadius.circular(24),
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 200),
                                curve: Curves.easeInOut,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 20,
                                  vertical: 10,
                                ),
                                decoration: BoxDecoration(
                                  color: isSelected
                                      ? const Color(0xFFF46200)
                                      : Colors.white.withValues(alpha: 0.08),
                                  borderRadius: BorderRadius.circular(24),
                                  border: Border.all(
                                    color: isSelected
                                        ? const Color(0xFFFF8533)
                                        : Colors.white.withValues(alpha: 0.15),
                                    width: 1.5,
                                  ),
                                  boxShadow: isSelected
                                      ? [
                                          BoxShadow(
                                            color: const Color(0xFFF46200)
                                                .withValues(alpha: 0.4),
                                            blurRadius: 10,
                                            offset: const Offset(0, 4),
                                          )
                                        ]
                                      : [],
                                ),
                                child: Text(
                                  category.name,
                                  style: TextStyle(
                                    color: isSelected
                                        ? Colors.white
                                        : Colors.white.withValues(alpha: 0.8),
                                    fontWeight: isSelected
                                        ? FontWeight.bold
                                        : FontWeight.w500,
                                    fontFamily: 'Diodrum',
                                    fontSize: 14,
                                  ),
                                ),
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Align(
                alignment: Alignment.topRight,
                child: placeholderDropdown,
              ),
            ),
          ],
        );
      },
    );
  }
}
