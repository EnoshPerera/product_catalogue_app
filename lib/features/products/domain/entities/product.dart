import 'package:equatable/equatable.dart';

class Product extends Equatable {
  const Product({
    required this.id,
    required this.name,
    required this.category,
    required this.description,
    required this.imageUrl,
    required this.price,
  });

  final int id;
  final String name;
  final String category;
  final String description;
  final String imageUrl;
  final double price;

  @override
  List<Object> get props => [id, name, category, description, imageUrl, price];
}
