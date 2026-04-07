import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_ecommerce_app/core/error/failures.dart';
import 'package:flutter_ecommerce_app/core/usecase/usecase.dart';
import 'package:flutter_ecommerce_app/features/address/domain/entities/address.dart';
import 'package:flutter_ecommerce_app/features/address/domain/usecases/add_address_usecase.dart';
import 'package:flutter_ecommerce_app/features/address/domain/usecases/delete_address_usecase.dart';
import 'package:flutter_ecommerce_app/features/address/domain/usecases/get_addresses_usecase.dart';
import 'package:flutter_ecommerce_app/features/address/domain/usecases/update_address_usecase.dart';
import 'package:flutter_ecommerce_app/features/address/presentation/cubit/address_cubit.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockGetAddressesUseCase extends Mock implements GetAddressesUseCase {}

class MockAddAddressUseCase extends Mock implements AddAddressUseCase {}

class MockUpdateAddressUseCase extends Mock implements UpdateAddressUseCase {}

class MockDeleteAddressUseCase extends Mock implements DeleteAddressUseCase {}

void main() {
  late AddressCubit cubit;
  late MockGetAddressesUseCase mockGetAddressesUseCase;
  late MockAddAddressUseCase mockAddAddressUseCase;
  late MockUpdateAddressUseCase mockUpdateAddressUseCase;
  late MockDeleteAddressUseCase mockDeleteAddressUseCase;

  const tAddress = Address(
    id: '1',
    name: 'Home',
    fullName: 'Test User',
    phone: '12345678',
    city: 'Dubai',
    street: 'Main St',
    isDefault: true,
  );

  setUp(() {
    mockGetAddressesUseCase = MockGetAddressesUseCase();
    mockAddAddressUseCase = MockAddAddressUseCase();
    mockUpdateAddressUseCase = MockUpdateAddressUseCase();
    mockDeleteAddressUseCase = MockDeleteAddressUseCase();

    cubit = AddressCubit(
      getAddressesUseCase: mockGetAddressesUseCase,
      addAddressUseCase: mockAddAddressUseCase,
      updateAddressUseCase: mockUpdateAddressUseCase,
      deleteAddressUseCase: mockDeleteAddressUseCase,
    );

    registerFallbackValue(tAddress);
    registerFallbackValue(const NoParams());
  });

  tearDown(() {
    cubit.close();
  });

  group('AddressCubit', () {
    test('initial state should be AddressState()', () {
      expect(cubit.state, const AddressState());
    });

    blocTest<AddressCubit, AddressState>(
      'loadAddresses emits [loading, loaded] on success',
      build: () {
        when(
          () => mockGetAddressesUseCase(any()),
        ).thenAnswer((_) async => const Right([tAddress]));
        return cubit;
      },
      act: (cubit) => cubit.loadAddresses(),
      expect: () => [
        const AddressState(status: AddressStatus.loading),
        const AddressState(status: AddressStatus.loaded, addresses: [tAddress]),
      ],
    );

    blocTest<AddressCubit, AddressState>(
      'loadAddresses emits [loading, error] on failure',
      build: () {
        when(
          () => mockGetAddressesUseCase(any()),
        ).thenAnswer((_) async => const Left(ServerFailure('Error')));
        return cubit;
      },
      act: (cubit) => cubit.loadAddresses(),
      expect: () => [
        const AddressState(status: AddressStatus.loading),
        const AddressState(
          status: AddressStatus.error,
          errorMessage: 'address.load_error',
        ),
      ],
    );

    blocTest<AddressCubit, AddressState>(
      'addAddress calls loadAddresses on success',
      build: () {
        when(
          () => mockAddAddressUseCase(any()),
        ).thenAnswer((_) async => const Right(unit));
        when(
          () => mockGetAddressesUseCase(any()),
        ).thenAnswer((_) async => const Right([tAddress]));
        return cubit;
      },
      act: (cubit) => cubit.addAddress(tAddress),
      expect: () => [
        const AddressState(status: AddressStatus.loading),
        const AddressState(status: AddressStatus.loaded, addresses: [tAddress]),
      ],
    );

    blocTest<AddressCubit, AddressState>(
      'deleteAddress calls loadAddresses on success',
      build: () {
        when(
          () => mockDeleteAddressUseCase(any()),
        ).thenAnswer((_) async => const Right(unit));
        when(
          () => mockGetAddressesUseCase(any()),
        ).thenAnswer((_) async => const Right([]));
        return cubit;
      },
      act: (cubit) => cubit.deleteAddress('1'),
      expect: () => [
        const AddressState(status: AddressStatus.loading),
        const AddressState(status: AddressStatus.loaded, addresses: []),
      ],
    );
  });
}
