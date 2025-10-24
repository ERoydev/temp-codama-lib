// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'variantI.dart';

// **************************************************************************
// BorshSerializableGenerator
// **************************************************************************

mixin _$VariantI {
  int get a => throw UnimplementedError();
  BigInt get b => throw UnimplementedError();
  bool get c => throw UnimplementedError();
  String get d => throw UnimplementedError();

  Uint8List toBorsh() {
    final writer = BinaryWriter();

    const BU32().write(writer, a);
    const BI64().write(writer, b);
    const BBool().write(writer, c);
    const BString().write(writer, d);

    return writer.toArray();
  }
}

class _VariantI extends VariantI {
  _VariantI({
    required this.a,
    required this.b,
    required this.c,
    required this.d,
  }) : super._();

  final int a;
  final BigInt b;
  final bool c;
  final String d;
}

class BVariantI implements BType<VariantI> {
  const BVariantI();

  @override
  void write(BinaryWriter writer, VariantI value) {
    writer.writeStruct(value.toBorsh());
  }

  @override
  VariantI read(BinaryReader reader) {
    return VariantI(
      a: const BU32().read(reader),
      b: const BI64().read(reader),
      c: const BBool().read(reader),
      d: const BString().read(reader),
    );
  }
}

VariantI _$VariantIFromBorsh(Uint8List data) {
  final reader = BinaryReader(data.buffer.asByteData());

  return const BVariantI().read(reader);
}
