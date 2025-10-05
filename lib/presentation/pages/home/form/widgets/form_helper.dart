import 'package:flutter/material.dart';
import 'package:listly/core/constants/colors.dart';
import 'package:listly/gen_l10n/app_localizations.dart';

class FormSectionContainer extends StatelessWidget {
  final String title;
  final List<Widget> children;
  const FormSectionContainer({super.key, required this.title, required this.children});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87)),
        const SizedBox(height: 12),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [BoxShadow(color: Colors.black.withAlpha(20), blurRadius: 10, offset: const Offset(0, 4))],
          ),
          child: Column(children: children),
        ),
        const SizedBox(height: 20),
      ],
    );
  }
}

class ModernFormField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final IconData icon;
  final Widget? suffixIcon; 
  final int maxLines;
  final TextInputType keyboardType;
  final bool isRequired;
  final ValueChanged<String>? onChanged;
   final TextCapitalization textCapitalization; 
  final AutovalidateMode? autovalidateMode;

  const ModernFormField({
    super.key,
    required this.controller,
    required this.label,
    required this.icon,
    this.suffixIcon,
    this.maxLines = 1,
    this.keyboardType = TextInputType.text,
    this.isRequired = true,
    this.onChanged,
    this.textCapitalization = TextCapitalization.none,
    this.autovalidateMode,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return TextFormField(
      controller: controller,
      maxLines: maxLines,
      onChanged: onChanged,
      keyboardType: keyboardType,
      autovalidateMode: autovalidateMode,
      textCapitalization: textCapitalization,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: AppColors.blue),
        suffixIcon: suffixIcon,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
        filled: true,
        fillColor: Colors.grey[100],
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      ),
      validator: (value) => isRequired && (value == null || value.isEmpty) 
          ? l10n.formFieldRequired(label) 
          : null,
    );
  }
}