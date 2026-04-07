import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_ecommerce_app/core/error/exceptions.dart';
import 'package:flutter_ecommerce_app/core/error/firebase_error_handler.dart';
import 'package:flutter_ecommerce_app/features/address/data/models/address_model.dart';
import 'package:injectable/injectable.dart';
import 'address_remote_data_source.dart';

@LazySingleton(as: AddressRemoteDataSource)
class AddressFirestoreDataSource implements AddressRemoteDataSource {
  final FirebaseFirestore _firestore;
  final FirebaseAuth _auth;

  AddressFirestoreDataSource(this._firestore, this._auth);

  CollectionReference get _addressCollection {
    final user = _auth.currentUser;
    if (user == null) {
      throw AuthException(message: 'errors.auth.unauthenticated');
    }
    return _firestore.collection('users').doc(user.uid).collection('addresses');
  }

  @override
  Future<List<AddressModel>> getAddresses() async {
    try {
      final snapshot = await _addressCollection.get();
      return snapshot.docs.map((doc) {
        final data = doc.data() as Map<String, dynamic>;
        // الحماية: التأكد من دمج معرف المستند في البيانات قبل تحويلها للنموذج
        data['id'] = doc.id;
        return AddressModel.fromJson(data);
      }).toList();
    } catch (e) {
      throw FirebaseErrorHandler.handle(e);
    }
  }

  @override
  Future<void> addAddress(AddressModel address) async {
    try {
      if (address.isDefault) {
        await _clearDefaults();
      }
      await _addressCollection.doc(address.id).set(address.toJson());
    } catch (e) {
      throw FirebaseErrorHandler.handle(e);
    }
  }

  @override
  Future<void> updateAddress(AddressModel address) async {
    try {
      if (address.isDefault) {
        await _clearDefaults();
      }
      await _addressCollection.doc(address.id).update(address.toJson());
    } catch (e) {
      throw FirebaseErrorHandler.handle(e);
    }
  }

  @override
  Future<void> deleteAddress(String id) async {
    try {
      await _addressCollection.doc(id).delete();
    } catch (e) {
      throw FirebaseErrorHandler.handle(e);
    }
  }

  @override
  Future<void> setDefaultAddress(String id) async {
    try {
      await _clearDefaults();
      await _addressCollection.doc(id).update({'isDefault': true});
    } catch (e) {
      throw FirebaseErrorHandler.handle(e);
    }
  }

  Future<void> _clearDefaults() async {
    final snapshot =
        await _addressCollection.where('isDefault', isEqualTo: true).get();

    if (snapshot.docs.isEmpty) return;

    final batch = _firestore.batch();
    for (var doc in snapshot.docs) {
      batch.update(doc.reference, {'isDefault': false});
    }
    await batch.commit();
  }
}
