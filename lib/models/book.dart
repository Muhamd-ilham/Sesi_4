import 'package:flutter/material.dart';

class Book {
  final String id;
  final String title;
  final String author;
  final int price;
  final IconData coverIcon;

  const Book({
    required this.id,
    required this.title,
    required this.author,
    required this.price,
    this.coverIcon = Icons.menu_book_rounded,
  });
}

class CartItem {
  final Book book;
  int quantity;

  CartItem({
    required this.book,
    this.quantity = 1,
  });

  int get subtotal => book.price * quantity;
}