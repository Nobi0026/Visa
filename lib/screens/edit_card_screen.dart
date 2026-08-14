import 'package:flutter/material.dart';
import '../data/card_repository.dart';
import '../models/nfc_card.dart';
import '../theme/app_colors.dart';

class EditCardScreen extends StatefulWidget {
  const EditCardScreen({super.key});

  @override
  State<EditCardScreen> createState() => _EditCardScreenState();
}

class _EditCardScreenState extends State<EditCardScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _noteController = TextEditingController();
  final _tagController = TextEditingController();

  NfcCard? _existingCard;
  Color _selectedColor = AppColors.cardColorPalette.first;
  bool _initialized = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_initialized) return;
    _initialized = true;

    final cardId = ModalRoute.of(context)!.settings.arguments as String?;
    if (cardId != null) {
      _existingCard = CardRepository.instance.findById(cardId);
      if (_existingCard != null) {
        _nameController.text = _existingCard!.name;
        _noteController.text = _existingCard!.note;
        _tagController.text = _existingCard!.tag;
        _selectedColor = _existingCard!.color;
      }
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _noteController.dispose();
    _tagController.dispose();
    super.dispose();
  }

  bool get _isEditing => _existingCard != null;

  void _save() {
    if (!_formKey.currentState!.validate()) return;

    if (_isEditing) {
      final updated = _existingCard!.copyWith(
        name: _nameController.text.trim(),
        note: _noteController.text.trim(),
        tag: _tagController.text.trim(),
        color: _selectedColor,
      );
      CardRepository.instance.updateCard(updated);
    } else {
      final newCard = NfcCard(
        id: 'c${DateTime.now().millisecondsSinceEpoch}',
        name: _nameController.text.trim(),
        note: _noteController.text.trim(),
        tag: _tagController.text.trim(),
        type: 'MIFARE Classic 1K',
        uid: '--:--:--:--',
        sizeBytes: 1024,
        color: _selectedColor,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );
      CardRepository.instance.addCard(newCard);
    }

    Navigator.pop(context);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(_isEditing ? 'Đã lưu thay đổi!' : 'Đã thêm thẻ mới!')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(_isEditing ? 'Chỉnh sửa thẻ' : 'Thêm thẻ mới')),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Tên thẻ', style: TextStyle(fontWeight: FontWeight.bold)),
                      const SizedBox(height: 8),
                      TextFormField(
                        controller: _nameController,
                        decoration: const InputDecoration(hintText: 'Thẻ nhân viên'),
                        validator: (v) => (v == null || v.trim().isEmpty) ? 'Vui lòng nhập tên thẻ' : null,
                      ),
                      const SizedBox(height: 20),
                      const Text('Ghi chú', style: TextStyle(fontWeight: FontWeight.bold)),
                      const SizedBox(height: 8),
                      TextFormField(
                        controller: _noteController,
                        maxLines: 2,
                        decoration: const InputDecoration(hintText: 'Thẻ ra vào công ty'),
                      ),
                      const SizedBox(height: 20),
                      const Text('Nhãn', style: TextStyle(fontWeight: FontWeight.bold)),
                      const SizedBox(height: 8),
                      TextFormField(
                        controller: _tagController,
                        decoration: const InputDecoration(hintText: 'Công việc'),
                      ),
                      const SizedBox(height: 20),
                      const Text('Màu thẻ', style: TextStyle(fontWeight: FontWeight.bold)),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          for (final color in AppColors.cardColorPalette) ...[
                            GestureDetector(
                              onTap: () => setState(() => _selectedColor = color),
                              child: Container(
                                width: 32,
                                height: 32,
                                decoration: BoxDecoration(
                                  color: color,
                                  shape: BoxShape.circle,
                                  border: _selectedColor == color
                                      ? Border.all(color: AppColors.textDark, width: 2)
                                      : null,
                                ),
                                child: _selectedColor == color
                                    ? const Icon(Icons.check, color: Colors.white, size: 16)
                                    : null,
                              ),
                            ),
                            const SizedBox(width: 12),
                          ],
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _save,
                  child: Text(_isEditing ? 'Lưu thay đổi' : 'Thêm thẻ'),
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Hủy'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
