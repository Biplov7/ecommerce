import 'package:ecommerce/model/product_model.dart';
import 'package:ecommerce/services/product_services.dart';
import 'package:get/get.dart';

class ProductController extends GetxController{
  var isLoading = false.obs;
  var productModel = ProductModel(success: true, data: []).obs;


  Future getProduct() async {
    try{
      isLoading(true);
      var response = await ProductServices.getProduct();
      if(response.statusCode==200){
        productModel.value = ProductModel.fromJson(response.data);
      }
    }finally{
      isLoading(false);
    }
  }

  @override
  void onInit() {
    super.onInit();
    getProduct();
  }
}