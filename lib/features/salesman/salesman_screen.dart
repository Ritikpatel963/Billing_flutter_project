import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/router/app_router.dart';
import '../../core/shortcuts/master_shortcuts.dart';
import '../../core/theme/app_sizes.dart';
import '../../core/utils/money.dart';
import '../../core/widgets/confirm_dialog.dart';
import '../../core/widgets/empty_state.dart';
import '../../core/widgets/error_state.dart';
import '../../core/widgets/loading_state.dart';
import '../../core/widgets/master/app_data_table.dart';
import '../../core/widgets/master/lookup_panel.dart';
import '../../core/widgets/master/master_action_button.dart';
import '../../core/widgets/master/master_scaffold.dart';
import '../../core/widgets/master/record_navigator.dart';
import '../../data/models/salesman.dart';
import 'providers/salesman_provider.dart';
import 'widgets/salesman_form.dart';

/// Salesman Master CRUD screen hosted inside the shared `PosShell` `ShellRoute`.
class SalesmanScreen extends ConsumerStatefulWidget {
  const SalesmanScreen({super.key});

  @override
  ConsumerState<SalesmanScreen> createState() => _SalesmanScreenState();
}

class _SalesmanScreenState extends ConsumerState<SalesmanScreen> {
  final TextEditingController _idController = TextEditingController();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _commissionController = TextEditingController();
  final TextEditingController _salaryController = TextEditingController();
  final TextEditingController _underIdController = TextEditingController();
  final TextEditingController _underNameController = TextEditingController();
  final FocusNode _nameFocusNode = FocusNode();

  DateTime _dateOfJoin = DateTime.utc(2013, 5, 26);
  String? _nameError;
  String? _loadedRecordId;
  bool _lookupInitialized = false;

  static const List<AppDataColumn> _lookupColumns = [
    AppDataColumn(label: 'NAME', flex: 3),
    AppDataColumn(label: 'ID', width: 72),
  ];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || _lookupInitialized) return;
      _lookupInitialized = true;
      final width = MediaQuery.sizeOf(context).width;
      ref.read(salesmanLookupOpenProvider.notifier).setOpen(
            width >= AppSizes.masterLookupDockBreakpoint,
          );
    });
  }

  @override
  void dispose() {
    _idController.dispose();
    _nameController.dispose();
    _passwordController.dispose();
    _addressController.dispose();
    _phoneController.dispose();
    _commissionController.dispose();
    _salaryController.dispose();
    _underIdController.dispose();
    _underNameController.dispose();
    _nameFocusNode.dispose();
    super.dispose();
  }

  void _populateFromRecord(Salesman? record, List<Salesman> allRecords) {
    if (record == null) {
      _idController.clear();
      _nameController.clear();
      _passwordController.clear();
      _addressController.clear();
      _phoneController.clear();
      _commissionController.text = '0';
      _salaryController.text = '0';
      _underIdController.clear();
      _underNameController.clear();
      _dateOfJoin = DateTime.now().toUtc();
      _loadedRecordId = null;
      return;
    }

    _idController.text = record.id;
    _nameController.text = record.name;
    _passwordController.text = record.password;
    _addressController.text = record.address;
    _phoneController.text = record.phone;
    _commissionController.text = record.commissionPercent.toString();
    _salaryController.text = Money.toInputString(record.salaryPaise);
    _underIdController.text = record.underId ?? '';
    _underNameController.text =
        resolveUnderName(allRecords, record.underId ?? '');
    _dateOfJoin = record.dateOfJoin;
    _loadedRecordId = record.id;
  }

  void _clearForNew() {
    _idController.clear();
    _nameController.clear();
    _passwordController.clear();
    _addressController.clear();
    _phoneController.clear();
    _commissionController.text = '0';
    _salaryController.text = '0';
    _underIdController.clear();
    _underNameController.clear();
    _dateOfJoin = DateTime.now().toUtc();
    _nameError = null;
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

  void _onAdd() {
    final mode = ref.read(salesmanModeProvider);
    if (mode != SalesmanFormMode.view) return;
    ref.read(salesmanModeProvider.notifier).setMode(SalesmanFormMode.add);
    setState(_clearForNew);
    _nameFocusNode.requestFocus();
  }

  void _onEdit(List<Salesman> records) {
    final mode = ref.read(salesmanModeProvider);
    if (mode != SalesmanFormMode.view || records.isEmpty) return;
    final selected = ref.read(selectedSalesmanProvider);
    if (selected == null) return;
    _populateFromRecord(selected, records);
    setState(() => _nameError = null);
    ref.read(salesmanModeProvider.notifier).setMode(SalesmanFormMode.edit);
    _nameFocusNode.requestFocus();
  }

  Future<void> _onSave() async {
    final mode = ref.read(salesmanModeProvider);
    if (mode == SalesmanFormMode.view) return;

    final name = _nameController.text.trim();
    if (name.isEmpty) {
      setState(() => _nameError = 'Name is required');
      _nameFocusNode.requestFocus();
      return;
    }

    final salaryPaise = Money.parseRupeesToPaise(_salaryController.text) ?? 0;
    final commissionPercent =
        int.tryParse(_commissionController.text.trim()) ?? 0;
    final underIdRaw = _underIdController.text.trim();

    final record = Salesman(
      id: _idController.text.trim(),
      name: name,
      password: _passwordController.text,
      dateOfJoin: _dateOfJoin,
      address: _addressController.text.trim(),
      phone: _phoneController.text.trim(),
      commissionPercent: commissionPercent,
      salaryPaise: salaryPaise,
      underId: underIdRaw.isEmpty ? null : underIdRaw,
    );

    final isNew = mode == SalesmanFormMode.add;
    final saved = await ref
        .read(salesmanListProvider.notifier)
        .saveRecord(record, isNew: isNew);

    if (!mounted) return;
    ref.read(selectedSalesmanIdProvider.notifier).select(saved.id);
    ref.read(salesmanModeProvider.notifier).setMode(SalesmanFormMode.view);
    final latest = ref.read(salesmanListProvider).value ?? const [];
    setState(() {
      _nameError = null;
      _populateFromRecord(saved, latest);
    });
    _showMessage(isNew ? 'Salesman added.' : 'Salesman updated.');
  }

  Future<void> _onDelete() async {
    final mode = ref.read(salesmanModeProvider);
    if (mode != SalesmanFormMode.view) return;
    final selected = ref.read(selectedSalesmanProvider);
    if (selected == null) return;

    final confirmed = await ConfirmDialog.show(
      context,
      title: 'Delete Salesman',
      message: 'Delete "${selected.name}" (ID ${selected.id})?',
      confirmLabel: 'Delete',
    );
    if (!confirmed || !mounted) return;

    await ref.read(salesmanListProvider.notifier).deleteRecord(selected.id);
    if (!mounted) return;
    final remaining = ref.read(salesmanListProvider).value ?? const [];
    final nextSelected = remaining.isEmpty ? null : remaining.first;
    ref.read(selectedSalesmanIdProvider.notifier).select(nextSelected?.id);
    setState(() => _populateFromRecord(nextSelected, remaining));
    _showMessage('Salesman deleted.');
  }

  void _onCancel(List<Salesman> records) {
    final mode = ref.read(salesmanModeProvider);
    if (mode == SalesmanFormMode.view) return;
    ref.read(salesmanModeProvider.notifier).setMode(SalesmanFormMode.view);
    final selected = ref.read(selectedSalesmanProvider);
    setState(() {
      _nameError = null;
      _populateFromRecord(selected, records);
    });
  }

  void _onExit() {
    final isLookupOpen = ref.read(salesmanLookupOpenProvider);
    if (isLookupOpen) {
      ref.read(salesmanLookupOpenProvider.notifier).setOpen(false);
      return;
    }
    if (GoRouter.maybeOf(context) != null) {
      context.go(AppRoutes.home);
    } else {
      Navigator.of(context).maybePop();
    }
  }

  void _onSelectRecord(Salesman record, List<Salesman> records) {
    if (ref.read(salesmanModeProvider) != SalesmanFormMode.view) return;
    ref.read(selectedSalesmanIdProvider.notifier).select(record.id);
    setState(() {
      _nameError = null;
      _populateFromRecord(record, records);
    });
  }

  void _navigateToIndex(List<Salesman> records, int index) {
    if (records.isEmpty || index < 0 || index >= records.length) return;
    _onSelectRecord(records[index], records);
  }

  @override
  Widget build(BuildContext context) {
    final recordsAsync = ref.watch(salesmanListProvider);
    final mode = ref.watch(salesmanModeProvider);
    final isLookupOpen = ref.watch(salesmanLookupOpenProvider);
    final selected = ref.watch(selectedSalesmanProvider);

    return recordsAsync.when(
      loading: () => const LoadingState(message: 'Loading salesmen...'),
      error: (_, _) => ErrorState(
        message: 'Unable to load salesman records.',
        onRetry: () => ref.invalidate(salesmanListProvider),
      ),
      data: (records) {
        final isViewMode = mode == SalesmanFormMode.view;
        final isEditing = !isViewMode;

        if (isViewMode && _loadedRecordId != selected?.id) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (!mounted) return;
            if (ref.read(salesmanModeProvider) == SalesmanFormMode.view) {
              setState(() => _populateFromRecord(selected, records));
            }
          });
        }

        final currentIndex = selected == null
            ? -1
            : records.indexWhere((r) => r.id == selected.id);

        final lookupRows = [
          for (final item in records)
            AppDataRow(id: item.id, cells: [item.name, item.id]),
        ];

        final bodyWidget = records.isEmpty && isViewMode
            ? const EmptyState(
                title: 'No salesmen yet',
                subtitle: 'Press Add [F5] to create the first salesman record.',
                icon: Icons.people_outline,
              )
            : SalesmanForm(
                idController: _idController,
                nameController: _nameController,
                passwordController: _passwordController,
                addressController: _addressController,
                phoneController: _phoneController,
                commissionController: _commissionController,
                salaryController: _salaryController,
                underIdController: _underIdController,
                underNameController: _underNameController,
                dateOfJoin: _dateOfJoin,
                readOnly: isViewMode,
                idReadOnly: mode != SalesmanFormMode.add,
                nameError: _nameError,
                nameFocusNode: _nameFocusNode,
                onLookup: () =>
                    ref.read(salesmanLookupOpenProvider.notifier).toggle(),
                onDateChanged: (picked) =>
                    setState(() => _dateOfJoin = picked),
                onNameChanged: (_) {
                  if (_nameError != null) setState(() => _nameError = null);
                },
                onUnderIdChanged: (value) {
                  _underNameController.text = resolveUnderName(records, value);
                },
              );

        return CallbackShortcuts(
          bindings: {
            MasterShortcuts.lookup: () =>
                ref.read(salesmanLookupOpenProvider.notifier).toggle(),
            MasterShortcuts.add: _onAdd,
            MasterShortcuts.edit: () => _onEdit(records),
            MasterShortcuts.save: _onSave,
            MasterShortcuts.delete: _onDelete,
            MasterShortcuts.cancel: () => _onCancel(records),
            MasterShortcuts.exit: _onExit,
          },
          child: Focus(
            autofocus: true,
            child: MasterScaffold(
              titleIcon: Icons.people_rounded,
              title: 'Salesman Master',
              subtitle: 'Manage Your Salesman Details Easily',
              formBody: bodyWidget,
              actions: [
                MasterActionButton(
                  icon: Icons.add_circle_rounded,
                  label: 'Add',
                  shortcut: 'F5',
                  variant: MasterActionVariant.add,
                  onPressed: isViewMode ? _onAdd : null,
                ),
                MasterActionButton(
                  icon: Icons.edit_rounded,
                  label: 'Edit',
                  shortcut: 'F6',
                  variant: MasterActionVariant.edit,
                  onPressed:
                      isViewMode && records.isNotEmpty ? () => _onEdit(records) : null,
                ),
                MasterActionButton(
                  icon: Icons.save_rounded,
                  label: 'Save',
                  shortcut: 'F12',
                  variant: MasterActionVariant.save,
                  onPressed: isEditing ? _onSave : null,
                ),
                MasterActionButton(
                  icon: Icons.remove_circle_rounded,
                  label: 'Delete',
                  shortcut: 'F7',
                  variant: MasterActionVariant.delete,
                  onPressed: isViewMode && selected != null ? _onDelete : null,
                ),
                MasterActionButton(
                  icon: Icons.close_rounded,
                  label: 'Cancel',
                  shortcut: 'F8',
                  variant: MasterActionVariant.cancel,
                  onPressed: isEditing ? () => _onCancel(records) : null,
                ),
              ],
              navigator: RecordNavigator(
                enabled: isViewMode && records.isNotEmpty,
                onFirst: currentIndex > 0
                    ? () => _navigateToIndex(records, 0)
                    : null,
                onPrev: currentIndex > 0
                    ? () => _navigateToIndex(records, currentIndex - 1)
                    : null,
                onNext: currentIndex >= 0 && currentIndex < records.length - 1
                    ? () => _navigateToIndex(records, currentIndex + 1)
                    : null,
                onLast: currentIndex >= 0 && currentIndex < records.length - 1
                    ? () => _navigateToIndex(records, records.length - 1)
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
              isLookupOpen: isLookupOpen,
              onDismissLookup: () =>
                  ref.read(salesmanLookupOpenProvider.notifier).setOpen(false),
              lookupPanel: LookupPanel(
                columns: _lookupColumns,
                rows: lookupRows,
                selectedId: selected?.id,
                onSelect: (id) {
                  final match = records.firstWhere(
                    (r) => r.id == id,
                    orElse: () => records.first,
                  );
                  _onSelectRecord(match, records);
                },
                onConfirm: (_) {
                  if (MediaQuery.sizeOf(context).width <
                      AppSizes.masterLookupDockBreakpoint) {
                    ref
                        .read(salesmanLookupOpenProvider.notifier)
                        .setOpen(false);
                  }
                },
                onClose: () => ref
                    .read(salesmanLookupOpenProvider.notifier)
                    .setOpen(false),
              ),
            ),
          ),
        );
      },
    );
  }
}
