import '../../domain/entities/product.dart';

class MockProductDataSource {
  const MockProductDataSource();

  Future<List<Product>> fetchProducts() async {
    await Future<void>.delayed(const Duration(milliseconds: 700));
    return _products;
  }

  static const _products = [
    Product(
      id: 1,
      name: 'Minimal Leather Backpack',
      category: 'Accessories',
      description:
          'A clean everyday backpack with a padded laptop sleeve, '
          'durable lining, and comfortable adjustable straps.',
      imageUrl:
          'https://images.unsplash.com/photo-1553062407-98eeb64c6a62'
          '?auto=format&fit=crop&w=800&q=80',
      price: 89.00,
    ),
    Product(
      id: 2,
      name: 'Everyday Running Shoes',
      category: 'Footwear',
      description:
          'Lightweight trainers built with a breathable upper and '
          'responsive cushioning for all-day comfort.',
      imageUrl:
          'https://images.unsplash.com/photo-1542291026-7eec264c27ff'
          '?auto=format&fit=crop&w=800&q=80',
      price: 119.00,
    ),
    Product(
      id: 3,
      name: 'Classic Steel Watch',
      category: 'Accessories',
      description:
          'A timeless stainless-steel watch with a minimal dial and '
          'a reliable quartz movement.',
      imageUrl:
          'https://images.unsplash.com/photo-1523275335684-37898b6baf30'
          '?auto=format&fit=crop&w=800&q=80',
      price: 149.00,
    ),
    Product(
      id: 4,
      name: 'Studio Headphones',
      category: 'Electronics',
      description:
          'Immersive over-ear headphones with balanced sound, soft '
          'ear cushions, and reliable wireless playback.',
      imageUrl:
          'https://images.unsplash.com/photo-1505740420928-5e560c06d30e'
          '?auto=format&fit=crop&w=800&q=80',
      price: 179.00,
    ),
    Product(
      id: 5,
      name: 'Modern Lounge Chair',
      category: 'Home',
      description:
          'A sculpted accent chair designed to bring warmth, comfort, '
          'and modern character to your living space.',
      imageUrl:
          'https://images.unsplash.com/photo-1567538096630-e0c55bd6374c'
          '?auto=format&fit=crop&w=800&q=80',
      price: 249.00,
    ),
    Product(
      id: 6,
      name: 'Polarised Sunglasses',
      category: 'Accessories',
      description:
          'Lightweight everyday sunglasses with full UV protection '
          'and glare-reducing polarised lenses.',
      imageUrl:
          'https://images.unsplash.com/photo-1511499767150-a48a237f0083'
          '?auto=format&fit=crop&w=800&q=80',
      price: 69.00,
    ),
  ];
}
