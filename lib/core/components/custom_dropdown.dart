import 'package:flutter/material.dart';
import 'package:listly/core/constants/colors.dart'; 

enum CustomDropdownVariant { filter, form }

class CustomDropdown<T> extends StatelessWidget {
  final String label;
  final T? value;
  final List<DropdownMenuItem<T>> items;
  final ValueChanged<T?> onChanged;
  final String? Function(T?)? validator;
  final CustomDropdownVariant variant;
  final IconData? icon;

  const CustomDropdown({
    super.key,
    required this.label,
    required this.value,
    required this.items,
    required this.onChanged,
    this.validator,
    this.variant = CustomDropdownVariant.form, 
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    if (variant == CustomDropdownVariant.form) {
      return _buildFormVariant(context);
    } else {
      return _buildFilterVariant(context);
    }
  }

  Widget _buildFormVariant(BuildContext context) {
    return FormField<T>(
      validator: validator,
      initialValue: value,
      builder: (FormFieldState<T> state) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            InputDecorator(
              decoration: InputDecoration(
                labelText: label,
                prefixIcon: icon != null ? Icon(icon, color: AppColors.blue) : null,
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
                filled: true,
                fillColor: Colors.grey[100],
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
                errorText: state.errorText,
              ),
              isEmpty: state.value == null, 
              child: DropdownButtonHideUnderline(
                child: DropdownButton<T>(
                  value: state.value, 
                  isExpanded: true,
                  alignment: AlignmentDirectional.topStart,
                  icon: Icon(Icons.keyboard_arrow_down, color: Colors.grey.shade600),
                  items: items,
                  dropdownColor: Colors.white,
                  onChanged: (newValue) {
                    state.didChange(newValue);  
                    state.validate();            
                    onChanged(newValue);         
                  },
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
            ),
          ],
        );
      },
    );
  }


  Widget _buildFilterVariant(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 1),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: Colors.grey),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<T>(
            value: value,
            hint: Text(label, style: const TextStyle(color: AppColors.black)),
            isExpanded: true,
            dropdownColor: Colors.white,
            icon: const Icon(Icons.keyboard_arrow_down, color: AppColors.black),
            borderRadius: BorderRadius.circular(16),
            items: items.map((item) {
              return DropdownMenuItem<T>(
                value: item.value,
                child: DefaultTextStyle.merge(
                  style: const TextStyle(color: Colors.black87),
                  child: item.child,
                ),
              );
            }).toList(),
            selectedItemBuilder: (context) {
              return items.map((item) {
                final labelText = item.child is Text ? (item.child as Text).data : item.value.toString();
                return DropdownMenuItem<T>(
                  value: item.value,
                  child: Text(
                    labelText ?? '',
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(color: AppColors.black, fontSize: 14),
                  ),
                );
              }).toList();
            },
            onChanged: onChanged,
        ),
      ),
    );
  }
}

