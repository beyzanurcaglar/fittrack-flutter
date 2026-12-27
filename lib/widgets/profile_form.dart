import 'package:flutter/material.dart';

import '../models/profile.dart';

/// Form used for both sign-up and profile editing.
class ProfileForm extends StatefulWidget {
  const ProfileForm({
    super.key,
    this.initial,
    required this.submitLabel,
    required this.onSubmit,
  });

  final Profile? initial;
  final String submitLabel;
  final ValueChanged<Profile> onSubmit;

  @override
  State<ProfileForm> createState() => _ProfileFormState();
}

class _ProfileFormState extends State<ProfileForm> {
  final _formKey = GlobalKey<FormState>();
  late final _name = TextEditingController(text: widget.initial?.name);
  late final _age = TextEditingController(text: widget.initial?.age.toString());
  late final _height = TextEditingController(
    text: _format(widget.initial?.heightCm),
  );
  late final _weight = TextEditingController(
    text: _format(widget.initial?.weightKg),
  );
  late Gender? _gender = widget.initial?.gender;
  late ActivityLevel? _activity = widget.initial?.activity;

  static String? _format(double? value) =>
      value?.toString().replaceFirst(RegExp(r'\.0$'), '');

  /// Also accepts a decimal comma: "62,5".
  static double? _parse(String? text) =>
      double.tryParse((text ?? '').trim().replaceAll(',', '.'));

  @override
  void dispose() {
    for (final controller in [_name, _age, _height, _weight]) {
      controller.dispose();
    }
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    widget.onSubmit(
      Profile(
        name: _name.text.trim(),
        age: int.parse(_age.text.trim()),
        heightCm: _parse(_height.text)!,
        weightKg: _parse(_weight.text)!,
        gender: _gender!,
        activity: _activity!,
      ),
    );
  }

  Widget _numberField(
    TextEditingController controller,
    String label,
    int min,
    int max, {
    bool whole = false,
  }) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(labelText: label),
      keyboardType: TextInputType.numberWithOptions(decimal: !whole),
      validator: (text) {
        final value = whole ? int.tryParse((text ?? '').trim()) : _parse(text);
        return value == null || value < min || value > max
            ? 'Enter a number from $min to $max'
            : null;
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 16,
        children: [
          TextFormField(
            controller: _name,
            decoration: const InputDecoration(labelText: 'Name'),
            textCapitalization: TextCapitalization.words,
            validator: (text) =>
                (text ?? '').trim().isEmpty ? 'Enter your name' : null,
          ),
          _numberField(_age, 'Age', 10, 120, whole: true),
          _numberField(_height, 'Height (cm)', 100, 250),
          _numberField(_weight, 'Weight (kg)', 25, 300),
          DropdownButtonFormField<Gender>(
            initialValue: _gender,
            decoration: const InputDecoration(labelText: 'Gender'),
            items: [
              for (final gender in Gender.values)
                DropdownMenuItem(value: gender, child: Text(gender.label)),
            ],
            onChanged: (value) => _gender = value,
            validator: (value) => value == null ? 'Select a gender' : null,
          ),
          DropdownButtonFormField<ActivityLevel>(
            initialValue: _activity,
            decoration: const InputDecoration(labelText: 'Activity level'),
            items: [
              for (final level in ActivityLevel.values)
                DropdownMenuItem(value: level, child: Text(level.label)),
            ],
            onChanged: (value) => _activity = value,
            validator: (value) =>
                value == null ? 'Select an activity level' : null,
          ),
          FilledButton(onPressed: _submit, child: Text(widget.submitLabel)),
        ],
      ),
    );
  }
}
