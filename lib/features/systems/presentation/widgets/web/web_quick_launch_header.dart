import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:waseela_systems/features/systems/domain/entities/system_card.dart';
import 'package:waseela_systems/features/systems/domain/entities/system_request.dart';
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
        final requests = state.requests;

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
                  style: ButtonStyle(
                    foregroundColor: WidgetStateProperty.all(Colors.white),
                    backgroundColor: WidgetStateProperty.resolveWith<Color?>((states) {
                      if (states.contains(WidgetState.hovered) ||
                          states.contains(WidgetState.focused)) {
                        return Colors.white.withValues(alpha: 0.12);
                      }
                      return Colors.transparent;
                    }),
                  ),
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

        final requestsDropdown = LayoutBuilder(
          builder: (context, constraints) {
            return DropdownMenu<SystemRequest>(
              width: constraints.maxWidth,
              hintText: 'Requests...',
              enableFilter: true,
              enableSearch: true,
              requestFocusOnTap: true,
              leadingIcon: const Icon(Icons.assignment, color: Colors.white70),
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
              dropdownMenuEntries: requests.map((request) {
                return DropdownMenuEntry<SystemRequest>(
                  value: request,
                  label: request.reqName,
                  style: ButtonStyle(
                    foregroundColor: WidgetStateProperty.all(Colors.white),
                    backgroundColor: WidgetStateProperty.resolveWith<Color?>((states) {
                      if (states.contains(WidgetState.hovered) ||
                          states.contains(WidgetState.focused)) {
                        return Colors.white.withValues(alpha: 0.12);
                      }
                      return Colors.transparent;
                    }),
                  ),
                  labelWidget: Text(
                    request.reqName,
                    style: const TextStyle(color: Colors.white, fontFamily: 'Diodrum'),
                  ),
                );
              }).toList(),
              onSelected: (request) {
                if (request != null) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        'Selected Request: ${request.reqName}',
                        style: const TextStyle(fontFamily: 'Diodrum'),
                      ),
                      backgroundColor: const Color(0xFFF46200),
                    ),
                  );
                }
              },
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
                  DefaultTabController(
                    key: ValueKey(state.categories.length),
                    length: state.categories.length,
                    initialIndex: state.categories.indexWhere((c) => c.id == state.selectedCategoryId) != -1 
                        ? state.categories.indexWhere((c) => c.id == state.selectedCategoryId) 
                        : 0,
                    child: TabBar(
                      isScrollable: true,
                      tabAlignment: TabAlignment.center,
                      indicatorColor: const Color(0xFFF46200),
                      indicatorWeight: 3,
                      labelColor: Colors.white,
                      unselectedLabelColor: Colors.white.withValues(alpha: 0.7),
                      labelStyle: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontFamily: 'Diodrum',
                        fontSize: 14,
                      ),
                      unselectedLabelStyle: const TextStyle(
                        fontWeight: FontWeight.w500,
                        fontFamily: 'Diodrum',
                        fontSize: 14,
                      ),
                      dividerColor: Colors.transparent,
                      onTap: (index) {
                        final category = state.categories[index];
                        context.read<SystemsCubit>().selectCategory(category.id);
                      },
                      tabs: state.categories.map((category) {
                        return Tab(text: category.name);
                      }).toList(),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Align(
                alignment: Alignment.topRight,
                child: requestsDropdown,
              ),
            ),
          ],
        );
      },
    );
  }
}
