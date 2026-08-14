import 'package:flutter/material.dart';
import '../data/card_repository.dart';
import '../models/nfc_card.dart';
import '../theme/app_colors.dart';

class HomeScreen extends StatefulWidget {
  final ValueChanged<int>? onNavigateToTab;

  const HomeScreen({super.key, this.onNavigateToTab});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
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

  @override
  Widget build(BuildContext context) {
    final recentCards = _repo.cards.take(3).toList();

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. HEADER
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Xin chào,', style: TextStyle(fontSize: 13, color: AppColors.textMuted)),
                      SizedBox(height: 2),
                      Text('Nguyễn Văn A',
                          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.textDark)),
                    ],
                  ),
                  Row(
                    children: [
                      GestureDetector(
                        onTap: () => Navigator.pushNamed(context, '/main'),
                        child: const Icon(Icons.notifications, color: Color(0xFFD4A300), size: 24),
                      ),
                      const SizedBox(width: 14),
                      GestureDetector(
                        onTap: () => widget.onNavigateToTab?.call(4),
                        child: Container(
                          width: 38,
                          height: 38,
                          decoration: const BoxDecoration(color: AppColors.primary, shape: BoxShape.circle),
                        ),
                      ),
                    ],
                  ),
                ],
              ),

              const SizedBox(height: 18),

              // 2. SEARCH BAR
              GestureDetector(
                onTap: () => Navigator.pushNamed(context, '/search'),
                child: Container(
                  width: double.infinity,
                  height: 44,
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  decoration: BoxDecoration(color: AppColors.searchBg, borderRadius: BorderRadius.circular(22)),
                  child: const Row(
                    children: [
                      Icon(Icons.search, color: AppColors.textMuted, size: 20),
                      SizedBox(width: 10),
                      Text('Tìm kiếm thẻ...', style: TextStyle(color: AppColors.textMuted, fontSize: 13)),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // 3. BANNER
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
                decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(16)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('A New Way\nTo Travel',
                        style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold, height: 1.2)),
                    const SizedBox(height: 14),
                    Text('Khám phá thẻ NFC',
                        style: TextStyle(color: Colors.white.withValues(alpha: 0.8), fontSize: 13)),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // 4. THAO TÁC NHANH
              const Text('Thao tác nhanh',
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: AppColors.textDark)),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildQuickAction(
                    icon: Icons.adjust,
                    label: 'Quét thẻ',
                    onTap: () => Navigator.pushNamed(context, '/scan_nfc'),
                  ),
                  _buildQuickAction(
                    icon: Icons.article_outlined,
                    label: 'Thẻ của tôi',
                    onTap: () => widget.onNavigateToTab?.call(1),
                  ),
                  _buildQuickAction(
                    icon: Icons.access_time,
                    label: 'Lịch sử',
                    onTap: () => widget.onNavigateToTab?.call(3),
                  ),
                  _buildQuickAction(
                    icon: Icons.north_east,
                    label: 'Chia sẻ',
                    onTap: () {
                      ScaffoldMessenger.of(context)
                          .showSnackBar(const SnackBar(content: Text('Chọn một thẻ để chia sẻ.')));
                    },
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // 5. THẺ GẦN ĐÂY
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Thẻ gần đây',
                      style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: AppColors.textDark)),
                  GestureDetector(
                    onTap: () => widget.onNavigateToTab?.call(1),
                    child: const Text('Xem tất cả',
                        style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.primary)),
                  ),
                ],
              ),
              const SizedBox(height: 12),

              if (recentCards.isEmpty)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 12),
                  child: Text('Chưa có thẻ nào.', style: TextStyle(color: AppColors.textMuted)),
                )
              else
                for (int i = 0; i < recentCards.length; i++) ...[
                  _buildRecentCardItem(context, recentCards[i]),
                  if (i != recentCards.length - 1) const SizedBox(height: 10),
                ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildQuickAction({required IconData icon, required String label, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: 68,
            height: 56,
            decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(12)),
            child: Icon(icon, color: AppColors.textDark.withValues(alpha: 0.75), size: 22),
          ),
          const SizedBox(height: 6),
          Text(label, style: const TextStyle(fontSize: 11, color: AppColors.textDark, fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }

  Widget _buildRecentCardItem(BuildContext context, NfcCard card) {
    return GestureDetector(
      onTap: () => Navigator.pushNamed(context, '/card_detail', arguments: card.id),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(12)),
        child: Row(
          children: [
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(color: card.color, borderRadius: BorderRadius.circular(8)),
            ),
            const SizedBox(width: 14),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(card.name, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: AppColors.textDark)),
                const SizedBox(height: 2),
                Text(card.type, style: const TextStyle(fontSize: 11, color: AppColors.textMuted)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
