import '../domain/models/brand.dart';
import '../domain/models/product.dart';

final List<Product> dummyProducts = [
  Product(
    id: 1,
    title: 'Advanced Smart Watch with Heart Rate Monitor',
    price: 99.99,
    imageUrl:
        'https://istarmax.com/wp-content/uploads/2025/01/gtl2-smart-fitness-tracker-6.jpg',
    rating: 4.5,
    reviewsCount: 120,
    isFavorite: true,
  ),
  Product(
    id: 2,
    title: 'Apple Iphone 11 Pro Max - Iphone 11 Pro Max',
    price: 199.99,
    imageUrl:
        'https://www.vhv.rs/dpng/d/587-5876849_apple-iphone-11-pro-max-iphone-11-pro.png',
    rating: 4.2,
    reviewsCount: 85,
  ),
  Product(
    id: 3,
    title:
        'Wireless speaker JBL Charge 2+ Loudspeaker JBL Flip 3, bluetooth, blue',
    price: 59.99,
    imageUrl:
        'https://e7.pngegg.com/pngimages/483/24/png-clipart-wireless-speaker-jbl-charge-2-loudspeaker-jbl-flip-3-bluetooth-blue-charge.png',
    rating: 4.8,
    reviewsCount: 210,
  ),
  Product(
    id: 4,
    title: 'Office Chair On Tranparent, Revolving Chair, Move Able Chair',
    price: 249.99,
    imageUrl:
        'https://png.pngtree.com/png-vector/20241227/ourlarge/pngtree-office-chair-on-tranparent-png-image_14911143.png',
    rating: 4.0,
    reviewsCount: 60,
  ),
  Product(
    id: 5,
    title: 'Professional Gaming Mouse with RGB Lighting',
    price: 49.99,
    imageUrl:
        'https://w3.pngaura.com/assets/images/posts/transparent/674ed0dfc1ddb_nazim121_wireless_gaming_mouse_cordless_precision_technology_on_527ad371-a5d9-45b0-8a43-eb76d4aed426_clipdrop-background-removal.png',
    rating: 4.6,
    reviewsCount: 155,
  ),
  Product(
    id: 6,
    title: '4K Ultra HD Monitor for Gaming and Design',
    price: 349.99,
    imageUrl:
        'https://e7.pngegg.com/pngimages/445/525/png-clipart-nvidia-g-sync-displayport-computer-monitors-4k-resolution-asus-rog-swift-pg-9q-video-game-articles-display-advertising-computer-monitor-accessory.png',
    rating: 4.7,
    reviewsCount: 95,
  ),
  Product(
    id: 7,
    title: 'Stylish Backpack for Laptops and Travel',
    price: 79.99,
    imageUrl:
        'https://img.freepik.com/free-psd/vintage-leather-backpack-travel-bag-stylish-design_632498-51067.jpg?semt=ais_items_boosted&w=740',
    rating: 4.3,
    reviewsCount: 70,
  ),
  Product(
    id: 8,
    title: 'Compact Digital Camera with Zoom Lens',
    price: 299.99,
    imageUrl:
        'https://img.favpng.com/23/17/12/zoom-lens-nikon-coolpix-p900-16-0-mp-compact-digital-camera-png-favpng-9sb4wkt39Xq1FbRAvyeLrdFbD.jpg',
    rating: 4.1,
    reviewsCount: 45,
  ),
  Product(
    id: 9,
    title: 'Premium Coffee Maker with Grinder',
    price: 129.99,
    imageUrl:
        'https://img.freepik.com/premium-vector/realistic-coffee-machine-with-white-coffee-cup-isolated-transparent-background-coffee-maker-3d-vector-illustration_545793-382.jpg',
    rating: 4.9,
    reviewsCount: 300,
  ),
];

final List<Brand> dummyBrands = [
  Brand(
    name: 'Brand A',
    logoUrl: 'https://via.placeholder.com/100x50/336699/FFFFFF?text=Brand+A',
  ),
  Brand(
    name: 'Brand B',
    logoUrl: 'https://via.placeholder.com/100x50/FF9900/FFFFFF?text=Brand+B',
  ),
  Brand(
    name: 'Brand C',
    logoUrl: 'https://via.placeholder.com/100x50/66CC66/FFFFFF?text=Brand+C',
  ),
  Brand(
    name: 'Brand D',
    logoUrl: 'https://via.placeholder.com/100x50/CC3366/FFFFFF?text=Brand+D',
  ),
  Brand(
    name: 'Brand E',
    logoUrl: 'https://via.placeholder.com/100x50/663399/FFFFFF?text=Brand+E',
  ),
];

// وهكذا لكل الـ dummy data اللي بتستخدمها
