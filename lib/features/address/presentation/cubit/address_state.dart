part of 'address_cubit.dart';

enum AddressStatus { initial, loading, loaded, error }

class AddressState extends Equatable {
  final AddressStatus status;
  final List<Address> addresses;
  final String? errorMessage;
  final String? selectedAddressId;
  final Address? addressToEdit;

  const AddressState({
    this.status = AddressStatus.initial,
    this.addresses = const [],
    this.errorMessage,
    this.selectedAddressId,
    this.addressToEdit,
  });

  Address? get selectedAddress => selectedAddressId != null
      ? addresses.firstWhere(
          (a) => a.id == selectedAddressId,
          orElse: () => addresses.firstWhere(
            (a) => a.isDefault,
            orElse: () => addresses.first,
          ),
        )
      : (addresses.isNotEmpty
            ? addresses.firstWhere(
                (a) => a.isDefault,
                orElse: () => addresses.first,
              )
            : null);

  AddressState copyWith({
    AddressStatus? status,
    List<Address>? addresses,
    String? errorMessage,
    String? selectedAddressId,
    Address? addressToEdit,
  }) {
    return AddressState(
      status: status ?? this.status,
      addresses: addresses ?? this.addresses,
      errorMessage: errorMessage ?? this.errorMessage,
      selectedAddressId: selectedAddressId ?? this.selectedAddressId,
      addressToEdit: addressToEdit ?? this.addressToEdit,
    );
  }

  @override
  List<Object?> get props => [
    status,
    addresses,
    errorMessage,
    selectedAddressId,
    addressToEdit,
  ];
}
