import 'package:flutter/material.dart';

class Product {
  final String name;
  final String details;
  final String image;
  final double price;
  final double rating;

  Product({
    required this.name,
    required this.details,
    required this.image,
    required this.price,
    required this.rating,
  });
}
