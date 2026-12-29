import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:task_1/repo/product_repo_imp.dart';
import 'package:task_1/model/product_model.dart';



void main() {
  late FakeFirebaseFirestore fakeFirestore;
  late ProductRepoImpl repo;

  // Runs before EVERY test, so each test starts with a clean, empty database.

  setUp(() {
    fakeFirestore = FakeFirebaseFirestore();
    repo = ProductRepoImpl(db: fakeFirestore);
  });

  test('getAllProduct returns every product', () async {
    await repo.addProduct(ProductModel(name: 'Shoes', price: 50, id: '1', desc: 'happy'));
    await repo.addProduct(ProductModel(name: 'Hat', price: 10, id: '2', desc: 'gaha'));

    final list = await repo.getAllProduct();

    expect(list.length, 2);
    expect(list.map((p) => p.name), containsAll(['Shoes', 'Hat']));
  });

  test('getAllProduct returns an empty list when there is nothing', () async {
    final list = await repo.getAllProduct();
    expect(list, isEmpty);
  });

  test('getProductById returns the matching product', () async {
    final product = ProductModel(name: 'Bag', price: 99, id: '3', desc: 'hyghadg');
    await repo.addProduct(product); // this fills product.id

    final found = await repo.getProductByID(product.id);

    expect(found, isA<ProductModel>());
    expect(found.name, 'Bag');
  });

  test('getProductById throws when the id does not exist', () async {
    // NOTE: this repo THROWS for a missing id (see product_repo_impl.dart).
    expect(
          () => repo.getProductByID('does-not-exist'),
      throwsException,
    );
  });
  test('deleteproduct removes the product', () async {
    final product = ProductModel(name: 'Shoes', price: 50, id: '1', desc: 'haj');
    await repo.addProduct(product);

    await repo.deleteProduct(product.id);

    final list = await repo.getAllProduct();
    expect(list, isEmpty);
  });
  test('getProductByCategory returns products of that category', () async {
    // ProductModel has no categoryId field, so we add docs directly to test it.
    await fakeFirestore.collection('products').add({
      'name': 'Phone',
      'categoryId': 'electronics',
    });
    await fakeFirestore.collection('products').add({
      'name': 'Shirt',
      'categoryId': 'clothes',
    });

    final list = await repo.getProductByCategory('electronics');

    expect(list.length, 1);
  });

}