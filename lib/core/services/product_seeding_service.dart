import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_ecommerce_app/features/categories/data/static_categories.dart';
import 'package:flutter_ecommerce_app/features/products/data/models/product_model.dart';
import 'package:flutter_ecommerce_app/features/products/data/models/review_model.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class ProductSeedingService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<bool> _safeCommit(WriteBatch batch) async {
    try {
      await batch.commit();
      return true;
    } on FirebaseException catch (e) {
      debugPrint('? [Firestore Batch] Firebase error [${e.code}]: ${e.message}');
      return false;
    } on PlatformException catch (e) {
      debugPrint('? [Firestore Batch] Platform error: ${e.message}');
      return false;
    } catch (e) {
      debugPrint('? [Firestore Batch] Error: $e');
      return false;
    }
  }

  Future<void> seedAll() async {
    debugPrint('?? [Firestore] Starting data check…');
    await Future.wait([
      seedProducts(),
      seedCategories(),
      seedCoupons(),
      seedBanners(),
    ]);
    debugPrint('? [Firestore] All checks completed.');
  }

  Future<void> seedProducts() async {
    try {
      debugPrint('? [Firestore] Checking products collection…');
      final snapshot = await _firestore.collection('products').limit(1).get();

      if (snapshot.docs.isEmpty) {
        debugPrint(
          '?? [Firestore] Products collection is empty. Auto-seeding default mock products…',
        );
        await forceSeedProducts();
        return;
      }

      debugPrint(
        '? [Firestore] Products collection exists '
        '(${snapshot.docs.length}+ document(s) found).',
      );
    } on FirebaseException catch (e) {
      debugPrint(
        '? [Firestore] Products check failed – '
        'Firebase error [${e.code}]: ${e.message}',
      );
    } catch (e) {
      debugPrint('? [Firestore] Products check failed – unexpected error: $e');
    }
  }

  Future<bool> forceSeed() => forceSeedProducts();

  Future<bool> forceSeedProducts() async {
    try {
      debugPrint('?? [Firestore] Starting forced re-seeding of products and categories…');

      // 1. Clear existing collections
      await _clearCollection('products');
      await _clearCollection('categories');

      // 2. Re-seed Categories (using existing logic)
      final categoriesCollection = _firestore.collection('categories');
      final categoriesBatch = _firestore.batch();
      for (final category in appCategories) {
        final data = Map<String, dynamic>.from(category)..remove('icon');
        if (data['subcategories'] != null) {
          data['subcategories'] = (data['subcategories'] as List)
              .map(
                (sub) =>
                    Map<String, dynamic>.from(sub as Map<String, dynamic>)
                      ..remove('icon'),
              )
              .toList();
        }
        categoriesBatch.set(categoriesCollection.doc(), data);
      }
      final categoriesSuccess = await _safeCommit(categoriesBatch);
      if (!categoriesSuccess) {
        debugPrint('? [Firestore] Skipping further seeding due to permission error.');
        return false;
      }
      debugPrint('? [Firestore] ${appCategories.length} categories re-seeded.');

      // 3. Generate Mock Products (Bilingual, 2 products per subcategory)
      final List<ProductModel> generatedProducts = [];
      int currentProductId = 10001;

      // Subcategory local names lookup
      final Map<String, String> subcategoryArabicNames = {
        'smartphones': 'هاتف ذكي',
        'laptops': 'كمبيوتر محمول',
        'headphones': 'سماعات رأس',
        'cameras': 'كاميرا رقمية',
        'smart_watches': 'ساعة ذكية',
        'televisions': 'شاشة تلفزيون',
        't_shirts': 'تيشرت قطني',
        'jeans': 'بنطلون جينز',
        'suits': 'بدلة كاملة',
        'shoes': 'حذاء كاجوال',
        'accessories': 'إكسسوارات نسائية',
        'dresses': 'فستان أنيق',
        'tops': 'بلوزة صيفية',
        'skirts': 'تنورة قصيرة',
        'heels': 'حذاء كعب عالي',
        'jewelry': 'مجوهرات فاخرة',
        'baby_clothing': 'ملابس أطفال حديثي الولادة',
        'boys': 'ملابس أولاد كاجوال',
        'girls': 'ملابس بنات أنيقة',
        'school_uniforms': 'زي مدرسي',
        'kids_shoes': 'حذاء أطفال مريح',
        'bedding': 'مفروشات سرير',
        'bath': 'أدوات حمام ممتازة',
        'lighting': 'إضاءة وديكور',
        'storage': 'منظمات وتخزين',
        'decor': 'ديكور منزلي راقي',
        'living_room': 'أثاث صالة المعيشة',
        'bedroom': 'أثاث غرفة النوم',
        'office': 'مكتب دراسي وعملي',
        'outdoor': 'جلسة خارجية للحدائق',
        'dining': 'طاولة طعام راقية',
        'cookware': 'أواني طهي ممتازة',
        'appliances': 'أجهزة مطبخ حديثة',
        'tableware': 'أطباق طعام فاخرة',
        'utensils': 'أدوات مطبخ عملية',
        'makeup': 'مستحضرات تجميل',
        'skincare': 'منتجات العناية بالبشرة',
        'haircare': 'منتجات العناية بالشعر',
        'fragrance': 'عطور فاخرة وجذابة',
        'tools': 'أدوات تصفيف',
        'gym': 'أدوات رياضية للصالات',
        'running': 'أحذية ومستلزمات الجري',
        'cycling': 'درجات ومستلزمات القيادة',
        'swimming': 'نظارات ومستلزمات سباحة',
        'team_sports': 'كرات وأدوات للفرق',
      };

      final Map<String, String> subcategoryEnglishNames = {
        'smartphones': 'Smartphone',
        'laptops': 'Laptop',
        'headphones': 'Headphones',
        'cameras': 'Digital Camera',
        'smart_watches': 'Smart Watch',
        'televisions': 'Smart TV',
        't_shirts': 'Cotton T-Shirt',
        'jeans': 'Denim Jeans',
        'suits': 'Formal Suit',
        'shoes': 'Casual Shoes',
        'accessories': 'Fashion Accessories',
        'dresses': 'Elegant Dress',
        'tops': 'Summer Top',
        'skirts': 'Casual Skirt',
        'heels': 'High Heels',
        'jewelry': 'Luxury Jewelry',
        'baby_clothing': 'Baby Clothing Set',
        'boys': 'Boys Outfit',
        'girls': 'Girls Dress',
        'school_uniforms': 'School Uniform',
        'kids_shoes': 'Kids Sneakers',
        'bedding': 'Bedding Set',
        'bath': 'Bath Accessories',
        'lighting': 'Decorative Lighting',
        'storage': 'Storage Organizer',
        'decor': 'Home Decor Item',
        'living_room': 'Living Room Sofa',
        'bedroom': 'Bedroom Wardrobe',
        'office': 'Study/Office Desk',
        'outdoor': 'Outdoor Patio Furniture',
        'dining': 'Dining Table Set',
        'cookware': 'Cookware Set',
        'appliances': 'Kitchen Appliance',
        'tableware': 'Tableware Set',
        'utensils': 'Kitchen Utensils',
        'makeup': 'Cosmetics Makeup',
        'skincare': 'Skincare Treatment',
        'haircare': 'Haircare Treatment',
        'fragrance': 'Luxury Perfume',
        'tools': 'Styling Tools',
        'gym': 'Gym Fitness Equipment',
        'running': 'Running Gear/Shoes',
        'cycling': 'Cycling Bike',
        'swimming': 'Swimming Goggles',
        'team_sports': 'Team Sports Equipment',
      };

      // Keywords for images
      final Map<String, String> subcategoryKeywords = {
        'smartphones': 'smartphone',
        'laptops': 'laptop',
        'headphones': 'headphones',
        'cameras': 'camera',
        'smart_watches': 'smartwatch',
        'televisions': 'television',
        't_shirts': 'tshirt',
        'jeans': 'jeans',
        'suits': 'suit',
        'shoes': 'shoes',
        'accessories': 'wallet',
        'dresses': 'dress',
        'tops': 'blouse',
        'skirts': 'skirt',
        'heels': 'heels',
        'jewelry': 'jewelry',
        'baby_clothing': 'babyclothing',
        'boys': 'boyclothing',
        'girls': 'girldress',
        'school_uniforms': 'schooluniform',
        'kids_shoes': 'kidsneakers',
        'bedding': 'bedding',
        'bath': 'towel',
        'lighting': 'lamp',
        'storage': 'organizer',
        'decor': 'vase',
        'living_room': 'sofa',
        'bedroom': 'wardrobe',
        'office': 'desk',
        'outdoor': 'patio',
        'dining': 'diningtable',
        'cookware': 'cookware',
        'appliances': 'blender',
        'tableware': 'plate',
        'utensils': 'cutlery',
        'makeup': 'lipstick',
        'skincare': 'facecream',
        'haircare': 'shampoo',
        'fragrance': 'perfume',
        'tools': 'hairdryer',
        'gym': 'dumbbell',
        'running': 'runningshoes',
        'cycling': 'bicycle',
        'swimming': 'goggles',
        'team_sports': 'soccerball',
      };

      // Arabic adjectives
      final arAdjectives = ['برو', 'بلس', 'النسخة الفاخرة', 'الحديث', 'الرياضي', 'الكلاسيكي', 'المريح', 'المقاوم للمياه', 'ذو الجودة العالية'];
      // English adjectives
      final enAdjectives = ['Pro', 'Plus', 'Luxury Edition', 'Modern', 'Sporty', 'Classic', 'Comfortable', 'Waterproof', 'Premium Quality'];

      // Colors & Sizes
      final colorsList = ['#FF0000', '#0000FF', '#000000', '#FFFFFF', '#FFA500', '#800080'];
      final clothingSizes = ['S', 'M', 'L', 'XL'];
      final shoeSizes = ['40', '41', '42', '43', '44'];
      final techSizes = ['128GB', '256GB', '512GB'];

      // Reviews helpers
      final arReviewers = ['أحمد محمد', 'سارة علي', 'خالد عبد الله', 'منى يوسف', 'عمر فاروق'];
      final arComments = [
        'منتج ممتاز جداً ويستحق الشراء ويتميز بجودة عالية.',
        'الخامة رائعة والتوصيل سريع جداً، أنصح به الجميع.',
        'أعجبني المنتج ومطابق للوصف تماماً وسعره مناسب.',
        'جيد جداً ولكن السعر مرتفع قليلاً مقارنة بالسوق.',
        'تجربة ممتازة وسأشتري مرة أخرى من هذا المتجر.'
      ];
      final enReviewers = ['John Doe', 'Jane Smith', 'Michael Brown', 'Emily Davis', 'David Wilson'];
      final enComments = [
        'Excellent product, highly recommended!',
        'Great quality and very fast shipping.',
        'Loved the item, matches the description perfectly.',
        'Very good, but shipping took a bit longer.',
        'Great value for money, will buy again.'
      ];

      int categoryIndex = 0;
      for (final category in appCategories) {
        final String categoryKey = category['name'] as String;
        final subcategories = category['subcategories'] as List?;
        if (subcategories == null || subcategories.isEmpty) continue;

        int subcategoryIndex = 0;
        for (final subcategory in subcategories) {
          final String subcategoryKey = subcategory['name'] as String;
          final String rawSubName = subcategoryKey.split('.').last;
          final String arSubName = subcategoryArabicNames[rawSubName] ?? rawSubName;
          final String enSubName = subcategoryEnglishNames[rawSubName] ?? rawSubName;

          // Generate 2 products for each subcategory
          for (int itemIndex = 0; itemIndex < 2; itemIndex++) {
            final arAdj = arAdjectives[(categoryIndex + subcategoryIndex + itemIndex) % arAdjectives.length];
            final enAdj = enAdjectives[(categoryIndex + subcategoryIndex + itemIndex) % enAdjectives.length];

            final titleAr = '$arSubName $arAdj';
            final titleEn = '$enSubName $enAdj';

            final descriptionAr = 'هذا الـ $arSubName المميز تم إنتاجه باستخدام أرقى المواد ليضمن لك أفضل أداء وجودة عالية للاستخدام اليومي المستدام.';
            final descriptionEn = 'This premium $enSubName is made with top-grade materials to ensure high performance and ultimate durability for daily usage.';

            final double price = 20.0 + ((categoryIndex * 35 + subcategoryIndex * 15 + itemIndex * 12) % 450);
            final double? originalPrice = itemIndex == 0 ? price * 1.25 : null;
            final int? discountPercent = originalPrice != null ? 20 : null;

            final String keyword = subcategoryKeywords[rawSubName] ?? 'product';
            final mainImage = 'https://loremflickr.com/600/600/$keyword?lock=$currentProductId';
            final otherImages = [
              'https://loremflickr.com/600/600/$keyword?lock=${currentProductId + 1000}',
              'https://loremflickr.com/600/600/$keyword?lock=${currentProductId + 2000}'
            ];

            // Colors
            List<String>? colors;
            if (categoryKey.contains('fashion') || rawSubName.contains('shoes') || rawSubName.contains('accessories')) {
              colors = [
                colorsList[(categoryIndex + subcategoryIndex + itemIndex) % colorsList.length],
                colorsList[(categoryIndex + subcategoryIndex + itemIndex + 1) % colorsList.length]
              ];
            }

            // Sizes
            List<String>? sizes;
            if (categoryKey.contains('fashion')) {
              sizes = clothingSizes;
            } else if (rawSubName.contains('shoes')) {
              sizes = shoeSizes;
            } else if (rawSubName.contains('smartphones') || rawSubName.contains('laptops')) {
              sizes = techSizes;
            }

            // Color Stock & Color Images
            Map<String, Map<String, int>>? colorStock;
            Map<String, List<String>>? colorImages;

            if (colors != null && sizes != null) {
              colorStock = {};
              colorImages = {};
              for (final color in colors) {
                final Map<String, int> sizeStock = {};
                for (final size in sizes) {
                  sizeStock[size] = 10 + (itemIndex * 5) % 20;
                }
                colorStock[color] = sizeStock;
                colorImages[color] = [mainImage, ...otherImages];
              }
            }

            // Specs
            Map<String, dynamic> specsAr;
            Map<String, dynamic> specsEn;

            if (rawSubName.contains('smartphones') || rawSubName.contains('laptops')) {
              specsAr = {'الضمان': 'سنتين', 'حالة المنتج': 'جديد 100%'};
              specsEn = {'Warranty': '2 Years', 'Condition': '100% New'};
            } else if (categoryKey.contains('fashion')) {
              specsAr = {'الخامة': 'قطن طبيعي ممتاز', 'بلد الصنع': 'تركيا'};
              specsEn = {'Material': 'Premium Natural Cotton', 'Made in': 'Turkey'};
            } else {
              specsAr = {'الضمان': 'سنة واحدة', 'النوع': 'أصلي'};
              specsEn = {'Warranty': '1 Year', 'Type': 'Genuine'};
            }

            // Reviews
            final List<ReviewModel> reviews = [];
            final int reviewCount = 2 + (categoryIndex + itemIndex) % 3;
            double ratingSum = 0;
            for (int r = 0; r < reviewCount; r++) {
              final double rating = 4.0 + (r % 2 == 0 ? 1.0 : 0.0);
              ratingSum += rating;
              reviews.add(ReviewModel(
                id: 'rev_${currentProductId}_$r',
                userName: itemIndex == 0 ? arReviewers[(r + categoryIndex) % arReviewers.length] : enReviewers[(r + categoryIndex) % enReviewers.length],
                rating: rating,
                comment: itemIndex == 0 ? arComments[(r + categoryIndex) % arComments.length] : enComments[(r + categoryIndex) % enComments.length],
                date: DateTime.now().subtract(Duration(days: r * 2)),
              ));
            }

            final averageRating = ratingSum / reviewCount;

            final product = ProductModel(
              id: currentProductId,
              titleAr: titleAr,
              titleEn: titleEn,
              price: price,
              originalPrice: originalPrice,
              discountPercent: discountPercent,
              descriptionAr: descriptionAr,
              descriptionEn: descriptionEn,
              category: categoryKey,
              subcategory: subcategoryKey,
              image: mainImage,
              images: otherImages,
              rating: RatingModel(rate: averageRating, count: reviewCount),
              colors: colors,
              sizes: sizes,
              reviews: reviews,
              specificationsAr: specsAr,
              specificationsEn: specsEn,
              colorImages: colorImages,
              totalStock: 50,
              colorStock: colorStock,
            );

            generatedProducts.add(product);
            currentProductId++;
          }
          subcategoryIndex++;
        }
        categoryIndex++;
      }

      // 4. Upload in batches of 500
      final productsCollection = _firestore.collection('products');
      WriteBatch uploadBatch = _firestore.batch();
      int operationCount = 0;

      for (final prod in generatedProducts) {
        uploadBatch.set(productsCollection.doc(prod.id.toString()), prod.toJson());
        operationCount++;

        if (operationCount >= 450) {
          final success = await _safeCommit(uploadBatch);
          if (!success) return false;
          uploadBatch = _firestore.batch();
          operationCount = 0;
        }
      }

      if (operationCount > 0) {
        await _safeCommit(uploadBatch);
      }

      debugPrint('? [Firestore] Seeding complete! Generated and uploaded ${generatedProducts.length} bilingual products.');
      return true;
    } catch (e) {
      debugPrint('? [Firestore] forceSeedProducts failed: $e');
      return false;
    }
  }

  Future<void> _clearCollection(String collectionName) async {
    try {
      final collection = _firestore.collection(collectionName);
      final snapshot = await collection.get();
      if (snapshot.docs.isEmpty) return;

      final batch = _firestore.batch();
      for (final doc in snapshot.docs) {
        batch.delete(doc.reference);
      }
      await batch.commit();
      debugPrint('? [Firestore] Collection $collectionName cleared.');
    } on FirebaseException catch (e) {
      debugPrint(
        '? [Firestore] _clearCollection ($collectionName) failed [${e.code}]: ${e.message}',
      );
    } catch (e) {
      debugPrint('? [Firestore] _clearCollection ($collectionName) failed: $e');
    }
  }

  Future<void> seedCategories() async {
    try {
      final collection = _firestore.collection('categories');
      final snapshot = await collection.limit(1).get();

      if (snapshot.docs.isNotEmpty) {
        debugPrint('? [Firestore] Categories already exist.');
        return;
      }

      debugPrint('? [Firestore] Uploading categories from static list…');
      final batch = _firestore.batch();

      for (final category in appCategories) {
        final data = Map<String, dynamic>.from(category)..remove('icon');

        if (data['subcategories'] != null) {
          data['subcategories'] = (data['subcategories'] as List)
              .map(
                (sub) =>
                    Map<String, dynamic>.from(sub as Map<String, dynamic>)
                      ..remove('icon'),
              )
              .toList();
        }

        batch.set(collection.doc(), data);
      }

      await batch.commit();
      debugPrint('? [Firestore] ${appCategories.length} categories uploaded.');
    } on FirebaseException catch (e) {
      debugPrint(
        '? [Firestore] Categories failed – '
        'Firebase error [${e.code}]: ${e.message}',
      );
    } catch (e) {
      debugPrint('? [Firestore] Categories failed – unexpected error: $e');
    }
  }

  Future<void> seedCoupons() async {
    try {
      debugPrint('? [Firestore] Checking coupons collection…');
      final snapshot = await _firestore.collection('coupons').limit(1).get();

      if (snapshot.docs.isEmpty) {
        debugPrint(
          '?? [Firestore] Coupons collection is empty or does not exist. '
          'Please add coupons via the Firebase console.',
        );
        return;
      }

      debugPrint(
        '? [Firestore] Coupons collection exists '
        '(${snapshot.docs.length}+ document(s) found).',
      );
    } on FirebaseException catch (e) {
      debugPrint(
        '? [Firestore] Coupons check failed – '
        'Firebase error [${e.code}]: ${e.message}',
      );
    } catch (e) {
      debugPrint('? [Firestore] Coupons check failed – unexpected error: $e');
    }
  }

  Future<void> seedBanners() async {
    try {
      debugPrint('? [Firestore] Checking banners collection…');
      final snapshot = await _firestore
          .collection('banners')
          .get(); // Get all to be sure

      if (snapshot.docs.isEmpty) {
        debugPrint(
          '? [Firestore] Banners check: Collection "banners" returned 0 documents.',
        );
        return;
      }

      debugPrint(
        '? [Firestore] Banners collection check: Found ${snapshot.docs.length} documents.',
      );
      for (var doc in snapshot.docs) {
        debugPrint('   - Banner ID: ${doc.id}, Data: ${doc.data()}');
      }
    } on FirebaseException catch (e) {
      debugPrint(
        '? [Firestore] Banners check failed – '
        'Firebase error [${e.code}]: ${e.message}',
      );
    } catch (e) {
      debugPrint('? [Firestore] Banners check failed – unexpected error: $e');
    }
  }
}
