import 'dart:convert';
import 'package:crypto/crypto.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/book_model.dart';

class LocalStorageService extends ChangeNotifier {
  List<Book> _books = [];
  bool _isLoading = false;

  List<Book> get books => _books;
  bool get isLoading => _isLoading;

  LocalStorageService() {
    loadBooks();
  }

  String _hashPassword(String password) {
    var bytes = utf8.encode(password);
    var digest = sha256.convert(bytes);
    return digest.toString();
  }

  Future<bool> registerUser(String email, String password) async {
    final prefs = await SharedPreferences.getInstance();
    String hashedPassword = _hashPassword(password);
    Map<String, String> userData = {'email': email, 'password': hashedPassword};
    return await prefs.setString('user_$email', jsonEncode(userData));
  }

  Future<bool> loginUser(String email, String password) async {
    final prefs = await SharedPreferences.getInstance();
    String? userDataString = prefs.getString('user_$email');
    if (userDataString != null) {
      Map<String, dynamic> userData = jsonDecode(userDataString);
      return userData['password'] == _hashPassword(password);
    }
    return false;
  }

  Future<void> loadBooks() async {
    _isLoading = true;
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    String? booksJson = prefs.getString('books_data');
    if (booksJson != null) {
      List<dynamic> decoded = jsonDecode(booksJson);
      _books = decoded.map((item) => Book.fromJson(item)).toList();
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<void> _saveBooks() async {
    final prefs = await SharedPreferences.getInstance();
    String booksJson = jsonEncode(_books.map((b) => b.toJson()).toList());
    await prefs.setString('books_data', booksJson);
    notifyListeners();
  }

  Future<void> addBook(Book book) async {
    _books.add(book);
    await _saveBooks();
  }

  Future<void> updateBook(Book book) async {
    int index = _books.indexWhere((b) => b.id == book.id);
    if (index != -1) {
      _books[index] = book;
      await _saveBooks();
    }
  }

  Future<void> deleteBook(String id) async {
    _books.removeWhere((b) => b.id == id);
    await _saveBooks();
  }
}