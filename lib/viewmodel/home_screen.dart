
import 'package:task_1/view/add_product_screen.dart';
import 'package:task_1/view/loading_shimmer.dart';
import 'package:task_1/viewmodel/product_view_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:cached_network_image/cached_network_image.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List fruits = [
    "apple",
    "mango",
    "grapes",
    "apple",
    "mango",
    "grapes",
    "apple",
    "mango",
    "grapes",
  ];

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      try {
        context.read<ProductViewModel?>()?.getAllProduct();
      } catch (_) {}
    });
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<ProductViewModel?>();

    return Scaffold(
      body: ListView(
        children: [
          // Fruits horizontal list
          SizedBox(
            height: 100,
            width: double.infinity,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: fruits.length,
              shrinkWrap: true,
              physics: const ScrollPhysics(),
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.only(right: 12.0),
                  child: Column(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(100),
                        child: Image.asset(
                          "assets/images/images.png",
                          height: 70,
                          width: 70,
                          fit: BoxFit.cover,
                        ),
                      ),
                      Text(fruits[index]),
                    ],
                  ),
                );
              },
            ),
          ),

          // All products
          vm == null || vm.loading
              ? const LoadingShimmer()
              : vm.allProducts.isEmpty
              ? const Center(
            child: Padding(
              padding: EdgeInsets.all(20.0),
              child: Text("No products"),
            ),
          )
              : ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: vm.allProducts.length,
            itemBuilder: (context, index) {
              final product = vm.allProducts[index];

              return Slidable(
                key: ValueKey(
                  product.id.isNotEmpty
                      ? product.id
                      : index,
                ),

                endActionPane: ActionPane(
                  motion: const ScrollMotion(),
                  children: [
                    // Edit product
                    SlidableAction(
                      flex: 2,
                      onPressed: (context) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                AddProductScreen(
                                  productId: product.id,
                                ),
                          ),
                        ).then((_) {
                          vm.getAllProduct();
                        });
                      },
                      backgroundColor:
                      const Color(0xFF7BC043),
                      foregroundColor: Colors.white,
                      icon: Icons.edit,
                      label: 'Edit',
                    ),

                    // Delete product
                    SlidableAction(
                      onPressed: (context) async {
                        await vm.deleteProduct(product.id);
                        await vm.getAllProduct();
                      },
                      backgroundColor: Colors.red,
                      foregroundColor: Colors.white,
                      icon: Icons.delete,
                      label: 'Delete',
                    ),
                  ],
                ),

                // Product details
                child: ListTile(
                  leading: ClipRRect(
                    borderRadius: BorderRadius.circular(100),
                    child: CachedNetworkImage(
                      height: 50,
                      width: 50,
                      fit: BoxFit.cover,
                      imageUrl: product.imageUrl.toString(),

                      placeholder: (context, url) =>
                      const Center(
                        child: CircularProgressIndicator(),
                      ),

                      errorWidget: (context, url, error) =>
                      const Icon(Icons.error),
                    ),
                  ),


                  title: Text(
                    product.name,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  subtitle: Column(
                    crossAxisAlignment:
                    CrossAxisAlignment.start,
                    children: [
                      Text(
                        product.price.toString(),
                        style: const TextStyle(
                          color: Colors.grey,
                        ),
                      ),
                      Text(
                        product.desc,
                        style: const TextStyle(
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
