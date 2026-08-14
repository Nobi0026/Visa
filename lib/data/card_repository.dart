import 'package:flutter/material.dart';
import '../models/nfc_card.dart';
import '../theme/app_colors.dart';

/// Kho dữ liệu thẻ NFC dùng chung cho toàn app (in-memory, dùng ChangeNotifier
/// để các màn hình tự rebuild khi danh sách thay đổi — không cần thêm package).
class CardRepository extends ChangeNotifier {
  CardRepository._internal();
  static final CardRepository instance = CardRepository._internal();

  final List<NfcCard> _cards = [
    NfcCard(
      id: 'c1',
      name: 'Thẻ nhân viên',
      note: '',
      tag: 'Công việc',
      type: 'MIFARE Classic 1K',
      uid: 'A1:B2:C3:D4',
      sizeBytes: 1024,
      color: AppColors.cardColorPalette[0],
      createdAt: DateTime(2026, 8, 13),
      updatedAt: DateTime(2026, 8, 13, 9, 0),
    ),
    NfcCard(
      id: 'c2',
      name: 'Thẻ ra vào',
      note: '',
      tag: 'NTAG215',
      type: 'NTAG215',
      uid: '04:8B:2A:C1',
      sizeBytes: 504,
      color: AppColors.cardColorPalette[1],
      createdAt: DateTime(2026, 8, 10),
      updatedAt: DateTime(2026, 8, 10),
    ),
    NfcCard(
      id: 'c3',
      name: 'Thẻ xe',
      note: '',
      tag: 'MIFARE Ultralight',
      type: 'MIFARE Ultralight',
      uid: '04:2C:9F:11',
      sizeBytes: 64,
      color: AppColors.cardColorPalette[2],
      createdAt: DateTime(2026, 8, 5),
      updatedAt: DateTime(2026, 8, 5),
    ),
    NfcCard(
      id: 'c4',
      name: 'Thẻ thư viện',
      note: '',
      tag: 'NDEF/DESFire',
      type: 'DESFire EV1',
      uid: '04:5D:7A:22',
      sizeBytes: 2048,
      color: AppColors.cardColorPalette[3],
      createdAt: DateTime(2026, 7, 28),
      updatedAt: DateTime(2026, 7, 28),
    ),
    NfcCard(
      id: 'c5',
      name: 'Thẻ phòng gym',
      note: '',
      tag: 'NTAG213',
      type: 'NTAG213',
      uid: '04:E1:6B:09',
      sizeBytes: 180,
      color: AppColors.cardColorPalette[5],
      createdAt: DateTime(2026, 7, 20),
      updatedAt: DateTime(2026, 7, 20),
    ),
  ];

  List<NfcCard> get cards => List.unmodifiable(_cards);

  NfcCard? findById(String id) {
    try {
      return _cards.firstWhere((c) => c.id == id);
    } catch (_) {
      return null;
    }
  }

  List<NfcCard> search(String query) {
    if (query.trim().isEmpty) return [];
    final q = query.toLowerCase();
    return _cards.where((c) =>
        c.name.toLowerCase().contains(q) ||
        c.type.toLowerCase().contains(q) ||
        c.tag.toLowerCase().contains(q)).toList();
  }

  void addCard(NfcCard card) {
    _cards.insert(0, card);
    notifyListeners();
  }

  void updateCard(NfcCard updated) {
    final index = _cards.indexWhere((c) => c.id == updated.id);
    if (index != -1) {
      _cards[index] = updated;
      notifyListeners();
    }
  }

  void deleteCard(String id) {
    _cards.removeWhere((c) => c.id == id);
    notifyListeners();
  }
}
