import 'package:flutter/material.dart';
import '../data/card_repository.dart';
import '../models/nfc_card.dart';
import '../theme/app_colors.dart';

// 1. DANH SÁCH THẺ (Thẻ của tôi)
class CardScreen extends StatefulWidget {
  const CardScreen({super.key});

  @override
  State<CardScreen> createState() => _CardScreenState();
}

class _CardScreenState extends State<CardScreen> {
  final _repo = CardRepository.instance;

  @override
  void initState() {
    super.initState();
    _repo.addListener(_onChanged);
  }

  @override
  void dispose() {
    _repo.removeListener(_onChanged);
    super.dispose();
  }

  void _onChanged() => setState(() {});

  String _formatSize(int bytes) => '$bytes bytes';

  @override
  Widget build(BuildContext context) {
    final cards = _repo.cards;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: const Text('Thẻ của tôi')),
      body: Column(
        children: [
          // Search bar (bấm vào sẽ mở màn Tìm kiếm)
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 12),
            child: GestureDetector(
              onTap: () => Navigator.pushNamed(context, '/search'),
              child: Container(
                height: 44,
                padding: const EdgeInsets.symmetric(horizontal: 14),
                decoration: BoxDecoration(
                  color: AppColors.searchBg,
                  borderRadius: BorderRadius.circular(22),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.search, color: AppColors.textMuted, size: 20),
                    SizedBox(width: 10),
                    Text('Tìm kiếm thẻ...', style: TextStyle(color: AppColors.textMuted, fontSize: 13)),
                  ],
                ),
              ),
            ),
          ),
          Expanded(
            child: cards.isEmpty
                ? const Center(child: Text('Chưa có thẻ nào', style: TextStyle(color: AppColors.textMuted)))
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
                    itemCount: cards.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final card = cards[index];
                      return GestureDetector(
                        onTap: () => Navigator.pushNamed(context, '/card_detail', arguments: card.id),
                        child: Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: AppColors.surface,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: 44,
                                height: 44,
                                decoration: BoxDecoration(
                                  color: card.color,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: const Icon(Icons.credit_card, color: Colors.white, size: 22),
                              ),
                              const SizedBox(width: 14),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(card.name,
                                        style: const TextStyle(
                                            fontSize: 15, fontWeight: FontWeight.bold, color: AppColors.textDark)),
                                    const SizedBox(height: 4),
                                    Text(card.type,
                                        style: const TextStyle(fontSize: 12, color: AppColors.textMuted)),
                                  ],
                                ),
                              ),
                              const Icon(Icons.chevron_right, color: AppColors.textMuted),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () => Navigator.pushNamed(context, '/edit_card'),
                icon: const Icon(Icons.add, color: Colors.white),
                label: const Text('Thêm thẻ'),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// 2. CHI TIẾT THẺ
class CardDetailScreen extends StatelessWidget {
  const CardDetailScreen({super.key});

  String _formatDate(DateTime d) =>
      '${d.day.toString().padLeft(2, '0')}/${d.month.toString().padLeft(2, '0')}/${d.year}';

  String _formatDateTime(DateTime d) =>
      '${_formatDate(d)} ${d.hour.toString().padLeft(2, '0')}:${d.minute.toString().padLeft(2, '0')}';

  @override
  Widget build(BuildContext context) {
    final cardId = ModalRoute.of(context)!.settings.arguments as String?;
    final card = cardId != null ? CardRepository.instance.findById(cardId) : null;

    if (card == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Chi tiết thẻ')),
        body: const Center(child: Text('Không tìm thấy thẻ.', style: TextStyle(color: AppColors.textMuted))),
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Chi tiết thẻ')),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(color: card.color, borderRadius: BorderRadius.circular(16)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(card.name,
                      style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 4),
                  Text(card.type, style: const TextStyle(color: Colors.white70, fontSize: 12)),
                  const SizedBox(height: 4),
                  Text('UID: ${card.uid}', style: const TextStyle(color: Colors.white70, fontSize: 12)),
                  const SizedBox(height: 24),
                  const Text('Nguyễn Văn A', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w500)),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _infoRow('Loại thẻ', card.type),
                    _infoRow('UID', card.uid),
                    _infoRow('Dung lượng', '${card.sizeBytes} bytes'),
                    if (card.note.isNotEmpty) _infoRow('Ghi chú', card.note),
                    if (card.tag.isNotEmpty) _infoRow('Nhãn', card.tag),
                    _infoRow('Ngày thêm', _formatDate(card.createdAt)),
                    _infoRow('Lần cập nhật cuối', _formatDateTime(card.updatedAt)),
                  ],
                ),
              ),
            ),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => Navigator.pushNamed(context, '/edit_card', arguments: card.id),
                    child: const Text('Chỉnh sửa'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context)
                          .showSnackBar(const SnackBar(content: Text('Đã sao chép link chia sẻ!')));
                    },
                    child: const Text('Chia sẻ'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.danger,
                  side: const BorderSide(color: AppColors.danger, width: 1.2),
                ),
                onPressed: () => _showDeleteDialog(context, card),
                child: const Text('Xóa thẻ'),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _infoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(fontSize: 12, color: AppColors.textMuted)),
          const SizedBox(height: 2),
          Text(value, style: const TextStyle(fontSize: 14, color: AppColors.textDark, fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }

  void _showDeleteDialog(BuildContext context, NfcCard card) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Xóa thẻ?'),
        content: const Text('Bạn có chắc chắn muốn xóa thẻ này khỏi danh sách không?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(dialogContext), child: const Text('Hủy')),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.danger),
            onPressed: () {
              CardRepository.instance.deleteCard(card.id);
              Navigator.pop(dialogContext); // đóng dialog
              Navigator.pop(context); // quay lại danh sách thẻ
              ScaffoldMessenger.of(context)
                  .showSnackBar(const SnackBar(content: Text('Đã xóa thẻ thành công!')));
            },
            child: const Text('Xóa', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}
