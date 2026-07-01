import 'package:easy_localization/easy_localization.dart';
import 'package:fake_store_task/features/products/presentation/manager/product_cubit.dart';
import 'package:fake_store_task/features/products/presentation/screens/widgets/product_details_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProductDetailsScreen extends StatelessWidget {
  const ProductDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Product Details".tr()),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
            context.read<ProductCubit>().getProducts();
          },
        ),
      ),
      body: ProductDetailsBody(),
    );
  }
}
