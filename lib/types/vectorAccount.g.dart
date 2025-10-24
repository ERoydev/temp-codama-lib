// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'vectorAccount.dart';

// **************************************************************************
// BorshSerializableGenerator
// **************************************************************************

mixin _$VectorAccount {
  Uint8List get u8Vec => throw UnimplementedError();
  List<BigInt> get i64Vec => throw UnimplementedError();
  List<String> get stringVec => throw UnimplementedError();
  List<Ed25519HDPublicKey> get pubkeyVec => throw UnimplementedError();

  Uint8List toBorsh() {
    final writer = BinaryWriter();

    const BBytes().write(writer, u8Vec);
    const BArray(BI64()).write(writer, i64Vec);
    const BArray(BString()).write(writer, stringVec);
    const BArray(BPublicKey()).write(writer, pubkeyVec);

    return writer.toArray();
  }
}

class _VectorAccount extends VectorAccount {
  _VectorAccount({
    required this.u8Vec,
    required this.i64Vec,
    required this.stringVec,
    required this.pubkeyVec,
  }) : super._();

  final Uint8List u8Vec;
  final List<BigInt> i64Vec;
  final List<String> stringVec;
  final List<Ed25519HDPublicKey> pubkeyVec;
}

class BVectorAccount implements BType<VectorAccount> {
  const BVectorAccount();

  @override
  void write(BinaryWriter writer, VectorAccount value) {
    writer.writeStruct(value.toBorsh());
  }

  @override
  VectorAccount read(BinaryReader reader) {
    return VectorAccount(
      u8Vec: const BBytes().read(reader),
      i64Vec: const BArray(BI64()).read(reader),
      stringVec: const BArray(BString()).read(reader),
      pubkeyVec: const BArray(BPublicKey()).read(reader),
    );
  }
}

VectorAccount _$VectorAccountFromBorsh(Uint8List data) {
  final reader = BinaryReader(data.buffer.asByteData());

  return const BVectorAccount().read(reader);
}
