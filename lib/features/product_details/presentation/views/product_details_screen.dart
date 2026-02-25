import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../product_details_cubit/product_details_cubit.dart';
import '../widgets/product_image_section.dart';
import '../widgets/price_section.dart';
import '../widgets/product_info_section.dart';

class ProductDetailsScreen extends StatefulWidget {
  final int productId;

  const ProductDetailsScreen({
    super.key,
    required this.productId,
  });

  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {

  @override
  void initState() {
    super.initState();

    /// Fetch product details from API
    context.read<ProductDetailsCubit>().getProductItem(widget.productId);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Product Details"),
        centerTitle: true,
      ),
      body: BlocBuilder<ProductDetailsCubit, ProductDetailsState>(
        builder: (context, state) {

          if (state is ProductDetailsLoading) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (state is ProductDetailsError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(state.message),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: () {
                      context
                          .read<ProductDetailsCubit>()
                          .getProductItem(widget.productId);
                    },
                    child: const Text("Retry"),
                  )
                ],
              ),
            );
          }

          if (state is ProductDetailsSuccess) {

            final product = state.product;

            return SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  ProductImageSection(
                    imageUrl: product.thumbnail,
                  ),

                  const SizedBox(height: 16),

                  ProductInfoSection(
                    title: product.title,
                    productId: product.id,
                  ),

                  const SizedBox(height: 16),

                  PriceSection(
                    price: product.price,
                  ),

                ],
              ),
            );
          }

          return const SizedBox();
        },
      ),
    );
  }
}