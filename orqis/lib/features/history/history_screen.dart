import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:orqis/core/errors/async_state.dart';
import 'package:orqis/core/errors/failures.dart';
import 'package:orqis/core/errors/result.dart';
import 'package:orqis/core/locale/app_strings.dart';
import 'package:orqis/core/theme/app_spacing.dart';
import 'package:orqis/features/assessment/models/history_entry.dart';
import 'package:orqis/features/assessment/repositories/assessment_repository.dart';
import 'package:orqis/features/assessment/repositories/mock_assessment_repository.dart';

class HistoryScreen extends StatefulWidget {
  final AssessmentRepository? repository;

  const HistoryScreen({super.key, this.repository});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  late final AssessmentRepository _repository;

  AsyncState<List<HistoryEntry>> _state = const AsyncLoading();
  String _searchQuery = '';
  String _selectedFilterKey = 'all';

  @override
  void initState() {
    super.initState();
    _repository = widget.repository ?? MockAssessmentRepository();
    _loadHistory();
  }

  Future<void> _loadHistory() async {
    setState(() => _state = const AsyncLoading());

    final Result<List<HistoryEntry>> result =
        await _repository.getAssessmentHistory();

    if (!mounted) return;

    setState(() {
      _state = result.fold(
        (failure) => AsyncError(failure),
        (entries) =>
            entries.isEmpty ? const AsyncEmpty() : AsyncSuccess(entries),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final s = AppStrings.of(context);

    return Scaffold(
      backgroundColor: colorScheme.surface,
      appBar: AppBar(
        title: Text(s.assessmentHistory),
        centerTitle: false,
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Search Bar & Filter Chips
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.md,
                vertical: AppSpacing.xs,
              ),
              child: Column(
                children: [
                  // Search TextField
                  TextField(
                    onChanged: (val) => setState(() => _searchQuery = val),
                    decoration: InputDecoration(
                      hintText: s.searchAssessments,
                      prefixIcon: Icon(
                        Icons.search_rounded,
                        color: colorScheme.onSurfaceVariant,
                      ),
                      filled: true,
                      fillColor: colorScheme.surfaceContainerLowest,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: BorderSide.none,
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.sm),

                  // Filter Chips Row
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        _buildFilterChip('all', s.filterAll),
                        const SizedBox(width: 8),
                        _buildFilterChip('low', s.filterLowRisk),
                        const SizedBox(width: 8),
                        _buildFilterChip('moderate', s.filterModerate),
                        const SizedBox(width: 8),
                        _buildFilterChip('high', s.filterHighRisk),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.xs),

            // Content Area
            Expanded(
              child: _state.when(
                initial: () => const SizedBox.shrink(),
                loading: () => const _LoadingView(),
                success: (entries) {
                  // Apply filters and search
                  final filtered = entries.where((entry) {
                    final matchesSearch = _searchQuery.isEmpty ||
                        entry.assessment.type
                            .toLowerCase()
                            .contains(_searchQuery.toLowerCase()) ||
                        entry.result.details
                            .toLowerCase()
                            .contains(_searchQuery.toLowerCase());

                    final riskUpper = entry.result.riskLevel.toUpperCase();
                    final matchesFilter = _selectedFilterKey == 'all' ||
                        (_selectedFilterKey == 'low' && riskUpper.contains('LOW')) ||
                        (_selectedFilterKey == 'moderate' &&
                            (riskUpper.contains('MODERATE') || riskUpper.contains('MEDIUM'))) ||
                        (_selectedFilterKey == 'high' && riskUpper.contains('HIGH'));

                    return matchesSearch && matchesFilter;
                  }).toList();

                  if (filtered.isEmpty) {
                    return const _EmptyView();
                  }

                  return _HistoryListView(
                    entries: filtered,
                    onRefresh: _loadHistory,
                  );
                },
                empty: () => const _EmptyView(),
                error: (failure) =>
                    _ErrorView(failure: failure, onRetry: _loadHistory),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFilterChip(String key, String label) {
    final isSelected = _selectedFilterKey == key;
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return FilterChip(
      label: Text(label),
      selected: isSelected,
      onSelected: (_) => setState(() => _selectedFilterKey = key),
      backgroundColor: colorScheme.surfaceContainerLowest,
      selectedColor: colorScheme.primary,
      labelStyle: TextStyle(
        color: isSelected ? Colors.white : colorScheme.onSurfaceVariant,
        fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
        fontSize: 12,
      ),
      side: BorderSide(
        color: isSelected
            ? colorScheme.primary
            : colorScheme.outlineVariant.withValues(alpha: 0.3),
      ),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
    );
  }
}

// ---------------------------------------------------------------------------
// Loading State
// ---------------------------------------------------------------------------

class _LoadingView extends StatelessWidget {
  const _LoadingView();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: CircularProgressIndicator(semanticsLabel: 'Loading history'),
    );
  }
}

// ---------------------------------------------------------------------------
// Empty State
// ---------------------------------------------------------------------------

class _EmptyView extends StatelessWidget {
  const _EmptyView();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final s = AppStrings.of(context);

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.history_rounded,
              size: 72,
              color: colorScheme.outlineVariant,
            ),
            const SizedBox(height: AppSpacing.md),
            Text(
              s.noAssessmentsFound,
              style: theme.textTheme.titleMedium?.copyWith(
                color: colorScheme.onSurface,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(
              s.noAssessmentsFoundSub,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Error State
// ---------------------------------------------------------------------------

class _ErrorView extends StatelessWidget {
  final Failure failure;
  final VoidCallback onRetry;

  const _ErrorView({required this.failure, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final s = AppStrings.of(context);

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.error_outline_rounded,
              size: 72,
              color: colorScheme.error,
            ),
            const SizedBox(height: AppSpacing.md),
            Text(
              s.couldNotLoadHistory,
              style: theme.textTheme.titleMedium?.copyWith(
                color: colorScheme.onSurface,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(
              failure.message.isNotEmpty ? failure.message : s.couldNotLoadHistory,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            FilledButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh_rounded),
              label: Text(s.retry),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Success: List View
// ---------------------------------------------------------------------------

class _HistoryListView extends StatelessWidget {
  final List<HistoryEntry> entries;
  final Future<void> Function() onRefresh;

  const _HistoryListView({required this.entries, required this.onRefresh});

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: onRefresh,
      child: ListView.separated(
        padding: const EdgeInsets.only(
          left: AppSpacing.md,
          right: AppSpacing.md,
          top: AppSpacing.sm,
          bottom: 110, // Padding for floating nav bar
        ),
        itemCount: entries.length,
        separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.sm),
        itemBuilder: (context, index) {
          return _HistoryEntryCard(entry: entries[index]);
        },
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// History Entry Card
// ---------------------------------------------------------------------------

class _HistoryEntryCard extends StatelessWidget {
  final HistoryEntry entry;

  const _HistoryEntryCard({required this.entry});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final assessment = entry.assessment;
    final result = entry.result;

    final formattedDate = _formatDate(assessment.timestamp);

    return Semantics(
      label: 'Assessment on $formattedDate: ${result.riskLevel}',
      child: InkWell(
        onTap: () {
          context.push('/result', extra: result);
        },
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.all(AppSpacing.md),
          decoration: BoxDecoration(
            color: colorScheme.surfaceContainerLowest,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.04),
                blurRadius: 16,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Thumbnail
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: colorScheme.surfaceContainerHigh,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  Icons.image_rounded,
                  color: colorScheme.secondary,
                  semanticLabel: 'Scan image',
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              // Content
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      formattedDate,
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      assessment.type,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: colorScheme.onSurface,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    _RiskChip(riskLevel: result.riskLevel),
                  ],
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Icon(
                Icons.chevron_right_rounded,
                color: colorScheme.outlineVariant,
                semanticLabel: 'View details',
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _formatDate(DateTime dt) {
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    return '${months[dt.month - 1]} ${dt.day}, ${dt.year}';
  }
}

// ---------------------------------------------------------------------------
// Risk Chip
// ---------------------------------------------------------------------------

class _RiskChip extends StatelessWidget {
  final String riskLevel;

  const _RiskChip({required this.riskLevel});

  @override
  Widget build(BuildContext context) {
    final isLowRisk = riskLevel.toUpperCase().contains('LOW');
    final isHighRisk = riskLevel.toUpperCase().contains('HIGH');

    final chipBg = isLowRisk
        ? const Color(0xFFE8F3F1)
        : isHighRisk
            ? const Color(0xFFFFDAD6)
            : const Color(0xFFFFF8E1);

    final chipFg = isLowRisk
        ? const Color(0xFF036459)
        : isHighRisk
            ? const Color(0xFFBA1A1A)
            : const Color(0xFFB76E00);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: chipBg,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        riskLevel.toUpperCase(),
        style: TextStyle(
          color: chipFg,
          fontSize: 10,
          fontWeight: FontWeight.bold,
          letterSpacing: 0.5,
        ),
      ),
    );
  }
}
