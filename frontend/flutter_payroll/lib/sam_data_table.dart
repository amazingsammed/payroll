import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

// ─────────────────────────────────────────────
//  COLUMN TYPE
// ─────────────────────────────────────────────

/// Semantic data type of a [SamColumn]. Drives default alignment and
/// the default text style (numeric types render with tabular figures so
/// digit columns line up vertically).
enum SamColumnType {
  text,
  number,
  integer,
  currency,
  percent,
  date,
  dateTime,
  time,
  duration,
  boolean,
  email,
  url,
  badge,
}

bool _isNumeric(SamColumnType t) =>
    t == SamColumnType.number ||
    t == SamColumnType.integer ||
    t == SamColumnType.currency ||
    t == SamColumnType.percent ||
    t == SamColumnType.duration;

/// Responsive breakpoints used by [SamDataTable]. Width values are in
/// logical pixels and refer to the table's own available width (NOT the
/// device screen), so the same component remains usable inside a narrow
/// sidebar or a wide page.
class SamBreakpoints {
  /// Below this width the table renders rows as stacked cards instead of
  /// a tabular grid (mobile-friendly).
  static const double cardLayout = 500;

  /// Below this width the title header stacks vertically (title on top,
  /// action buttons below).
  static const double compactTitle = 700;

  /// Below this width the pagination footer wraps onto two rows.
  static const double compactFooter = 560;
}

// ─────────────────────────────────────────────
//  COLUMN DEFINITION
// ─────────────────────────────────────────────

/// Defines a single column in [SamDataTable].
///
/// [T] is the model type (e.g. Student, Product, …).
class SamColumn<T> {
  const SamColumn({
    required this.title,
    required this.value,
    this.type = SamColumnType.text,
    this.sortValue,
    this.width,
    this.alignment,
    this.cellBuilder,
    this.hiddenByDefault = false,
    this.footerBuilder,
    this.hideBelowWidth,
  });

  /// Column header label.
  final String title;

  /// Extracts the display string from a row item. You are responsible for
  /// formatting (e.g. `DateFormat.yMMMd().format(s.date)` for [SamColumnType.date]
  /// or `'\$${s.price.toStringAsFixed(2)}'` for [SamColumnType.currency]).
  /// The [type] only drives alignment / text style, not formatting.
  final String Function(T item) value;

  /// Semantic data type — controls default alignment and text style.
  final SamColumnType type;

  /// Optional: a Comparable used for sorting (string, num, DateTime …).
  /// If null the column header won't show a sort indicator.
  final Comparable Function(T item)? sortValue;

  /// Optional fixed column width in logical pixels.
  final double? width;

  /// Cell content alignment. If null, derived from [type]: numeric types
  /// right-align, boolean/date types center-align, everything else left.
  final Alignment? alignment;

  /// Optional custom cell widget builder – overrides [value] when provided.
  final Widget Function(T item)? cellBuilder;

  /// If true, the column starts hidden (user can toggle it back from the
  /// column-visibility menu).
  final bool hiddenByDefault;

  /// Optional footer cell builder — receives the full filtered+sorted set
  /// (NOT just the current page) so it can compute aggregates like totals
  /// or averages. Returns a widget rendered in the column-footer row.
  final Widget Function(List<T> rows)? footerBuilder;

  /// Auto-hide this column when the table's available width is below this
  /// value. The column can still be re-shown explicitly via the column
  /// menu when width allows. Use this to drop less-important columns
  /// first on narrow screens (e.g. set `hideBelowWidth: 700` on Email
  /// so it disappears on phones).
  final double? hideBelowWidth;

  /// Resolved alignment — explicit [alignment] wins, otherwise from [type].
  Alignment get effectiveAlignment {
    if (alignment != null) return alignment!;
    switch (type) {
      case SamColumnType.number:
      case SamColumnType.integer:
      case SamColumnType.currency:
      case SamColumnType.percent:
      case SamColumnType.duration:
        return Alignment.centerRight;
      case SamColumnType.boolean:
      case SamColumnType.date:
      case SamColumnType.dateTime:
      case SamColumnType.time:
        return Alignment.center;
      case SamColumnType.text:
      case SamColumnType.email:
      case SamColumnType.url:
      case SamColumnType.badge:
        return Alignment.centerLeft;
    }
  }

  /// Type-aware default text style applied to the default cell text. Custom
  /// [cellBuilder]s are not affected.
  TextStyle typedTextStyle(ColorScheme cs) {
    switch (type) {
      case SamColumnType.number:
      case SamColumnType.integer:
      case SamColumnType.currency:
      case SamColumnType.percent:
      case SamColumnType.duration:
        return TextStyle(
          fontSize: 13,
          color: cs.onSurface.withValues(alpha: 0.85),
          fontFeatures: const [FontFeature.tabularFigures()],
        );
      case SamColumnType.email:
      case SamColumnType.url:
        return TextStyle(
          fontSize: 13,
          color: cs.primary,
          decoration: TextDecoration.underline,
          decorationColor: cs.primary.withValues(alpha: 0.4),
        );
      case SamColumnType.boolean:
      case SamColumnType.date:
      case SamColumnType.dateTime:
      case SamColumnType.time:
      case SamColumnType.badge:
      case SamColumnType.text:
        return TextStyle(
          fontSize: 13,
          color: cs.onSurface.withValues(alpha: 0.85),
        );
    }
  }
}

// ─────────────────────────────────────────────
//  MAIN WIDGET
// ─────────────────────────────────────────────

class SamDataTable<T> extends StatefulWidget {
  const SamDataTable({
    super.key,
    required this.title,
    required this.columns,
    required this.rows,
    this.leadingIcon,
    this.headerActions = const [],
    this.showColumnToggle = true,
    this.showCopyToExcel = true,
    this.rowsPerPageOptions = const [10, 20, 50],
    this.initialRowsPerPage = 10,
    this.searchable = true,
    this.searchHint = 'Search here',
    this.searchFilter,
    this.selectable = false,
    this.onSelectionChanged,
    this.onRowTap,
    this.emptyWidget,
    this.headerColor,
    this.rowHeight = 48.0,
  });

  /// Title shown in the table's top header (e.g. "Users", "Products").
  final String title;

  /// Optional icon shown to the left of [title].
  final IconData? leadingIcon;

  /// Action buttons rendered on the right side of the title header.
  /// Pass any widgets here — typically [TextButton.icon] or [ElevatedButton].
  final List<Widget> headerActions;

  /// Show the column show/hide toggle menu in the title header.
  final bool showColumnToggle;

  /// Show the "Copy to Excel" button alongside the pagination row.
  final bool showCopyToExcel;

  /// Column definitions (order matters).
  final List<SamColumn<T>> columns;

  /// All rows – the table handles paging & sorting internally.
  final List<T> rows;

  /// Available page-size options.
  final List<int> rowsPerPageOptions;

  /// Default page size.
  final int initialRowsPerPage;

  /// Show search bar above the table.
  final bool searchable;

  final String searchHint;

  /// Custom search predicate. If null, every [SamColumn.value] is searched.
  final bool Function(T item, String query)? searchFilter;

  /// Show leading checkboxes for row selection.
  final bool selectable;

  /// Called when the selected set changes.
  final void Function(Set<T> selected)? onSelectionChanged;

  /// Called when a data row is tapped.
  final void Function(T item)? onRowTap;

  /// Widget shown when the filtered list is empty.
  final Widget? emptyWidget;

  /// Override the header row background.
  final Color? headerColor;

  /// Row height in logical pixels.
  final double rowHeight;

  @override
  State<SamDataTable<T>> createState() => _SamDataTableState<T>();
}

class _SamDataTableState<T> extends State<SamDataTable<T>> {
  // ── state ──────────────────────────────────
  String _query = '';
  int _sortColumnIndex = -1;
  bool _sortAscending = true;
  int _page = 0;
  late int _rowsPerPage;
  final Set<T> _selected = {};
  final Set<int> _hiddenColumns = {};

  @override
  void initState() {
    super.initState();
    _rowsPerPage = widget.initialRowsPerPage;
    for (var i = 0; i < widget.columns.length; i++) {
      if (widget.columns[i].hiddenByDefault) _hiddenColumns.add(i);
    }
  }

  // ── derived data ───────────────────────────
  /// (originalIndex, column) pairs the user has chosen to keep visible
  /// (ignoring responsive width-based auto-hide).
  List<MapEntry<int, SamColumn<T>>> get _userVisibleColumns => widget.columns
      .asMap()
      .entries
      .where((e) => !_hiddenColumns.contains(e.key))
      .toList();

  /// Columns actually rendered at the given available width — applies
  /// both the user toggle and each column's [SamColumn.hideBelowWidth].
  List<MapEntry<int, SamColumn<T>>> _renderColumns(double width) {
    return _userVisibleColumns.where((e) {
      final c = e.value;
      return c.hideBelowWidth == null || width >= c.hideBelowWidth!;
    }).toList();
  }

  List<T> get _filtered {
    if (_query.isEmpty) return widget.rows;
    final q = _query.toLowerCase();
    return widget.rows.where((item) {
      if (widget.searchFilter != null) return widget.searchFilter!(item, q);
      return _userVisibleColumns
          .any((e) => e.value.value(item).toLowerCase().contains(q));
    }).toList();
  }

  List<T> get _sorted {
    final list = List<T>.from(_filtered);
    if (_sortColumnIndex < 0) return list;
    if (_sortColumnIndex >= widget.columns.length) return list;
    final col = widget.columns[_sortColumnIndex];
    if (col.sortValue == null) return list;
    list.sort((a, b) {
      final cmp = col.sortValue!(a).compareTo(col.sortValue!(b));
      return _sortAscending ? cmp : -cmp;
    });
    return list;
  }

  List<T> get _pageRows {
    final all = _sorted;
    final start = _page * _rowsPerPage;
    if (start >= all.length) return [];
    return all.sublist(start, (start + _rowsPerPage).clamp(0, all.length));
  }

  int get _totalPages =>
      (_filtered.length / _rowsPerPage).ceil().clamp(1, 99999);

  bool get _hasColumnFooter =>
      _userVisibleColumns.any((e) => e.value.footerBuilder != null);

  // ── helpers ────────────────────────────────
  void _onSort(int colIndex) {
    setState(() {
      if (_sortColumnIndex == colIndex) {
        _sortAscending = !_sortAscending;
      } else {
        _sortColumnIndex = colIndex;
        _sortAscending = true;
      }
      _page = 0;
    });
  }

  void _toggleSelectAll(bool? value) {
    setState(() {
      if (value == true) {
        _selected.addAll(_pageRows);
      } else {
        _selected.removeAll(_pageRows);
      }
      widget.onSelectionChanged?.call(Set.unmodifiable(_selected));
    });
  }

  void _toggleSelect(T item, bool? value) {
    setState(() {
      value == true ? _selected.add(item) : _selected.remove(item);
      widget.onSelectionChanged?.call(Set.unmodifiable(_selected));
    });
  }

  void _toggleColumnVisibility(int originalIndex, bool visible) {
    setState(() {
      if (visible) {
        _hiddenColumns.remove(originalIndex);
      } else {
        _hiddenColumns.add(originalIndex);
      }
      if (!visible && _sortColumnIndex == originalIndex) {
        _sortColumnIndex = -1;
      }
    });
  }

  Future<void> _copyToExcel() async {
    final cols = _userVisibleColumns.map((e) => e.value).toList();
    final buf = StringBuffer();
    buf.writeln(cols.map((c) => c.title).join('\t'));
    for (final row in _sorted) {
      buf.writeln(cols
          .map((c) =>
              c.value(row).replaceAll('\t', ' ').replaceAll('\n', ' '))
          .join('\t'));
    }
    await Clipboard.setData(ClipboardData(text: buf.toString()));
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Copied ${_sorted.length} rows to clipboard '
            '(paste into Excel)'),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  // ── build ───────────────────────────────────
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    return Padding(
      padding: const EdgeInsets.all(40),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final width = constraints.maxWidth.isFinite
              ? constraints.maxWidth
              : double.infinity;
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildTitleHeader(cs, theme, width),
              const SizedBox(height: 12),
              if (widget.searchable) _buildSearchBar(cs, width),
              Expanded(child: _buildTableCard(cs, theme, width)),
              _buildFooter(cs, theme, width),
            ],
          );
        },
      ),
    );
  }

  // ── title header ───────────────────────────
  Widget _buildTitleHeader(ColorScheme cs, ThemeData theme, double width) {
    final compact = width < SamBreakpoints.compactTitle;

    final titleSide = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (widget.leadingIcon != null) ...[
          Icon(widget.leadingIcon,
              size: 20, color: cs.onSurface.withValues(alpha: 0.85)),
          const SizedBox(width: 8),
        ],
        Flexible(
          child: Text(
            widget.title,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: cs.onSurface,
            ),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );

    if (widget.headerActions.isEmpty) return titleSide;

    if (compact) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Align(alignment: Alignment.centerLeft, child: titleSide),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final action in widget.headerActions) action,
            ],
          ),
        ],
      );
    }

    return Row(
      children: [
        Expanded(child: titleSide),
        for (final action in widget.headerActions) ...[
          const SizedBox(width: 8),
          action,
        ],
      ],
    );
  }

  Widget _buildColumnToggle(ColorScheme cs) {
    return PopupMenuButton<int>(
      tooltip: 'Show / hide columns',
      position: PopupMenuPosition.under,
      icon: Icon(Icons.view_column_outlined,
          size: 20, color: cs.onSurface.withValues(alpha: 0.7)),
      itemBuilder: (context) {
        return List.generate(widget.columns.length, (i) {
          return PopupMenuItem<int>(
            value: i,
            padding: EdgeInsets.zero,
            child: StatefulBuilder(
              builder: (context, setMenuState) {
                final visible = !_hiddenColumns.contains(i);
                return InkWell(
                  onTap: () {
                    setMenuState(() {});
                    _toggleColumnVisibility(i, !visible);
                  },
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 4),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        SizedBox(
                          width: 18,
                          height: 18,
                          child: Checkbox(
                            value: visible,
                            visualDensity: VisualDensity.compact,
                            materialTapTargetSize:
                                MaterialTapTargetSize.shrinkWrap,
                            onChanged: (v) {
                              setMenuState(() {});
                              _toggleColumnVisibility(i, v == true);
                            },
                          ),
                        ),
                        const SizedBox(width: 10),
                        Text(widget.columns[i].title,
                            style: const TextStyle(fontSize: 13)),
                      ],
                    ),
                  ),
                );
              },
            ),
          );
        });
      },
    );
  }

  // ── search bar ─────────────────────────────
  Widget _buildSearchBar(ColorScheme cs, double width) => Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: SizedBox(
          height: 40,
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  onChanged: (v) => setState(() {
                    _query = v;
                    _page = 0;
                  }),
                  style: const TextStyle(fontSize: 13),
                  decoration: InputDecoration(
                    hintText: widget.searchHint,
                    hintStyle:
                        TextStyle(fontSize: 13, color: cs.onSurface.withValues(alpha: 0.4)),
                    prefixIcon: Icon(Icons.search,
                        size: 16, color: cs.onSurface.withValues(alpha: 0.4)),
                    suffixIcon: _query.isNotEmpty
                        ? IconButton(
                            icon: Icon(Icons.close,
                                size: 14, color: cs.onSurface.withValues(alpha: 0.5)),
                            onPressed: () => setState(() {
                              _query = '';
                              _page = 0;
                            }),
                          )
                        : null,
                    contentPadding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 0),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(6),
                      borderSide: BorderSide(color: cs.outline.withValues(alpha: 0.5)),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(6),
                      borderSide: BorderSide(color: cs.outline.withValues(alpha: 0.4)),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(6),
                      borderSide: BorderSide(color: cs.primary, width: 1.5),
                    ),
                    filled: true,
                    fillColor: cs.surface,
                  ),
                ),
              ),
              if (widget.showColumnToggle) _buildColumnToggle(cs),
            ],
          ),
        ),
      );

  // ── table card ─────────────────────────────
  Widget _buildTableCard(ColorScheme cs, ThemeData theme, double outerWidth) {
    final rows = _pageRows;

    // Below the card-layout breakpoint we ditch the tabular grid and
    // render each row as a vertically stacked card — much friendlier on
    // phones than a horizontally scrolling table.
    if (outerWidth < SamBreakpoints.cardLayout) {
      return _buildCardList(cs, theme, rows, outerWidth);
    }

    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: cs.outline.withValues(alpha: 0.25)),
        borderRadius: BorderRadius.circular(8),
        color: cs.surface,
      ),
      clipBehavior: Clip.antiAlias,
      child: LayoutBuilder(
        builder: (context, constraints) {
          const minWidth = 400.0;
          final hasBoundedWidth = constraints.maxWidth.isFinite;
          final tableWidth = hasBoundedWidth
              ? (constraints.maxWidth < minWidth
                  ? minWidth
                  : constraints.maxWidth)
              : minWidth;
          final hasBoundedHeight = constraints.maxHeight.isFinite;
          final innerWidth = tableWidth;

          final body = SizedBox(
            width: tableWidth,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisSize:
                  hasBoundedHeight ? MainAxisSize.max : MainAxisSize.min,
              children: [
                _buildHeader(cs, theme, innerWidth),
                const Divider(height: 1, thickness: 1),
                if (rows.isEmpty)
                  _buildEmpty(cs)
                else if (hasBoundedHeight)
                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: List.generate(rows.length, (i) {
                          final item = rows[i];
                          final isLast = i == rows.length - 1;
                          return _buildRow(item, i, isLast, cs, innerWidth);
                        }),
                      ),
                    ),
                  )
                else
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: List.generate(rows.length, (i) {
                      final item = rows[i];
                      final isLast = i == rows.length - 1;
                      return _buildRow(item, i, isLast, cs, innerWidth);
                    }),
                  ),
                if (_hasColumnFooter && rows.isNotEmpty) ...[
                  Divider(
                      height: 1,
                      thickness: 1,
                      color: cs.outline.withValues(alpha: 0.25)),
                  _buildColumnFooter(cs, theme, innerWidth),
                ],
              ],
            ),
          );

          if (hasBoundedWidth && constraints.maxWidth >= minWidth) {
            return body;
          }
          return SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: body,
          );
        },
      ),
    );
  }

  // ── card list (mobile layout) ──────────────
  Widget _buildCardList(
      ColorScheme cs, ThemeData theme, List<T> rows, double width) {
    if (rows.isEmpty) {
      return Container(
        decoration: BoxDecoration(
          border: Border.all(color: cs.outline.withValues(alpha: 0.25)),
          borderRadius: BorderRadius.circular(8),
          color: cs.surface,
        ),
        child: _buildEmpty(cs),
      );
    }
    // For card mode, ignore hideBelowWidth — the user expects to see all
    // fields somewhere, and stacked rows have plenty of room.
    final cols = _userVisibleColumns;
    return ListView.separated(
      padding: EdgeInsets.zero,
      itemCount: rows.length,
      separatorBuilder: (_, __) => const SizedBox(height: 8),
      itemBuilder: (context, i) => _buildCardRow(rows[i], cols, cs),
    );
  }

  Widget _buildCardRow(T item, List<MapEntry<int, SamColumn<T>>> cols,
      ColorScheme cs) {
    final isSelected = _selected.contains(item);
    return Material(
      color: isSelected ? cs.primary.withValues(alpha: 0.06) : cs.surface,
      borderRadius: BorderRadius.circular(8),
      child: InkWell(
        borderRadius: BorderRadius.circular(8),
        onTap: widget.onRowTap != null ? () => widget.onRowTap!(item) : null,
        child: Container(
          decoration: BoxDecoration(
            border: Border.all(color: cs.outline.withValues(alpha: 0.25)),
            borderRadius: BorderRadius.circular(8),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (widget.selectable)
                Padding(
                  padding: const EdgeInsets.only(right: 4, top: 2),
                  child: SizedBox(
                    width: 24,
                    height: 24,
                    child: Checkbox(
                      value: isSelected,
                      onChanged: (v) => _toggleSelect(item, v),
                      materialTapTargetSize:
                          MaterialTapTargetSize.shrinkWrap,
                      visualDensity: VisualDensity.compact,
                    ),
                  ),
                ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    for (var idx = 0; idx < cols.length; idx++)
                      Padding(
                        padding: EdgeInsets.only(
                            top: idx == 0 ? 0 : 6),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(
                              width: 96,
                              child: Text(
                                cols[idx].value.title,
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                  color: cs.onSurface.withValues(alpha: 0.55),
                                  letterSpacing: 0.3,
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: cols[idx].value.cellBuilder != null
                                  ? Align(
                                      alignment: Alignment.centerLeft,
                                      child: cols[idx].value.cellBuilder!(item),
                                    )
                                  : Text(
                                      cols[idx].value.value(item),
                                      style: cols[idx].value.typedTextStyle(cs),
                                    ),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ── header row ─────────────────────────────
  Widget _buildHeader(ColorScheme cs, ThemeData theme, double width) {
    final pageRows = _pageRows;
    final allSelected =
        pageRows.isNotEmpty && pageRows.every((r) => _selected.contains(r));
    final someSelected = pageRows.any((r) => _selected.contains(r));
    final visible = _renderColumns(width);

    return Container(
      height: 44,
      color:
          widget.headerColor ?? cs.surfaceContainerHighest.withValues(alpha: 0.4),
      child: Row(
        children: [
          if (widget.selectable)
            SizedBox(
              width: 48,
              child: Checkbox(
                value: allSelected ? true : (someSelected ? null : false),
                tristate: true,
                onChanged: _toggleSelectAll,
                materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
            ),
          ...visible.map((entry) {
            final i = entry.key;
            final col = entry.value;
            final sortable = col.sortValue != null;
            final isActive = _sortColumnIndex == i;
            return _columnCell(
              width: col.width,
              child: InkWell(
                onTap: sortable ? () => _onSort(i) : null,
                borderRadius: BorderRadius.circular(4),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Align(
                    alignment: col.effectiveAlignment,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          col.title,
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: isActive
                                ? cs.primary
                                : cs.onSurface.withValues(alpha: 0.6),
                            letterSpacing: 0.4,
                          ),
                        ),
                        if (sortable) ...[
                          const SizedBox(width: 4),
                          _SortIcon(
                            active: isActive,
                            ascending: _sortAscending,
                            color: isActive
                                ? cs.primary
                                : cs.onSurface.withValues(alpha: 0.35),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              ),
            );
          }),
        ],
      ),
    );
  }

  // ── data row ───────────────────────────────
  Widget _buildRow(T item, int index, bool isLast, ColorScheme cs,
      double width) {
    final isSelected = _selected.contains(item);
    final visible = _renderColumns(width);
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        InkWell(
          onTap: widget.onRowTap != null ? () => widget.onRowTap!(item) : null,
          hoverColor: cs.primary.withValues(alpha: 0.04),
          child: Container(
            height: widget.rowHeight,
            color: isSelected ? cs.primary.withValues(alpha: 0.06) : null,
            child: Row(
              children: [
                if (widget.selectable)
                  SizedBox(
                    width: 48,
                    child: Checkbox(
                      value: isSelected,
                      onChanged: (v) => _toggleSelect(item, v),
                      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                  ),
                ...visible.map((entry) {
                  final col = entry.value;
                  return _columnCell(
                    width: col.width,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: Align(
                        alignment: col.effectiveAlignment,
                        child: col.cellBuilder != null
                            ? col.cellBuilder!(item)
                            : Text(
                                col.value(item),
                                style: col.typedTextStyle(cs),
                                overflow: TextOverflow.ellipsis,
                              ),
                      ),
                    ),
                  );
                }),
              ],
            ),
          ),
        ),
        if (!isLast)
          Divider(
            height: 1,
            thickness: 1,
            color: cs.outline.withValues(alpha: 0.12),
          ),
      ],
    );
  }

  // ── column footer row ──────────────────────
  Widget _buildColumnFooter(ColorScheme cs, ThemeData theme, double width) {
    final visible = _renderColumns(width);
    final allRows = _sorted;
    return Container(
      height: 44,
      color: cs.surfaceContainerHighest.withValues(alpha: 0.25),
      child: Row(
        children: [
          if (widget.selectable) const SizedBox(width: 48),
          ...visible.map((entry) {
            final col = entry.value;
            return _columnCell(
              width: col.width,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Align(
                  alignment: col.effectiveAlignment,
                  child: col.footerBuilder != null
                      ? DefaultTextStyle.merge(
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: cs.onSurface.withValues(alpha: 0.85),
                            fontFeatures: _isNumeric(col.type)
                                ? const [FontFeature.tabularFigures()]
                                : null,
                          ),
                          child: col.footerBuilder!(allRows),
                        )
                      : const SizedBox.shrink(),
                ),
              ),
            );
          }),
        ],
      ),
    );
  }

  // ── empty state ────────────────────────────
  Widget _buildEmpty(ColorScheme cs) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 48),
        child: widget.emptyWidget ??
            Column(
              children: [
                Icon(Icons.inbox_outlined,
                    size: 32, color: cs.onSurface.withValues(alpha: 0.25)),
                const SizedBox(height: 8),
                Text(
                  'No results found.',
                  style: TextStyle(
                    fontSize: 13,
                    color: cs.onSurface.withValues(alpha: 0.4),
                  ),
                ),
              ],
            ),
      );

  // ── footer (pagination + copy) ─────────────
  Widget _buildFooter(ColorScheme cs, ThemeData theme, double width) {
    final total = _filtered.length;
    final start = _page * _rowsPerPage + 1;
    final end = ((_page + 1) * _rowsPerPage).clamp(0, total);
    final compact = width < SamBreakpoints.compactFooter;

    final mutedSmall =
        TextStyle(fontSize: 12, color: cs.onSurface.withValues(alpha: 0.5));

    final copy = widget.showCopyToExcel
        ? _SmallActionButton(
            icon: Icons.file_copy_outlined,
            label: 'Copy to Excel',
            onTap: _sorted.isEmpty ? null : _copyToExcel,
          )
        : null;

    final perPage = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text('Rows per page:', style: mutedSmall),
        const SizedBox(width: 8),
        _DropdownCompact(
          value: _rowsPerPage,
          options: widget.rowsPerPageOptions,
          onChanged: (v) => setState(() {
            _rowsPerPage = v;
            _page = 0;
          }),
        ),
      ],
    );

    final countText = total > 0
        ? Text('$start–$end of $total', style: mutedSmall)
        : Text('0 rows', style: mutedSmall);

    final nav = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _NavButton(
          icon: Icons.chevron_left,
          enabled: _page > 0,
          onTap: () => setState(() => _page--),
        ),
        const SizedBox(width: 4),
        _NavButton(
          icon: Icons.chevron_right,
          enabled: _page < _totalPages - 1,
          onTap: () => setState(() => _page++),
        ),
      ],
    );

    if (compact) {
      return Padding(
        padding: const EdgeInsets.only(top: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                if (copy != null) ...[copy, const SizedBox(width: 12)],
                const Spacer(),
                perPage,
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                countText,
                const Spacer(),
                nav,
              ],
            ),
          ],
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: Row(
        children: [
          if (copy != null) ...[copy, const SizedBox(width: 16)],
          perPage,
          const Spacer(),
          countText,
          const SizedBox(width: 12),
          nav,
        ],
      ),
    );
  }

  // ── layout helper ──────────────────────────
  Widget _columnCell({required double? width, required Widget child}) =>
      width != null
          ? SizedBox(width: width, child: child)
          : Expanded(child: child);
}

// ─────────────────────────────────────────────
//  SMALL INTERNAL WIDGETS
// ─────────────────────────────────────────────

class _SortIcon extends StatelessWidget {
  const _SortIcon(
      {required this.active, required this.ascending, required this.color});
  final bool active;
  final bool ascending;
  final Color color;

  @override
  Widget build(BuildContext context) => Icon(
        active
            ? (ascending ? Icons.arrow_upward : Icons.arrow_downward)
            : Icons.unfold_more,
        size: 13,
        color: color,
      );
}

class _NavButton extends StatelessWidget {
  const _NavButton(
      {required this.icon, required this.enabled, required this.onTap});
  final IconData icon;
  final bool enabled;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return InkWell(
      onTap: enabled ? onTap : null,
      borderRadius: BorderRadius.circular(4),
      child: Container(
        width: 28,
        height: 28,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(5),
          border: Border.all(color: cs.outline.withValues(alpha: 0.3)),
        ),
        child: Icon(
          icon,
          size: 16,
          color: enabled
              ? cs.onSurface.withValues(alpha: 0.7)
              : cs.onSurface.withValues(alpha: 0.2),
        ),
      ),
    );
  }
}

class _SmallActionButton extends StatelessWidget {
  const _SmallActionButton(
      {required this.icon, required this.label, required this.onTap});
  final IconData icon;
  final String label;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final enabled = onTap != null;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(5),
      child: Container(
        height: 28,
        padding: const EdgeInsets.symmetric(horizontal: 10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(5),
          border: Border.all(color: cs.outline.withValues(alpha: 0.3)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon,
                size: 14,
                color: enabled
                    ? cs.onSurface.withValues(alpha: 0.75)
                    : cs.onSurface.withValues(alpha: 0.3)),
            const SizedBox(width: 6),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                color: enabled
                    ? cs.onSurface.withValues(alpha: 0.8)
                    : cs.onSurface.withValues(alpha: 0.3),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DropdownCompact extends StatelessWidget {
  const _DropdownCompact(
      {required this.value,
      required this.options,
      required this.onChanged});
  final int value;
  final List<int> options;
  final void Function(int) onChanged;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Container(
      height: 28,
      padding: const EdgeInsets.symmetric(horizontal: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(5),
        border: Border.all(color: cs.outline.withValues(alpha: 0.3)),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<int>(
          value: value,
          isDense: true,
          style:
              TextStyle(fontSize: 12, color: cs.onSurface.withValues(alpha: 0.75)),
          items: options
              .map((n) => DropdownMenuItem(value: n, child: Text('$n')))
              .toList(),
          onChanged: (v) => v != null ? onChanged(v) : null,
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
//  EXAMPLE USAGE (remove in production)
// ─────────────────────────────────────────────

void main() => runApp(const _ExampleApp());

// Sample model
class Student {
  const Student( 
      {required this.id,
      required this.name,
         this.money = 900,
      required this.grade,
      required this.email,
      required this.status});
  final int id;
  final String name;
  final double grade;
  final double money;
  final String email;
  final String status;
}

final _students = [
  Student(id: 1,  name: 'Alice Johnson',  grade: 3.9, email: 'alice@uni.edu',   status: 'Active'),
  Student(id: 2,  name: 'Bob Martinez',   grade: 3.4, email: 'bob@uni.edu',     status: 'Active'),
  Student(id: 3,  name: 'Clara Nguyen',   grade: 3.7, email: 'clara@uni.edu',   status: 'On Leave'),
  Student(id: 4,  name: 'David Kim',      grade: 2.9, email: 'david@uni.edu',   status: 'Active'),
  Student(id: 5,  name: 'Eva Rossi',      grade: 3.5, email: 'eva@uni.edu',     status: 'Graduated'),
  Student(id: 6,  name: 'Felix Chen',     grade: 3.1, email: 'felix@uni.edu',   status: 'Active'),
  Student(id: 7,  name: 'Grace Okafor',   grade: 4.0, email: 'grace@uni.edu',   status: 'Active'),
  Student(id: 8,  name: 'Henry Park',     grade: 3.6, email: 'henry@uni.edu',   status: 'On Leave'),
  Student(id: 9,  name: 'Isabel Torres',  grade: 3.3, email: 'isabel@uni.edu',  status: 'Active'),
  Student(id: 10, name: 'James Wilson',   grade: 2.7, email: 'james@uni.edu',   status: 'Active'),
  Student(id: 11, name: 'Karen Lee',      grade: 3.8, email: 'karen@uni.edu',   status: 'Graduated'),
  Student(id: 12, name: 'Liam Brown',     grade: 3.2, email: 'liam@uni.edu',    status: 'Active'),
];

class _ExampleApp extends StatelessWidget {
  const _ExampleApp();

  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'SamDataTable Demo',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF18181B)),
          useMaterial3: true,
        ),
        home: const _ExamplePage(),
      );
}

class _ExamplePage extends StatelessWidget {
  const _ExamplePage();

  static const _statusColor = {
    'Active':    Color(0xFF16A34A),
    'On Leave':  Color(0xFFD97706),
    'Graduated': Color(0xFF2563EB),
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9F9F9),
     
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: SamDataTable<Student>(
          title: 'Users',
          selectable: false,
          rows: _students,
          onSelectionChanged: (s) => debugPrint('Selected: $s'),
          onRowTap: (s) => debugPrint('Row tapped: ${s.email}'),
          // headerActions: [
          //
          //   FilledButton.icon(
          //     onPressed: () => debugPrint('Create'),
          //     icon: const Icon(Icons.add, size: 16),
          //     label: const Text('Create'),
          //   ),
          // ],
          columns: [
            SamColumn<Student>(
              title: 'ID',
              type: SamColumnType.integer,
              value: (s) => '#${s.id}',
              sortValue: (s) => s.id,
              width: 60,
            ),
            SamColumn<Student>(
              title: 'Name',
              type: SamColumnType.text,
              value: (s) => s.name,
              sortValue: (s) => s.name,

              footerBuilder: (rows) => Text('${rows.length} students'),
            ),
            SamColumn<Student>(
              title: 'Email',
              type: SamColumnType.email,
              value: (s) => s.email,
              sortValue: (s) => s.email,
              hideBelowWidth: 800,
              hiddenByDefault: true
            ),
            SamColumn<Student>(
              title: 'Money',
              type: SamColumnType.currency,
              value: (s) => 'GHS ${s.money.toStringAsFixed(2)}',
              sortValue: (s) => s.money,
              hideBelowWidth: 650,
              footerBuilder: (element) {
                List data = [];
                for (var element in element) {
                  data.add(element.money);
                }
                return Text('Total: ${data.fold(0.0, (previousValue, item) => previousValue + item).toStringAsFixed(2)}');
              },
            ),
            SamColumn<Student>(
              title: 'GPA',
              type: SamColumnType.number,
              value: (s) => s.grade.toStringAsFixed(2),
              sortValue: (s) => s.grade,
              width: 80,
              footerBuilder: (rows) {
                if (rows.isEmpty) return const Text('—');
                final avg = rows.map((s) => s.grade).reduce((a, b) => a + b) /
                    rows.length;
                return Text('Avg ${avg.toStringAsFixed(2)}');
              },
            ),
            SamColumn<Student>(
              title: 'Status',
              type: SamColumnType.badge,
              value: (s) => s.status,
              sortValue: (s) => s.status,
              width: 110,
              cellBuilder: (s) {
                final color = _statusColor[s.status] ?? Colors.grey;
                return Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(99),
                    border: Border.all(color: color.withValues(alpha: 0.3)),
                  ),
                  child: Text(
                    s.status,
                    style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w500,
                        color: color),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
