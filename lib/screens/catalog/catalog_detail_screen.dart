import 'package:flutter/material.dart';
import 'package:platzi_store/core/l10n/app_strings.dart';
import 'package:platzi_store/core/theme/app_colors.dart';
import 'package:platzi_store/core/theme/app_icons.dart';
import 'package:platzi_store/core/theme/app_sizes.dart';
import 'package:platzi_store/core/widgets/product_view.dart';
import 'package:platzi_store/models/product/product.dart';
import 'package:platzi_store/service/network_service.dart';

class CatalogDetailScreen extends StatelessWidget {
  final String catalogID;
  const CatalogDetailScreen({super.key, required this.catalogID});

  Future<List<Product>> _products(String categoryID) async {
    final data = await Network.request(
      api: Apis.productsByCategory(categoryID),
    );

    if (data != null) {
      return Network.parseProductList(data);
    } else {
      throw Exception('Failed to load Product');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: AppColors.white,
        surfaceTintColor: AppColors.white,
        title: Text(AppStrings.product),
        actions: [
          IconButton(onPressed: () {}, icon: AppIcons.search),
          AppSizes.w12,
        ],
      ),
      body: FutureBuilder<List<Product>>(
        future: _products(catalogID),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasData) {
            if (snapshot.data!.isEmpty) return const SizedBox.shrink();
            return ProductView(products: snapshot.data!);
          }
          return Center(child: Text('Error: ${snapshot.error}'));
        },
      ),
    );
  }
}
