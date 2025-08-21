import 'package:flutter/material.dart';
import '../models/bag.dart';

class BagProvider with ChangeNotifier {
  List<Bag> _bags = sampleBags;
  String _selectedCategory = 'All';

  List<Bag> get bags {
    if (_selectedCategory == 'All') {
      return _bags;
    }
    return _bags.where((bag) => bag.category == _selectedCategory).toList();
  }

  List<Bag> get allBags => _bags;

  String get selectedCategory => _selectedCategory;

  List<String> get categories {
    Set<String> categorySet = _bags.map((bag) => bag.category).toSet();
    List<String> categories = ['All'];
    categories.addAll(categorySet);
    return categories;
  }

  void setCategory(String category) {
    _selectedCategory = category;
    notifyListeners();
  }

  Bag findById(String id) {
    return _bags.firstWhere((bag) => bag.id == id);
  }

  List<String> get brands {
    return _bags.map((bag) => bag.brand).toSet().toList();
  }
}
