import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/router/app_router.dart';
import '../../core/shortcuts/master_shortcuts.dart';
import '../../core/theme/app_sizes.dart';
import '../../core/widgets/confirm_dialog.dart';
import '../../core/widgets/empty_state.dart';
import '../../core/widgets/error_state.dart';
import '../../core/widgets/loading_state.dart';
import '../../core/widgets/master/app_data_table.dart';
import '../../core/widgets/master/lookup_panel.dart';
import '../../core/widgets/master/master_action_button.dart';
import '../../core/widgets/master/master_scaffold.dart';
import '../../core/widgets/master/record_navigator.dart';
import '../../data/models/pos_table.dart';
import 'providers/table_provider.dart';
import 'widgets/table_form.dart';

/// Table Master CRUD screen reusing `MasterScaffold` inside the shared `PosShell` `ShellRoute`.
class TableScreen extends ConsumerStatefulWidget {
  const TableScreen({super.key});

  @override
  ConsumerState<TableScreen> createState() => _TableScreenState();
}

class _TableScreenState extends ConsumerState<TableScreen> {
  final TextEditingController _idController = TextEditingController();
  final TextEditingController _floorIdController = TextEditingController();
  final TextEditingController _floorNameController = TextEditingController();
  final TextEditingController _waiterIdController = TextEditingController();
  final TextEditingController _waiterNameController = TextEditingController();
  final TextEditingController _locationController = TextEditingController();

  bool _displayOnScreen = true;
  bool _isHomeDelivery = false;
  String? _loadedRecordId;
  bool _lookupInitialized = false;

  static const List<AppDataColumn> _tableLookupColumns = [
    AppDataColumn(label: 'TABLE', width: 76),
    AppDataColumn(label: 'FLOOR', flex: 2),
    AppDataColumn(label: 'DISP', width: 62, alignment: Alignment.center),
  ];

  static const List<AppDataColumn> _nameIdColumns = [
    AppDataColumn(label: 'NAME', flex: 3),
    AppDataColumn(label: 'ID', width: 68),
  ];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || _lookupInitialized) return;
      _lookupInitialized = true;
      final width = MediaQuery.sizeOf(context).width;
      if (width >= AppSizes.masterLookupDockBreakpoint) {
        ref
            .read(tableLookupModeProvider.notifier)
            .open(TableLookupMode.tables);
      }
    });
  }

  @override
  void dispose() {
    _idController.dispose();
    _floorIdController.dispose();
    _floorNameController.dispose();
    _waiterIdController.dispose();
    _waiterNameController.dispose();
    _locationController.dispose();
    super.dispose();
  }

  void _populateFromRecord(
    PosTable? record,
    List<FloorOption> floors,
    List<WaiterOption> waiters,
  ) {
    if (record == null) {
      _idController.clear();
      _floorIdController.clear();
      _floorNameController.clear();
      _waiterIdController.clear();
      _waiterNameController.clear();
      _locationController.clear();
      _displayOnScreen = true;
      _isHomeDelivery = false;
      _loadedRecordId = null;
      return;
    }

    _idController.text = record.id;
    _floorIdController.text = record.floorId;
    _floorNameController.text = resolveFloorName(floors, record.floorId);
    _waiterIdController.text = record.waiterId;
    _waiterNameController.text = resolveWaiterName(waiters, record.waiterId);
    _locationController.text = record.location;
    _displayOnScreen = record.displayOnScreen;
    _isHomeDelivery = record.isHomeDelivery;
    _loadedRecordId = record.id;
  }

  String _nextTableId(List<PosTable> records) {
    var maxId = 0;
    for (final record in records) {
      final parsed = int.tryParse(record.id);
      if (parsed != null && parsed > maxId) {
        maxId = parsed;
      }
    }
    return '${maxId + 1}';
  }

  void _clearForNew(List<PosTable> records) {
    _idController.text = _nextTableId(records);
    _floorIdController.clear();
    _floorNameController.clear();
    _waiterIdController.clear();
    _waiterNameController.clear();
    _locationController.text = '1';
    _displayOnScreen = true;
    _isHomeDelivery = false;
    _loadedRecordId = null;
  }

  void _showMessage(String message) {
    if (!mounted) return;
    final messenger = ScaffoldMessenger.of(context);
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          duration: const Duration(seconds: 2),
        ),
      );
  }

  void _onAdd(List<PosTable> records) {
    if (ref.read(tableModeProvider) != TableFormMode.view) return;
    ref.read(tableModeProvider.notifier).setMode(TableFormMode.add);
    setState(() => _clearForNew(records));
  }

  void _onEdit(
    List<PosTable> records,
    List<FloorOption> floors,
    List<WaiterOption> waiters,
  ) {
    if (ref.read(tableModeProvider) != TableFormMode.view || records.isEmpty) {
      return;
    }
    final selected = ref.read(selectedTableProvider);
    if (selected == null) return;
    _populateFromRecord(selected, floors, waiters);
    ref.read(tableModeProvider.notifier).setMode(TableFormMode.edit);
  }

  Future<void> _onSave(
    List<FloorOption> floors,
    List<WaiterOption> waiters,
  ) async {
    final mode = ref.read(tableModeProvider);
    if (mode == TableFormMode.view) return;

    final tableNo = _idController.text.trim();
    if (tableNo.isEmpty) {
      _showMessage('Table No. is required.');
      return;
    }

    final record = PosTable(
      id: tableNo,
      floorId: _floorIdController.text.trim(),
      waiterId: _waiterIdController.text.trim(),
      location: _locationController.text.trim(),
      displayOnScreen: _displayOnScreen,
      isHomeDelivery: _isHomeDelivery,
    );

    final isNew = mode == TableFormMode.add;
    final saved = await ref
        .read(tableListProvider.notifier)
        .saveRecord(record, isNew: isNew);

    if (!mounted) return;
    ref.read(selectedTableIdProvider.notifier).select(saved.id);
    ref.read(tableModeProvider.notifier).setMode(TableFormMode.view);
    ref.read(tableLookupModeProvider.notifier).open(TableLookupMode.tables);
    setState(() => _populateFromRecord(saved, floors, waiters));
    _showMessage(isNew ? 'Table added.' : 'Table updated.');
  }

  Future<void> _onDelete(
    List<FloorOption> floors,
    List<WaiterOption> waiters,
  ) async {
    if (ref.read(tableModeProvider) != TableFormMode.view) return;
    final selected = ref.read(selectedTableProvider);
    if (selected == null) return;

    final confirmed = await ConfirmDialog.show(
      context,
      title: 'Delete Table',
      message: 'Delete Table No. "${selected.id}"?',
      confirmLabel: 'Delete',
    );
    if (!confirmed || !mounted) return;

    await ref.read(tableListProvider.notifier).deleteRecord(selected.id);
    if (!mounted) return;
    final remaining = ref.read(tableListProvider).value ?? const [];
    final nextSelected = remaining.isEmpty ? null : remaining.first;
    ref.read(selectedTableIdProvider.notifier).select(nextSelected?.id);
    setState(() => _populateFromRecord(nextSelected, floors, waiters));
    _showMessage('Table deleted.');
  }

  void _onCancel(
    List<FloorOption> floors,
    List<WaiterOption> waiters,
  ) {
    if (ref.read(tableModeProvider) == TableFormMode.view) return;
    ref.read(tableModeProvider.notifier).setMode(TableFormMode.view);
    final selected = ref.read(selectedTableProvider);
    setState(() => _populateFromRecord(selected, floors, waiters));
  }

  void _onExit() {
    if (ref.read(tableLookupModeProvider) != null) {
      ref.read(tableLookupModeProvider.notifier).close();
      return;
    }
    if (GoRouter.maybeOf(context) != null) {
      context.go(AppRoutes.home);
    } else {
      Navigator.of(context).maybePop();
    }
  }

  void _onSelectTable(
    PosTable record,
    List<FloorOption> floors,
    List<WaiterOption> waiters,
  ) {
    if (ref.read(tableModeProvider) != TableFormMode.view) return;
    ref.read(selectedTableIdProvider.notifier).select(record.id);
    setState(() => _populateFromRecord(record, floors, waiters));
  }

  void _closeLookupIfNarrow() {
    if (MediaQuery.sizeOf(context).width <
        AppSizes.masterLookupDockBreakpoint) {
      ref.read(tableLookupModeProvider.notifier).close();
    }
  }

  Widget _buildLookupPanel({
    required TableLookupMode? lookupMode,
    required List<PosTable> records,
    required List<FloorOption> floors,
    required List<WaiterOption> waiters,
    required PosTable? selected,
    required bool isEditing,
  }) {
    final activeMode = lookupMode ?? TableLookupMode.tables;

    if (activeMode == TableLookupMode.floors) {
      return LookupPanel(
        title: 'FLOOR LOOK-UP',
        columns: _nameIdColumns,
        rows: [
          for (final floor in floors)
            AppDataRow(id: floor.id, cells: [floor.name, floor.id]),
        ],
        selectedId: _floorIdController.text.trim(),
        onSelect: (id) {
          if (!isEditing) return;
          setState(() {
            _floorIdController.text = id;
            _floorNameController.text = resolveFloorName(floors, id);
          });
        },
        onConfirm: (_) {
          if (isEditing) {
            ref
                .read(tableLookupModeProvider.notifier)
                .open(TableLookupMode.tables);
          }
          _closeLookupIfNarrow();
        },
        onClose: () => ref.read(tableLookupModeProvider.notifier).close(),
      );
    }

    if (activeMode == TableLookupMode.waiters) {
      return LookupPanel(
        title: 'WAITER LOOK-UP',
        columns: _nameIdColumns,
        rows: [
          for (final waiter in waiters)
            AppDataRow(id: waiter.id, cells: [waiter.name, waiter.id]),
        ],
        selectedId: _waiterIdController.text.trim(),
        onSelect: (id) {
          if (!isEditing) return;
          setState(() {
            _waiterIdController.text = id;
            _waiterNameController.text = resolveWaiterName(waiters, id);
          });
        },
        onConfirm: (_) {
          if (isEditing) {
            ref
                .read(tableLookupModeProvider.notifier)
                .open(TableLookupMode.tables);
          }
          _closeLookupIfNarrow();
        },
        onClose: () => ref.read(tableLookupModeProvider.notifier).close(),
      );
    }

    return LookupPanel(
      title: 'LOOK-UP',
      columns: _tableLookupColumns,
      rows: [
        for (final table in records)
          AppDataRow(
            id: table.id,
            cells: [
              table.id,
              resolveFloorName(floors, table.floorId),
              table.displayOnScreen ? 'Y' : 'N',
            ],
          ),
      ],
      selectedId: selected?.id,
      onSelect: (id) {
        final match = records.firstWhere(
          (t) => t.id == id,
          orElse: () => records.first,
        );
        _onSelectTable(match, floors, waiters);
      },
      onConfirm: (_) => _closeLookupIfNarrow(),
      onClose: () => ref.read(tableLookupModeProvider.notifier).close(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final recordsAsync = ref.watch(tableListProvider);
    final floors = ref.watch(floorOptionsProvider).value ?? const [];
    final waiters = ref.watch(waiterOptionsProvider).value ?? const [];
    final mode = ref.watch(tableModeProvider);
    final lookupMode = ref.watch(tableLookupModeProvider);
    final selected = ref.watch(selectedTableProvider);

    return recordsAsync.when(
      loading: () => const LoadingState(message: 'Loading tables...'),
      error: (_, _) => ErrorState(
        message: 'Unable to load table records.',
        onRetry: () => ref.invalidate(tableListProvider),
      ),
      data: (records) {
        final isViewMode = mode == TableFormMode.view;
        final isEditing = !isViewMode;

        if (isViewMode && _loadedRecordId != selected?.id) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (!mounted) return;
            if (ref.read(tableModeProvider) == TableFormMode.view) {
              setState(() => _populateFromRecord(selected, floors, waiters));
            }
          });
        } else if (isViewMode &&
            selected != null &&
            _floorNameController.text.isEmpty &&
            floors.isNotEmpty) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (!mounted) return;
            setState(() {
              _floorNameController.text =
                  resolveFloorName(floors, selected.floorId);
              _waiterNameController.text =
                  resolveWaiterName(waiters, selected.waiterId);
            });
          });
        }

        final currentIndex = selected == null
            ? -1
            : records.indexWhere((t) => t.id == selected.id);

        final formBody = records.isEmpty && isViewMode
            ? const EmptyState(
                title: 'No tables yet',
                subtitle: 'Press Add [F5] to create the first table record.',
                icon: Icons.table_restaurant_outlined,
              )
            : TableForm(
                idController: _idController,
                floorIdController: _floorIdController,
                floorNameController: _floorNameController,
                waiterIdController: _waiterIdController,
                waiterNameController: _waiterNameController,
                locationController: _locationController,
                displayOnScreen: _displayOnScreen,
                isHomeDelivery: _isHomeDelivery,
                readOnly: isViewMode,
                idReadOnly: mode != TableFormMode.add,
                onLookupTable: () => ref
                    .read(tableLookupModeProvider.notifier)
                    .toggleTables(),
                onLookupFloor: () => ref
                    .read(tableLookupModeProvider.notifier)
                    .open(TableLookupMode.floors),
                onLookupWaiter: () => ref
                    .read(tableLookupModeProvider.notifier)
                    .open(TableLookupMode.waiters),
                onFloorIdChanged: (value) {
                  _floorNameController.text = resolveFloorName(floors, value);
                },
                onWaiterIdChanged: (value) {
                  _waiterNameController.text =
                      resolveWaiterName(waiters, value);
                },
                onDisplayOnScreenChanged: (value) =>
                    setState(() => _displayOnScreen = value),
                onHomeDeliveryChanged: (value) =>
                    setState(() => _isHomeDelivery = value),
              );

        return CallbackShortcuts(
          bindings: {
            MasterShortcuts.lookup: () =>
                ref.read(tableLookupModeProvider.notifier).toggleTables(),
            MasterShortcuts.add: () => _onAdd(records),
            MasterShortcuts.edit: () => _onEdit(records, floors, waiters),
            MasterShortcuts.save: () => _onSave(floors, waiters),
            MasterShortcuts.delete: () => _onDelete(floors, waiters),
            MasterShortcuts.cancel: () => _onCancel(floors, waiters),
            MasterShortcuts.exit: _onExit,
          },
          child: Focus(
            autofocus: true,
            child: MasterScaffold(
              titleIcon: Icons.table_restaurant_rounded,
              title: 'Table Master',
              subtitle: 'Manage Your Tables Easily',
              formBody: formBody,
              actions: [
                MasterActionButton(
                  icon: Icons.add_circle_rounded,
                  label: 'Add',
                  shortcut: 'F5',
                  variant: MasterActionVariant.add,
                  onPressed: isViewMode ? () => _onAdd(records) : null,
                ),
                MasterActionButton(
                  icon: Icons.edit_rounded,
                  label: 'Edit',
                  shortcut: 'F6',
                  variant: MasterActionVariant.edit,
                  onPressed: isViewMode && records.isNotEmpty
                      ? () => _onEdit(records, floors, waiters)
                      : null,
                ),
                MasterActionButton(
                  icon: Icons.save_rounded,
                  label: 'Save',
                  shortcut: 'F12',
                  variant: MasterActionVariant.save,
                  onPressed: isEditing ? () => _onSave(floors, waiters) : null,
                ),
                MasterActionButton(
                  icon: Icons.remove_circle_rounded,
                  label: 'Delete',
                  shortcut: 'F7',
                  variant: MasterActionVariant.delete,
                  onPressed: isViewMode && selected != null
                      ? () => _onDelete(floors, waiters)
                      : null,
                ),
                MasterActionButton(
                  icon: Icons.close_rounded,
                  label: 'Cancel',
                  shortcut: 'F8',
                  variant: MasterActionVariant.cancel,
                  onPressed:
                      isEditing ? () => _onCancel(floors, waiters) : null,
                ),
              ],
              navigator: RecordNavigator(
                enabled: isViewMode && records.isNotEmpty,
                onFirst: currentIndex > 0
                    ? () => _onSelectTable(records.first, floors, waiters)
                    : null,
                onPrev: currentIndex > 0
                    ? () => _onSelectTable(
                          records[currentIndex - 1],
                          floors,
                          waiters,
                        )
                    : null,
                onNext: currentIndex >= 0 && currentIndex < records.length - 1
                    ? () => _onSelectTable(
                          records[currentIndex + 1],
                          floors,
                          waiters,
                        )
                    : null,
                onLast: currentIndex >= 0 && currentIndex < records.length - 1
                    ? () => _onSelectTable(records.last, floors, waiters)
                    : null,
              ),
              exitButton: MasterActionButton(
                icon: Icons.exit_to_app_rounded,
                label: 'Exit',
                shortcut: 'ESC',
                variant: MasterActionVariant.exit,
                compactHorizontal: true,
                onPressed: _onExit,
              ),
              isLookupOpen: lookupMode != null,
              onDismissLookup: () =>
                  ref.read(tableLookupModeProvider.notifier).close(),
              lookupPanel: _buildLookupPanel(
                lookupMode: lookupMode,
                records: records,
                floors: floors,
                waiters: waiters,
                selected: selected,
                isEditing: isEditing,
              ),
            ),
          ),
        );
      },
    );
  }
}
