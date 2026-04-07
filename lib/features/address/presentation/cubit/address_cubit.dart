import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_ecommerce_app/core/usecase/usecase.dart';
import 'package:flutter_ecommerce_app/features/address/domain/entities/address.dart';
import 'package:flutter_ecommerce_app/features/address/domain/usecases/add_address_usecase.dart';
import 'package:flutter_ecommerce_app/features/address/domain/usecases/delete_address_usecase.dart';
import 'package:flutter_ecommerce_app/features/address/domain/usecases/get_addresses_usecase.dart';
import 'package:flutter_ecommerce_app/features/address/domain/usecases/update_address_usecase.dart';
import 'package:injectable/injectable.dart';

import 'package:uuid/uuid.dart';
import 'package:flutter_ecommerce_app/features/address/presentation/models/address_form_data.dart';

part 'address_state.dart';

@injectable
class AddressCubit extends Cubit<AddressState> {
  final GetAddressesUseCase getAddressesUseCase;
  final AddAddressUseCase addAddressUseCase;
  final UpdateAddressUseCase updateAddressUseCase;
  final DeleteAddressUseCase deleteAddressUseCase;

  AddressCubit({
    required this.getAddressesUseCase,
    required this.addAddressUseCase,
    required this.deleteAddressUseCase,
    required this.updateAddressUseCase,
  }) : super(const AddressState());

  Future<void> submitAddressForm(AddressFormData formData) async {
    final address = Address(
      id: state.addressToEdit?.id ?? const Uuid().v4(),
      name: formData.name,
      fullName: formData.fullName,
      phone: formData.phone,
      city: formData.city,
      district: formData.district,
      street: formData.street,
      houseNumber: formData.houseNumber,
      buildingNumber: formData.buildingNumber,
      landmark: formData.landmark,
      unitType: formData.unitType,
      detail: null,
      isDefault: formData.isDefault,
    );

    if (state.addressToEdit != null) {
      await updateAddress(address);
    } else {
      await addAddress(address);
    }
  }

  Future<void> loadAddresses() async {
    emit(state.copyWith(status: AddressStatus.loading));
    final result = await getAddressesUseCase(const NoParams());
    result.fold(
      (failure) => emit(
        state.copyWith(
          status: AddressStatus.error,
          errorMessage: 'address.load_error',
        ),
      ),
      (addresses) => emit(
        state.copyWith(status: AddressStatus.loaded, addresses: addresses),
      ),
    );
  }

  Future<void> addAddress(Address address) async {
    emit(state.copyWith(status: AddressStatus.loading));
    final result = await addAddressUseCase(address);
    result.fold(
      (failure) => emit(
        state.copyWith(
          status: AddressStatus.error,
          errorMessage: 'address.add_error',
        ),
      ),
      (success) {
        loadAddresses();
      },
    );
  }

  Future<void> updateAddress(Address address) async {
    emit(state.copyWith(status: AddressStatus.loading));
    final result = await updateAddressUseCase(address);
    result.fold(
      (failure) => emit(
        state.copyWith(
          status: AddressStatus.error,
          errorMessage: 'address.update_error',
        ),
      ),
      (_) => loadAddresses(),
    );
  }

  Future<void> deleteAddress(String id) async {
    emit(state.copyWith(status: AddressStatus.loading));
    final result = await deleteAddressUseCase(id);
    result.fold(
      (failure) => emit(
        state.copyWith(
          status: AddressStatus.error,
          errorMessage: 'address.delete_error',
        ),
      ),
      (_) => loadAddresses(),
    );
  }

  void selectAddress(String id) {
    emit(state.copyWith(selectedAddressId: id));
  }

  void setAddressToEdit(Address? address) {
    emit(state.copyWith(addressToEdit: address));
  }
}
