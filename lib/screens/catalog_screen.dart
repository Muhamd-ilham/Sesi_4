import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/book.dart';
import '../providers/cart_provider.dart';
import '../providers/theme_provider.dart';
import 'cart_screen.dart';

class BookCatalogScreen extends StatelessWidget {
  const BookCatalogScreen({super.key});

  static const List<Book> _catalogBooks = [
    Book(
      id: 'b1',
      title: 'Pemrograman Flutter & Dart Modern',
      author: 'Nugraha, M.Kom',
      price: 85000,
      coverIcon: Icons.phone_android_rounded,
    ),
    Book(
      id: 'b2',
      title: 'Arsitektur Perangkat Lunak',
      author: 'Yulhan Wahyudin, M.Kom',
      price: 95000,
      coverIcon: Icons.architecture_rounded,
    ),
    Book(
      id: 'b3',
      title: 'Struktur Data & Algoritma',
      author: 'Rinaldi Munir',
      price: 110000,
      coverIcon: Icons.account_tree_rounded,
    ),
    Book(
      id: 'b4',
      title: 'Basis Data Relasional & SQL',
      author: 'Abdul Kadir',
      price: 78000,
      coverIcon: Icons.storage_rounded,
    ),
    Book(
      id: 'b5',
      title: 'Rekayasa Perangkat Lunak Praktis',
      author: 'Roger S. Pressman',
      price: 125000,
      coverIcon: Icons.engineering_rounded,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final isDark = context.watch<ThemeProvider>().isDarkMode;

    return Scaffold(
      appBar: AppBar(
        title: const Text('NusaBookstore'),
        actions: [
          IconButton(
            tooltip: isDark ? 'Ubah ke Light Mode' : 'Ubah ke Dark Mode',
            icon: Icon(isDark ? Icons.light_mode : Icons.dark_mode),
            onPressed: () {
              context.read<ThemeProvider>().toggleTheme();
            },
          ),
          Consumer<CartProvider>(
            builder: (context, cart, _) {
              return IconButton(
                tooltip: 'Keranjang Belanja',
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const CartScreen()),
                  );
                },
                icon: Badge(
                  isLabelVisible: cart.totalItems > 0,
                  label: Text('${cart.totalItems}'),
                  child: const Icon(Icons.shopping_cart_outlined),
                ),
              );
            },
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: _catalogBooks.length,
        itemBuilder: (context, index) {
          final book = _catalogBooks[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 26,
                    child: Icon(book.coverIcon, size: 28),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          book.title,
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          book.author,
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                        const SizedBox(height: 6),
                        Text(
                          CartProvider.formatRupiah(book.price),
                          style: Theme.of(context).textTheme.titleSmall?.copyWith(
                                color: Theme.of(context).colorScheme.primary,
                                fontWeight: FontWeight.w700,
                              ),
                        ),
                        const SizedBox(height: 10),
                        ElevatedButton.icon(
                          onPressed: () {
                            context.read<CartProvider>().addItem(book);
                            ScaffoldMessenger.of(context)
                              ..hideCurrentSnackBar()
                              ..showSnackBar(
                                SnackBar(
                                  content: Text(
                                    '${book.title} ditambahkan ke keranjang',
                                  ),
                                  duration: const Duration(seconds: 1),
                                ),
                              );
                          },
                          icon: const Icon(Icons.add_shopping_cart),
                          label: const Text('Tambah ke Keranjang'),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}