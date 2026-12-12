import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../theme.dart';

class Registration {
  final String name, email, phone, major;
  final double level;
  Registration(this.name, this.email, this.phone, this.major, this.level);
}

class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({super.key});

  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();

  AutovalidateMode _autoValidate = AutovalidateMode.disabled;
  bool _hidePassword = true;
  String? _major;
  bool _acceptedTerms = false;
  double _level = 3;

  final List<Registration> _submitted = [];
  final _majors = const ['Computer Science', 'Information Systems', 'Software Engineering', 'Data Science'];

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _passCtrl.dispose();
    _phoneCtrl.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) {
      // After the first failed submit, re-validate while typing.
      setState(() => _autoValidate = AutovalidateMode.onUserInteraction);
      return;
    }
    _formKey.currentState!.save();

    final reg = Registration(
        _nameCtrl.text.trim(), _emailCtrl.text.trim(), _phoneCtrl.text, _major!, _level);
    setState(() => _submitted.add(reg));

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Registration successful')),
    );

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Summary'),
        content: Text(
          'Name: ${reg.name}\n'
          'Email: ${reg.email}\n'
          'Phone: ${reg.phone}\n'
          'Major: ${reg.major}\n'
          'Experience level: ${reg.level.round()}',
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('OK')),
        ],
      ),
    );
  }

  void _reset() {
    _formKey.currentState!.reset();
    _nameCtrl.clear();
    _emailCtrl.clear();
    _passCtrl.clear();
    _phoneCtrl.clear();
    setState(() {
      _major = null;
      _acceptedTerms = false;
      _level = 3;
      _hidePassword = true;
      _autoValidate = AutovalidateMode.disabled;
    });
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Registration'),
        actions: const [ThemeToggleButton()],
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Form(
            key: _formKey,
            autovalidateMode: _autoValidate,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Gesture: long press on the name field clears it.
                GestureDetector(
                  onLongPress: () => _nameCtrl.clear(),
                  child: TextFormField(
                    controller: _nameCtrl,
                    decoration: const InputDecoration(
                      labelText: 'Full name',
                      helperText: 'Long press to clear',
                      prefixIcon: Icon(Icons.person),
                    ),
                    validator: (v) {
                      if (v == null || v.trim().isEmpty) return 'Name is required';
                      if (v.trim().length < 3) return 'At least 3 characters';
                      return null;
                    },
                  ),
                ),
                const SizedBox(height: 16),

                TextFormField(
                  controller: _emailCtrl,
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(
                    labelText: 'Email',
                    prefixIcon: Icon(Icons.email),
                  ),
                  validator: (v) {
                    if (v == null || v.trim().isEmpty) return 'Email is required';
                    final pattern = RegExp(r'^[\w.+-]+@[\w-]+\.[\w.]{2,}$');
                    if (!pattern.hasMatch(v.trim())) return 'Enter a valid email';
                    return null;
                  },
                ),
                const SizedBox(height: 16),

                TextFormField(
                  controller: _passCtrl,
                  obscureText: _hidePassword,
                  decoration: InputDecoration(
                    labelText: 'Password',
                    prefixIcon: const Icon(Icons.lock),
                    suffixIcon: IconButton(
                      icon: Icon(_hidePassword ? Icons.visibility : Icons.visibility_off),
                      onPressed: () => setState(() => _hidePassword = !_hidePassword),
                    ),
                  ),
                  validator: (v) {
                    if (v == null || v.isEmpty) return 'Password is required';
                    if (v.length < 8) return 'At least 8 characters';
                    return null;
                  },
                ),
                const SizedBox(height: 16),

                TextFormField(
                  controller: _phoneCtrl,
                  keyboardType: TextInputType.phone,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                    LengthLimitingTextInputFormatter(10),
                  ],
                  decoration: const InputDecoration(
                    labelText: 'Phone',
                    hintText: '05XXXXXXXX',
                    prefixIcon: Icon(Icons.phone),
                  ),
                  validator: (v) {
                    if (v == null || v.isEmpty) return 'Phone is required';
                    if (v.length != 10) return 'Phone must be 10 digits';
                    return null;
                  },
                ),
                const SizedBox(height: 16),

                DropdownButtonFormField<String>(
                  initialValue: _major,
                  decoration: const InputDecoration(
                    labelText: 'Major',
                    prefixIcon: Icon(Icons.school),
                  ),
                  items: _majors
                      .map((m) => DropdownMenuItem(value: m, child: Text(m)))
                      .toList(),
                  onChanged: (v) => setState(() => _major = v),
                  validator: (v) => v == null ? 'Please select a major' : null,
                ),
                const SizedBox(height: 16),

                Text('Experience level: ${_level.round()}', style: text.titleMedium),
                Slider(
                  value: _level,
                  min: 1,
                  max: 5,
                  divisions: 4,
                  label: _level.round().toString(),
                  onChanged: (v) => setState(() => _level = v),
                ),

                // Checkbox wrapped in a FormField so it gets validated.
                FormField<bool>(
                  initialValue: false,
                  validator: (_) => _acceptedTerms ? null : 'You must accept the terms',
                  builder: (field) => Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CheckboxListTile(
                        contentPadding: EdgeInsets.zero,
                        controlAffinity: ListTileControlAffinity.leading,
                        title: const Text('I accept the terms and conditions'),
                        value: _acceptedTerms,
                        onChanged: (v) {
                          setState(() => _acceptedTerms = v ?? false);
                          field.didChange(v);
                        },
                      ),
                      if (field.hasError)
                        Text(field.errorText!,
                            style: text.bodySmall?.copyWith(color: colors.error)),
                    ],
                  ),
                ),
                const SizedBox(height: 24),

                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(onPressed: _reset, child: const Text('Reset')),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: FilledButton(onPressed: _submit, child: const Text('Submit')),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 32),
          if (_submitted.isNotEmpty) ...[
            Text('Submitted (swipe to delete)', style: text.titleMedium),
            const SizedBox(height: 8),
          ],

          // Gesture: swipe-to-delete list of submitted registrations.
          ..._submitted.map((reg) => Dismissible(
                key: ObjectKey(reg),
                background: Container(
                  color: colors.errorContainer,
                  alignment: Alignment.centerRight,
                  padding: const EdgeInsets.only(right: 20),
                  child: Icon(Icons.delete, color: colors.onErrorContainer),
                ),
                direction: DismissDirection.endToStart,
                onDismissed: (_) {
                  setState(() => _submitted.remove(reg));
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('${reg.name} removed')),
                  );
                },
                child: Card(
                  child: ListTile(
                    leading: Icon(Icons.person, color: colors.primary),
                    title: Text(reg.name),
                    subtitle: Text('${reg.email} • ${reg.major}'),
                  ),
                ),
              )),
        ],
      ),
    );
  }
}
