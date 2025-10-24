// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'fixedArrayAccount.dart';

// **************************************************************************
// BorshSerializableGenerator
// **************************************************************************

mixin _$FixedArrayAccount {
  Uint8List get u8Array => throw UnimplementedError();
  List<int> get i32Array => throw UnimplementedError();
  List<Ed25519HDPublicKey> get pubkeyArray => throw UnimplementedError();

  Uint8List toBorsh() {
    final writer = BinaryWriter();

    const BBytes().write(writer, u8Array);
    const BFixedArray(3, BI32()).write(writer, i32Array);
    const BFixedArray(2, BPublicKey()).write(writer, pubkeyArray);

    return writer.toArray();
  }
}

class _FixedArrayAccount extends FixedArrayAccount {
  _FixedArrayAccount({
    required this.u8Array,
    required this.i32Array,
    required this.pubkeyArray,
  }) : super._();

  final Uint8List u8Array;
  final List<int> i32Array;
  final List<Ed25519HDPublicKey> pubkeyArray;
}

class BFixedArrayAccount implements BType<FixedArrayAccount> {
  const BFixedArrayAccount();

  @override
  void write(BinaryWriter writer, FixedArrayAccount value) {
    writer.writeStruct(value.toBorsh());
  }

  @override
  FixedArrayAccount read(BinaryReader reader) {
    return FixedArrayAccount(
      u8Array: const BBytes().read(reader),
      i32Array: const BFixedArray(3, BI32()).read(reader),
      pubkeyArray: const BFixedArray(2, BPublicKey()).read(reader),
    );
  }
}

FixedArrayAccount _$FixedArrayAccountFromBorsh(Uint8List data) {
  final reader = BinaryReader(data.buffer.asByteData());

  return const BFixedArrayAccount().read(reader);
}
