import 'package:easy_localization/easy_localization.dart';
import 'package:fake_store_task/core/theme/theme_cubit.dart';
import 'package:fake_store_task/features/products/presentation/manager/product_cubit.dart';
import 'package:fake_store_task/features/products/presentation/screens/widgets/products_screen_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProductsScreen extends StatelessWidget {
  const ProductsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          BlocBuilder<ThemeCubit, ThemeMode>(
            builder: (context, themeMode) {
              return IconButton(
                onPressed: () {
                  context.read<ThemeCubit>().toggleTheme();
                },
                icon: Icon(
                  themeMode == ThemeMode.dark
                      ? Icons.light_mode
                      : Icons.dark_mode,
                ),
              );
            },
          ),
        ],
        title: Text("products".tr()),
        centerTitle: true,
        leading: IconButton(
          onPressed: () {
            if (context.locale.languageCode == 'en') {
              context.setLocale(const Locale('ar'));
            } else {
              context.setLocale(const Locale('en'));
            }
          },
          icon: const Icon(Icons.language),
        ),
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          await context.read<ProductCubit>().getProducts();
        },
        child: ProductsScreenBody(),
      ),
    );
  }
}
