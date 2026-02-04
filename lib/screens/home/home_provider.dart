import 'package:flutter/material.dart';
import 'package:platzi_store/models/product/product.dart';
import 'package:platzi_store/service/network_service.dart';

class HomeProvider extends ChangeNotifier {
  static const _limit = 10;
  int _offset = 0;
  bool _stopPagination = false;
  bool loading = false;
  bool loadingSearch = false;

  List<Product> _items = [];
  List<Product> _searchList = [];
  List<Product> get items => _items;
  List<Product> get searchList => _searchList;

  void fetchProducts() async {
    if(_stopPagination || loading) return;

    loading = true;
    notifyListeners();

    final data = await Network.request(api: Apis.products, queryParams: Apis.paginationProduct(_offset, _limit));

    if(data == null) {
      _stopPagination = true;
      loading = false;
      notifyListeners();
      return;
    }

    final products = Network.parseProductList(data);
    _items.addAll(products);
    
    _offset += _limit;
    if(products.length < _limit) {
      _stopPagination = true;
    }
    loading = false;
    notifyListeners();
  }

  Future<void> onRefresh() async {
    loading = true;
    notifyListeners();

    final data = await Network.request(api: Apis.products, queryParams: Apis.paginationProduct(0, _limit));

    if(data == null) {
      loading = false;
      notifyListeners();
      return;
    }

    final products = Network.parseProductList(data);
    _items.addAll(products);
    _offset = _limit;
    loading = false;
    notifyListeners();
  }

  Future<void> search(String text) async {
    loadingSearch = true;
    notifyListeners();

    final data = await Network.request(api: Apis.products, queryParams: Apis.searchProduct(text));

    if(data == null) {
      loadingSearch = false;
      notifyListeners();
      return;
    }

    _searchList = Network.parseProductList(data);
    loadingSearch = false;
    notifyListeners();
  }

  void clearSearchList() {
    _searchList = [];
    notifyListeners();
  }
}