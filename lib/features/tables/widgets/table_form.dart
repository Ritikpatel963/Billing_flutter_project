import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_sizes.dart';
import '../../../core/widgets/master/app_dropdown_field.dart';
import '../../../core/widgets/master/app_text_field.dart';
import '../../../core/widgets/master/code_name_field.dart';
import '../../../core/widgets/master/record_id_bar.dart';

/// Pure presentation form body for Table Master reusing core master widgets.
class TableForm extends StatelessWidget {
  const TableForm({
    super.key,
    required this.idController,
    required this.floorIdController,
    required this.floorNameController,
    required this.waiterIdController,
    required this.waiterNameController,
    required this.locationController,
    required this.displayOnScreen,
    required this.isHomeDelivery,
    required this.readOnly,
    required this.idReadOnly,
    required this.onLookupTable,
    required this.onLookupFloor,
    required this.onLookupWaiter,
    required this.onFloorIdChanged,
    required this.onWaiterIdChanged,
    required this.onDisplayOnScreenChanged,
    required this.onHomeDeliveryChanged,
  });

  final TextEditingController idController;
  final TextEditingController floorIdController;
  final TextEditingController floorNameController;
  final TextEditingController waiterIdController;
  final TextEditingController waiterNameController;
  final TextEditingController locationController;
  final bool displayOnScreen;
  final bool isHomeDelivery;
  final bool readOnly;
  final bool idReadOnly;
  final VoidCallback onLookupTable;
  final VoidCallback onLookupFloor;
  final VoidCallback onLookupWaiter;
  final ValueChanged<String> onFloorIdChanged;
  final ValueChanged<String> onWaiterIdChanged;
  final ValueChanged<bool> onDisplayOnScreenChanged;
  final ValueChanged<bool> onHomeDeliveryChanged;

  static const double _labelWidth = 176;
  static const List<bool> _yesNoOptions = [true, false];

  static String _yesNoLabel(bool value) => value ? 'Y' : 'N';

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        RecordIdBar(
          label: 'Table No.',
          controller: idController,
          readOnly: idReadOnly,
          onLookup: onLookupTable,
        ),
        const SizedBox(height: AppSizes.spaceXl),
        CodeNameField(
          icon: Icons.layers_rounded,
          label: 'Floor',
          labelWidth: _labelWidth,
          codeController: floorIdController,
          nameController: floorNameController,
          readOnly: readOnly,
          onCodeChanged: onFloorIdChanged,
          onLookup: onLookupFloor,
        ),
        const SizedBox(height: AppSizes.spaceLg),
        CodeNameField(
          icon: Icons.badge_rounded,
          label: 'Waiter',
          labelWidth: _labelWidth,
          codeController: waiterIdController,
          nameController: waiterNameController,
          readOnly: readOnly,
          onCodeChanged: onWaiterIdChanged,
          onLookup: onLookupWaiter,
        ),
        const SizedBox(height: AppSizes.spaceLg),
        AppTextField(
          icon: Icons.location_on_rounded,
          label: 'Location',
          labelWidth: _labelWidth,
          controller: locationController,
          readOnly: readOnly,
          fieldWidth: 110,
        ),
        const SizedBox(height: AppSizes.spaceLg),
        AppDropdownField<bool>(
          icon: Icons.monitor_rounded,
          label: 'Display On Screen',
          labelWidth: _labelWidth,
          value: displayOnScreen,
          items: _yesNoOptions,
          labelBuilder: _yesNoLabel,
          readOnly: readOnly,
          onChanged: onDisplayOnScreenChanged,
        ),
        const SizedBox(height: AppSizes.spaceLg),
        AppDropdownField<bool>(
          icon: Icons.delivery_dining_rounded,
          label: 'Home Delivery Table ?',
          labelWidth: _labelWidth,
          value: isHomeDelivery,
          items: _yesNoOptions,
          labelBuilder: _yesNoLabel,
          readOnly: readOnly,
          onChanged: onHomeDeliveryChanged,
        ),
      ],
    );
  }
}
