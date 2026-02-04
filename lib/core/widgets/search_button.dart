import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:platzi_store/core/router/app_router.dart';
import 'package:platzi_store/core/theme/app_colors.dart';
import 'package:platzi_store/core/theme/app_icons.dart';
import 'package:platzi_store/core/theme/app_sizes.dart';
import 'package:platzi_store/core/widgets/app_image_card.dart';
import 'package:platzi_store/models/product/product.dart';
import 'package:platzi_store/screens/home/home_provider.dart';
import 'package:provider/provider.dart';

class SearchButton extends StatelessWidget {
  const SearchButton({super.key});

  @override
  Widget build(BuildContext context) {
    return IconButton(onPressed: () => search(context), icon: AppIcons.search);
  }

  void search(BuildContext context) async {
    final product = await showSearch<Product>(
      context: context,
      delegate: _ProductSearchDelegate(),
    );

    if (product != null && context.mounted) {
      context.go(Routes.productWithId(product.id));
    }
  }
}

class _ProductSearchDelegate extends SearchDelegate<Product> {
  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      if (query.isNotEmpty)
        IconButton(
          onPressed: () => query = '',
          icon: Icon(CupertinoIcons.clear, color: AppColors.black),
        ),

      Consumer<HomeProvider>(
        builder: (context, provider, _) {
          return IconButton(
            onPressed: query.isNotEmpty && !provider.loadingSearch
                ? () => provider.search(query)
                : null,
            icon: provider.loadingSearch
                ? Padding(
                    padding: EdgeInsets.all(8.0),
                    child: AspectRatio(
                      aspectRatio: 1,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: AppColors.black,
                      ),
                    ),
                  )
                : AppIcons.search,
          );
        },
      ),

      AppSizes.w12,
    ];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
      onPressed: () => Navigator.pop(context),
      icon: Icon(CupertinoIcons.chevron_back, color: AppColors.black),
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    if (query.isEmpty) return SizedBox.shrink();

    return Consumer<HomeProvider>(
      builder: (context, provider, _) {
        return ListView.builder(
          itemCount: provider.searchList.length,
          itemBuilder: (context, index) {
            return ListTile(
              leading: AppImageCard(
                imageUrl: provider.searchList[index].images.first,
              ),
              title: Text(provider.searchList[index].title),
              subtitle: Text(
                provider.searchList[index].description,
                maxLines: 2,
              ),
              onTap: () {
                final item = provider.searchList[index];
                provider.clearSearchList();
                close(context, item);
              },
            );
          },
        );
      },
    );
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    if (query.isEmpty) return SizedBox.shrink();
    return Consumer<HomeProvider>(
      builder: (context, provider, _) {
        if (provider.searchList.isEmpty) return SizedBox.shrink();

        return ListView.builder(
          itemCount: provider.searchList.length,
          itemBuilder: (context, index) {
            return ListTile(
              title: Text(provider.searchList[index].title),
              onTap: () {
                query = provider.searchList[index].title;
                provider.search(query).then((data) {
                  if (context.mounted) showResults(context);
                });
              },
            );
          },
        );
      },
    );
  }
}
