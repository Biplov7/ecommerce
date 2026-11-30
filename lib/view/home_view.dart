import 'package:ecommerce/controller/auth_controller.dart';
import 'package:ecommerce/controller/product_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get_instance/get_instance.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:get/route_manager.dart';

class HomeView extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    var authController = Get.find<AuthController>();
    var productController = Get.find<ProductController>();
    return Scaffold(
      appBar: AppBar(
        title: Text("Home Page"),
        actions: [
          IconButton(
            onPressed: () {
              Get.defaultDialog(
                title: "Warning",
                content: Text("Are you sure you want to logout"),
                actions: [
                  OutlinedButton(
                    onPressed: () {
                      Get.back();
                    },
                    child: Text("No"),
                  ),
                  FilledButton(
                    onPressed: () {
                      authController.logout();
                    },
                    child: Text("Yes"),
                  ),
                ],
              );
            },
            icon: Icon(Icons.logout),
          ),
        ],
      ),
      body: Obx(() {
        if (productController.isLoading.value == true) {
          return Center(child: CircularProgressIndicator());
        }
        return Padding(
          padding: EdgeInsets.all(20),
          child: SingleChildScrollView(
            child: Column(
              children: [
                ListView.builder(
                  itemCount: productController.productModel.value.data.length,
                  shrinkWrap: true,
                  itemBuilder: (context, index) {
                    var product =
                        productController.productModel.value.data[index];
                    return Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.3),
                              blurRadius: 2,
                              offset: Offset(0, 3),
                            ),
                          ],
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: ListTile(
                          leading: CircleAvatar(
                            backgroundImage: NetworkImage('${product.image}'),
                          ),
                          title: Text("${product.title}"),
                          // subtitle: Text("${product.description}"),
                          trailing: Text("${product.price}"),
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        );
      }),
    );
  }
}
