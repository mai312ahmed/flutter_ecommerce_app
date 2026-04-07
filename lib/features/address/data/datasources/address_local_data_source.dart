import 'package:flutter_ecommerce_app/core/error/exceptions.dart';
import 'package:flutter_ecommerce_app/features/address/data/models/address_model.dart';
import 'package:hive/hive.dart';
import 'package:injectable/injectable.dart';

abstract class AddressLocalDataSource {
  Future<List<AddressModel>> getAddresses();
  Future<void> addAddress(AddressModel address);
  Future<void> updateAddress(AddressModel address);
  Future<void> deleteAddress(String id);
  Future<void> setDefaultAddress(String id);
  Future<void> saveAllAddresses(List<AddressModel> addresses);
}

@LazySingleton(as: AddressLocalDataSource)
class AddressLocalDataSourceImpl implements AddressLocalDataSource {
  final Box<AddressModel> addressBox;

  AddressLocalDataSourceImpl(@Named('address_box') this.addressBox);

  @override
  Future<List<AddressModel>> getAddresses() async {
    try {
      return addressBox.values.toList().reversed.toList();
    } catch (e) {
      throw CacheException();
    }
  }

  @override
  Future<void> saveAllAddresses(List<AddressModel> addresses) async {
    try {
      await addressBox.clear();
      final map = {for (var a in addresses) a.id: a};
      await addressBox.putAll(map);
    } catch (e) {
      throw CacheException();
    }
  }

  @override
  Future<void> addAddress(AddressModel address) async {
    try {
      if (address.isDefault) {
        await _clearOtherDefaults(address.id);
      }
      await addressBox.put(address.id, address);
    } catch (e) {
      throw CacheException();
    }
  }

  @override
  Future<void> updateAddress(AddressModel address) async {
    try {
      if (address.isDefault) {
        await _clearOtherDefaults(address.id);
      }
      await addressBox.put(address.id, address);
    } catch (e) {
      throw CacheException();
    }
  }

  @override
  Future<void> deleteAddress(String id) async {
    try {
      await addressBox.delete(id);
    } catch (e) {
      throw CacheException();
    }
  }

  @override
  Future<void> setDefaultAddress(String id) async {
    try {
      final target = addressBox.get(id);
      if (target != null) {
        await _clearOtherDefaults(id);
        final updated = target.copyWith(isDefault: true);
        await addressBox.put(id, updated);
      }
    } catch (e) {
      throw CacheException();
    }
  }

  Future<void> _clearOtherDefaults(String excludeId) async {
    final updates = <String, AddressModel>{};
    for (var a in addressBox.values) {
      if (a.isDefault && a.id != excludeId) {
        updates[a.id] = a.copyWith(isDefault: false);
      }
    }

    if (updates.isNotEmpty) {
      await addressBox.putAll(updates);
    }
  }
}
