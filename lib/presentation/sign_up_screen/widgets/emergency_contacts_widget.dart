import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';
import '../../../widgets/custom_icon_widget.dart';

/// Emergency contacts section for fraud protection
class EmergencyContactsWidget extends StatefulWidget {
  final TextEditingController contact1NameController;
  final TextEditingController contact1PhoneController;
  final TextEditingController contact2NameController;
  final TextEditingController contact2PhoneController;
  final Function(bool) onValidationChanged;

  const EmergencyContactsWidget({
    super.key,
    required this.contact1NameController,
    required this.contact1PhoneController,
    required this.contact2NameController,
    required this.contact2PhoneController,
    required this.onValidationChanged,
  });

  @override
  State<EmergencyContactsWidget> createState() =>
      _EmergencyContactsWidgetState();
}

class _EmergencyContactsWidgetState extends State<EmergencyContactsWidget> {
  void _checkValidity() {
    final isValid = widget.contact1NameController.text.isNotEmpty &&
        widget.contact1PhoneController.text.length >= 11 &&
        widget.contact2NameController.text.isNotEmpty &&
        widget.contact2PhoneController.text.length >= 11;
    widget.onValidationChanged(isValid);
  }

  void _formatPhoneNumber(TextEditingController controller, String value) {
    final cleanedPhone = value.replaceAll(RegExp(r'[^\d]'), '');
    if (cleanedPhone.length <= 11) {
      String formatted = cleanedPhone;
      if (cleanedPhone.length > 4) {
        formatted =
            '${cleanedPhone.substring(0, 4)} ${cleanedPhone.substring(4)}';
      }
      if (cleanedPhone.length > 7) {
        formatted =
            '${cleanedPhone.substring(0, 4)} ${cleanedPhone.substring(4, 7)} ${cleanedPhone.substring(7)}';
      }
      controller.value = TextEditingValue(
        text: formatted,
        selection: TextSelection.collapsed(offset: formatted.length),
      );
    }
    _checkValidity();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Section Header
        Row(
          children: [
            Container(
              padding: EdgeInsets.all(2.w),
              decoration: BoxDecoration(
                color: theme.colorScheme.primary.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: CustomIconWidget(
                iconName: 'shield_outlined',
                size: 5.w,
                color: theme.colorScheme.primary,
              ),
            ),
            SizedBox(width: 3.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Emergency Contacts',
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: theme.colorScheme.onSurface,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 0.5.h),
                  Text(
                    'Add 2 trusted contacts for fraud protection',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        SizedBox(height: 3.h),

        // Contact 1
        Container(
          padding: EdgeInsets.all(4.w),
          decoration: BoxDecoration(
            color: theme.colorScheme.surface,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: theme.colorScheme.outline.withValues(alpha: 0.2),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: EdgeInsets.all(1.5.w),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.primary.withValues(alpha: 0.1),
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      '1',
                      style: theme.textTheme.titleSmall?.copyWith(
                        color: theme.colorScheme.primary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  SizedBox(width: 2.w),
                  Text(
                    'First Emergency Contact',
                    style: theme.textTheme.titleSmall?.copyWith(
                      color: theme.colorScheme.onSurface,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 2.h),
              TextFormField(
                controller: widget.contact1NameController,
                keyboardType: TextInputType.name,
                textCapitalization: TextCapitalization.words,
                decoration: InputDecoration(
                  hintText: 'Contact name',
                  prefixIcon: Padding(
                    padding: EdgeInsets.all(3.w),
                    child: CustomIconWidget(
                      iconName: 'person_outline',
                      size: 5.w,
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
                onChanged: (_) => _checkValidity(),
              ),
              SizedBox(height: 2.h),
              TextFormField(
                controller: widget.contact1PhoneController,
                keyboardType: TextInputType.phone,
                decoration: InputDecoration(
                  hintText: '0801 234 5678',
                  prefixIcon: Padding(
                    padding: EdgeInsets.all(3.w),
                    child: CustomIconWidget(
                      iconName: 'phone_outlined',
                      size: 5.w,
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                  prefixText: '+234 ',
                  prefixStyle: theme.textTheme.bodyLarge?.copyWith(
                    color: theme.colorScheme.onSurface,
                  ),
                ),
                onChanged: (value) =>
                    _formatPhoneNumber(widget.contact1PhoneController, value),
              ),
            ],
          ),
        ),
        SizedBox(height: 2.h),

        // Contact 2
        Container(
          padding: EdgeInsets.all(4.w),
          decoration: BoxDecoration(
            color: theme.colorScheme.surface,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: theme.colorScheme.outline.withValues(alpha: 0.2),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: EdgeInsets.all(1.5.w),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.primary.withValues(alpha: 0.1),
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      '2',
                      style: theme.textTheme.titleSmall?.copyWith(
                        color: theme.colorScheme.primary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  SizedBox(width: 2.w),
                  Text(
                    'Second Emergency Contact',
                    style: theme.textTheme.titleSmall?.copyWith(
                      color: theme.colorScheme.onSurface,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 2.h),
              TextFormField(
                controller: widget.contact2NameController,
                keyboardType: TextInputType.name,
                textCapitalization: TextCapitalization.words,
                decoration: InputDecoration(
                  hintText: 'Contact name',
                  prefixIcon: Padding(
                    padding: EdgeInsets.all(3.w),
                    child: CustomIconWidget(
                      iconName: 'person_outline',
                      size: 5.w,
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
                onChanged: (_) => _checkValidity(),
              ),
              SizedBox(height: 2.h),
              TextFormField(
                controller: widget.contact2PhoneController,
                keyboardType: TextInputType.phone,
                decoration: InputDecoration(
                  hintText: '0801 234 5678',
                  prefixIcon: Padding(
                    padding: EdgeInsets.all(3.w),
                    child: CustomIconWidget(
                      iconName: 'phone_outlined',
                      size: 5.w,
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                  prefixText: '+234 ',
                  prefixStyle: theme.textTheme.bodyLarge?.copyWith(
                    color: theme.colorScheme.onSurface,
                  ),
                ),
                onChanged: (value) =>
                    _formatPhoneNumber(widget.contact2PhoneController, value),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
