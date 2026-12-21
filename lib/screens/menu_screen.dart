import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../data/menu_data.dart';
import '../models/product.dart';
import '../providers/cart_provider.dart';
import '../theme/app_theme.dart';

class MenuScreen extends StatefulWidget {
  const MenuScreen({super.key});

  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> {
  String _selectedCategory = 'Все';
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final filtered = menuProducts.where((p) {
      final matchesCat =
          _selectedCategory == 'Все' || p.category == _selectedCategory;
      final q = _query.toLowerCase();
      final matchesQ =
          p.nameKz.toLowerCase().contains(q) ||
          p.nameRu.toLowerCase().contains(q);
      return matchesCat && matchesQ;
    }).toList();

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(14, 14, 14, 8),
          child: TextField(
            onChanged: (v) => setState(() => _query = v),
            decoration: InputDecoration(
              hintText: 'Поиск: сандэ, маракуйя, вафли...',
              prefixIcon: const Icon(Icons.search, color: AppTheme.primaryBlue),
              filled: true,
              fillColor: Colors.white.withValues(alpha: 0.95),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(18),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ),
        SizedBox(
          height: 42,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 14),
            itemCount: menuCategories.length,
            separatorBuilder: (_, __) => const SizedBox(width: 8),
            itemBuilder: (context, i) {
              final cat = menuCategories[i];
              final active = cat == _selectedCategory;
              return ChoiceChip(
                label: Text(
                  cat,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: active ? Colors.white : AppTheme.primaryBlue,
                  ),
                ),
                selected: active,
                selectedColor: AppTheme.primaryBlue,
                backgroundColor: Colors.white.withValues(alpha: 0.92),
                onSelected: (_) => setState(() => _selectedCategory = cat),
              );
            },
          ),
        ),
        const SizedBox(height: 8),
        Expanded(
          child: ListView.separated(
            padding: const EdgeInsets.fromLTRB(14, 4, 14, 16),
            itemCount: filtered.length,
            separatorBuilder: (_, __) => const SizedBox(height: 10),
            itemBuilder: (context, i) {
              final p = filtered[i];
              return InkWell(
                onTap: () => showProductOptionsSheet(context, p),
                borderRadius: BorderRadius.circular(20),
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.95),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 54,
                        height: 54,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: const Color(0xFFEBF7FC),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Text(
                          p.emoji,
                          style: const TextStyle(fontSize: 28),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              p.nameKz,
                              style: const TextStyle(
                                fontWeight: FontWeight.w900,
                                fontSize: 13,
                              ),
                            ),
                            Text(
                              p.nameRu,
                              style: const TextStyle(
                                color: Colors.black54,
                                fontSize: 11,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Row(
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 3,
                                  ),
                                  decoration: BoxDecoration(
                                    color:
                                        (p.badge == 'new' ||
                                            p.category == 'Вафли')
                                        ? AppTheme.accentRed
                                        : AppTheme.accentYellow,
                                    borderRadius: BorderRadius.circular(99),
                                  ),
                                  child: Text(
                                    p.formattedPrice,
                                    style: TextStyle(
                                      fontSize: 11,
                                      fontWeight: FontWeight.w900,
                                      color:
                                          (p.badge == 'new' ||
                                              p.category == 'Вафли')
                                          ? Colors.white
                                          : Colors.black87,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 6),
                                if (p.badge == 'top')
                                  const Text(
                                    '👑',
                                    style: TextStyle(fontSize: 12),
                                  ),
                                if (p.badge == 'new')
                                  const Text(
                                    'ЖАҢА',
                                    style: TextStyle(
                                      fontSize: 10,
                                      fontWeight: FontWeight.w900,
                                      color: AppTheme.accentRed,
                                    ),
                                  ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const CircleAvatar(
                        radius: 16,
                        backgroundColor: AppTheme.primaryBlue,
                        child: Icon(Icons.add, color: Colors.white, size: 18),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

void showProductOptionsSheet(BuildContext context, Product product) {
  String size = 'M';
  String sugar = '100%';
  String ice = 'Обычный';

  showModalBottomSheet(
    context: context,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (ctx) => StatefulBuilder(
      builder: (ctx, setModalState) {
        final price = (size == 'L' && product.priceL != null)
            ? product.priceL!
            : product.price;
        return Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${product.emoji} ${product.nameKz}',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w900,
                ),
              ),
              Text(
                product.nameRu,
                style: const TextStyle(color: Colors.black54),
              ),
              const SizedBox(height: 6),
              Text(
                '$price ₸',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w900,
                  color: AppTheme.accentRed,
                ),
              ),
              const SizedBox(height: 14),
              if (product.priceL != null) ...[
                const Text(
                  'Размер',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
                ),
                const SizedBox(height: 6),
                Row(
                  children: ['M', 'L']
                      .map(
                        (s) => Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: ChoiceChip(
                            label: Text(s == 'M' ? 'M (500 мл)' : 'L (700 мл)'),
                            selected: size == s,
                            onSelected: (_) => setModalState(() => size = s),
                          ),
                        ),
                      )
                      .toList(),
                ),
                const SizedBox(height: 10),
              ],
              if (!product.noOptions) ...[
                const Text(
                  'Сахар',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
                ),
                const SizedBox(height: 6),
                Wrap(
                  spacing: 8,
                  children: ['0%', '50%', '100%']
                      .map(
                        (s) => ChoiceChip(
                          label: Text(s),
                          selected: sugar == s,
                          onSelected: (_) => setModalState(() => sugar = s),
                        ),
                      )
                      .toList(),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Лёд',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
                ),
                const SizedBox(height: 6),
                Wrap(
                  spacing: 8,
                  children: ['Без льда', 'Мало', 'Обычный']
                      .map(
                        (i) => ChoiceChip(
                          label: Text(i),
                          selected: ice == i,
                          onSelected: (_) => setModalState(() => ice = i),
                        ),
                      )
                      .toList(),
                ),
                const SizedBox(height: 14),
              ],
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    context.read<CartProvider>().addItem(
                      product,
                      size: size,
                      sugar: sugar,
                      ice: ice,
                    );
                    Navigator.pop(ctx);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Добавлено в корзину!'),
                        duration: Duration(seconds: 1),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.accentYellow,
                    foregroundColor: Colors.black87,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  child: const Text(
                    'Добавить в корзину',
                    style: TextStyle(fontWeight: FontWeight.w900),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    ),
  );
}
