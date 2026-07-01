import 'package:fake_store_task/features/products/presentation/manager/product_cubit.dart';
import 'package:fake_store_task/features/products/presentation/manager/product_state.dart';
import 'package:fake_store_task/features/products/presentation/screens/widgets/product_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProductsScreenBody extends StatelessWidget {
  const ProductsScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProductCubit, ProductState>(
      builder: (context, state) {
        if (state is ProductLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state is ProductFailure) {
          return Center(child: Text(state.message));
        }

        if (state is ProductSuccess) {
          return ListView.builder(
            itemCount: state.products.length,
            itemBuilder: (context, index) {
              return ProductItem(product: state.products[index]);
            },
          );
        }

        return const SizedBox();
      },
    );
  }
}
