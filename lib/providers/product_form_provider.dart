import 'package:flutter/material.dart';
import 'package:productes_app/models/products.dart';

class ProductFormProvider extends ChangeNotifier{
  GlobalKey<FormState> formKey = new GlobalKey<FormState>();

  Product tempProduct;

  ProductFormProvider(this.tempProduct);

  bool isValidForm() {
    print(tempProduct.nom);
    return formKey.currentState?.validate() ?? false;
  }

  updateAviability(bool value) {
    this.tempProduct.aviable = value;
    notifyListeners();
  }
}