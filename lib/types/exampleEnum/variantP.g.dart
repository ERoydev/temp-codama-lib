// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'variantP.dart';

// **************************************************************************
// BorshSerializableGenerator
// **************************************************************************

mixin _$VariantP {
  List<String> get names => throw UnimplementedError();

  Uint8List toBorsh() {
    final writer = BinaryWriter();

    const BArray(BString()).write(writer, names);

    return writer.toArray();
  }
}

class _VariantP extends VariantP {
  _VariantP({
    required this.names,
  }) : super._();

  final List<String> names;
}

class BVariantP implements BType<VariantP> {
  const BVariantP();

  @override
  void write(BinaryWriter writer, VariantP value) {
    writer.writeStruct(value.toBorsh());
  }

  @override
  VariantP read(BinaryReader reader) {
    return VariantP(
      names: const BArray(BString()).read(reader),
    );
  }
}

VariantP _$VariantPFromBorsh(Uint8List data) {
  final reader = BinaryReader(data.buffer.asByteData());

  return const BVariantP().read(reader);
}
