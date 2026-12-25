import 'package:flutter/material.dart';

import '../models/book.dart';
import '../validators.dart';

class AddScreen extends StatefulWidget {
  const AddScreen({super.key});

  @override
  State<AddScreen> createState() => _AddScreenState();
}

class _AddScreenState extends State<AddScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleCtrl = TextEditingController();
  final _pagesCtrl = TextEditingController();

  @override
  void dispose() {
    _titleCtrl.dispose();
    _pagesCtrl.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    final book = Book(
      _titleCtrl.text.trim(),
      int.parse(_pagesCtrl.text.trim()),
    );
    Navigator.pop(context, book);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('เพิ่มหนังสือ')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: _titleCtrl,
                decoration: const InputDecoration(labelText: 'ชื่อหนังสือ'),
                validator: validateTitle,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _pagesCtrl,
                decoration: const InputDecoration(labelText: 'จำนวนหน้า'),
                keyboardType: TextInputType.number,
                validator: validatePages,
              ),
              const SizedBox(height: 24),
              FilledButton(
                onPressed: _submit,
                child: const Text('บันทึก'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}