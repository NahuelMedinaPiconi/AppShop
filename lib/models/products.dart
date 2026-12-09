// To parse this JSON data, do
//
//     final product = productFromMap(jsonString);

import 'dart:convert';

class Product {
  Product({
    required this.aviable,
    required this.nom,
    this.foto,
    required this.preu,
    this.id
  });

  bool aviable;
  String nom;
  String? foto;
  double preu;

  String? id;

  factory Product.fromJson(String str) => Product.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory Product.fromMap(Map<String, dynamic> json) => Product(
    aviable: json["aviable"],
    nom: json["nom"],
    foto: json["foto"],
    preu: json["preu"].toDouble(),
  );

  Map<String, dynamic> toMap() => {
    "aviable": aviable,
    "nom": nom,
    "foto": foto,
    "preu": preu,
  };

  Product copy() => Product(
    aviable: this.aviable,
    nom: this.nom,
    foto: this.foto,
    id: this.id,
    preu: this.preu
  );
}