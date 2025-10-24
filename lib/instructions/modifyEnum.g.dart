// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'modifyEnum.dart';

// **************************************************************************
// BorshSerializableGenerator
// **************************************************************************

mixin _$ModifyEnumInstructionData {
  Uint8List get discriminator => throw UnimplementedError();
  ExampleEnum get myEnum => throw UnimplementedError();
  ExampleEnum? get optionalEnum => throw UnimplementedError();
  List<ExampleEnum> get enumVec => throw UnimplementedError();
  List<ExampleEnum>? get optionalEnumVec => throw UnimplementedError();
  List<ExampleEnum> get enumArray => throw UnimplementedError();
  StructWithEnum get structWithEnum => throw UnimplementedError();
  StructWithOptionalEnum get structWithOptionalEnum =>
      throw UnimplementedError();

  Uint8List toBorsh() {
    final writer = BinaryWriter();

    const BFixedBytes(8).write(writer, discriminator);
    const BEnum<ExampleEnum>({
      VariantA: BVariantA(),
      VariantB: BVariantB(),
      VariantC: BVariantC(),
      VariantD: BVariantD(),
      VariantE: BVariantE(),
      VariantF: BVariantF(),
      VariantG: BVariantG(),
      VariantH: BVariantH(),
      VariantI: BVariantI(),
      VariantJ: BVariantJ(),
      VariantK: BVariantK(),
      VariantM: BVariantM(),
      VariantN: BVariantN(),
      VariantO: BVariantO(),
      VariantP: BVariantP(),
      VariantQ: BVariantQ(),
      VariantR: BVariantR(),
      VariantS: BVariantS(),
      VariantT: BVariantT(),
      VariantU: BVariantU(),
      VariantW: BVariantW(),
      VariantX: BVariantX(),
      VariantY: BVariantY(),
      VariantZ: BVariantZ()
    }).write(writer, myEnum);
    const BOption(BEnum<ExampleEnum>({
      VariantA: BVariantA(),
      VariantB: BVariantB(),
      VariantC: BVariantC(),
      VariantD: BVariantD(),
      VariantE: BVariantE(),
      VariantF: BVariantF(),
      VariantG: BVariantG(),
      VariantH: BVariantH(),
      VariantI: BVariantI(),
      VariantJ: BVariantJ(),
      VariantK: BVariantK(),
      VariantM: BVariantM(),
      VariantN: BVariantN(),
      VariantO: BVariantO(),
      VariantP: BVariantP(),
      VariantQ: BVariantQ(),
      VariantR: BVariantR(),
      VariantS: BVariantS(),
      VariantT: BVariantT(),
      VariantU: BVariantU(),
      VariantW: BVariantW(),
      VariantX: BVariantX(),
      VariantY: BVariantY(),
      VariantZ: BVariantZ()
    })).write(writer, optionalEnum);
    const BArray(BEnum<ExampleEnum>({
      VariantA: BVariantA(),
      VariantB: BVariantB(),
      VariantC: BVariantC(),
      VariantD: BVariantD(),
      VariantE: BVariantE(),
      VariantF: BVariantF(),
      VariantG: BVariantG(),
      VariantH: BVariantH(),
      VariantI: BVariantI(),
      VariantJ: BVariantJ(),
      VariantK: BVariantK(),
      VariantM: BVariantM(),
      VariantN: BVariantN(),
      VariantO: BVariantO(),
      VariantP: BVariantP(),
      VariantQ: BVariantQ(),
      VariantR: BVariantR(),
      VariantS: BVariantS(),
      VariantT: BVariantT(),
      VariantU: BVariantU(),
      VariantW: BVariantW(),
      VariantX: BVariantX(),
      VariantY: BVariantY(),
      VariantZ: BVariantZ()
    })).write(writer, enumVec);
    const BOption(BArray(BEnum<ExampleEnum>({
      VariantA: BVariantA(),
      VariantB: BVariantB(),
      VariantC: BVariantC(),
      VariantD: BVariantD(),
      VariantE: BVariantE(),
      VariantF: BVariantF(),
      VariantG: BVariantG(),
      VariantH: BVariantH(),
      VariantI: BVariantI(),
      VariantJ: BVariantJ(),
      VariantK: BVariantK(),
      VariantM: BVariantM(),
      VariantN: BVariantN(),
      VariantO: BVariantO(),
      VariantP: BVariantP(),
      VariantQ: BVariantQ(),
      VariantR: BVariantR(),
      VariantS: BVariantS(),
      VariantT: BVariantT(),
      VariantU: BVariantU(),
      VariantW: BVariantW(),
      VariantX: BVariantX(),
      VariantY: BVariantY(),
      VariantZ: BVariantZ()
    }))).write(writer, optionalEnumVec);
    const BFixedArray(
        2,
        BEnum<ExampleEnum>({
          VariantA: BVariantA(),
          VariantB: BVariantB(),
          VariantC: BVariantC(),
          VariantD: BVariantD(),
          VariantE: BVariantE(),
          VariantF: BVariantF(),
          VariantG: BVariantG(),
          VariantH: BVariantH(),
          VariantI: BVariantI(),
          VariantJ: BVariantJ(),
          VariantK: BVariantK(),
          VariantM: BVariantM(),
          VariantN: BVariantN(),
          VariantO: BVariantO(),
          VariantP: BVariantP(),
          VariantQ: BVariantQ(),
          VariantR: BVariantR(),
          VariantS: BVariantS(),
          VariantT: BVariantT(),
          VariantU: BVariantU(),
          VariantW: BVariantW(),
          VariantX: BVariantX(),
          VariantY: BVariantY(),
          VariantZ: BVariantZ()
        })).write(writer, enumArray);
    const BStructWithEnum().write(writer, structWithEnum);
    const BStructWithOptionalEnum().write(writer, structWithOptionalEnum);

    return writer.toArray();
  }
}

class _ModifyEnumInstructionData extends ModifyEnumInstructionData {
  _ModifyEnumInstructionData({
    required this.discriminator,
    required this.myEnum,
    required this.optionalEnum,
    required this.enumVec,
    required this.optionalEnumVec,
    required this.enumArray,
    required this.structWithEnum,
    required this.structWithOptionalEnum,
  }) : super._();

  final Uint8List discriminator;
  final ExampleEnum myEnum;
  final ExampleEnum? optionalEnum;
  final List<ExampleEnum> enumVec;
  final List<ExampleEnum>? optionalEnumVec;
  final List<ExampleEnum> enumArray;
  final StructWithEnum structWithEnum;
  final StructWithOptionalEnum structWithOptionalEnum;
}

class BModifyEnumInstructionData implements BType<ModifyEnumInstructionData> {
  const BModifyEnumInstructionData();

  @override
  void write(BinaryWriter writer, ModifyEnumInstructionData value) {
    writer.writeStruct(value.toBorsh());
  }

  @override
  ModifyEnumInstructionData read(BinaryReader reader) {
    return ModifyEnumInstructionData(
      discriminator: const BFixedBytes(8).read(reader),
      myEnum: const BEnum<ExampleEnum>({
        VariantA: BVariantA(),
        VariantB: BVariantB(),
        VariantC: BVariantC(),
        VariantD: BVariantD(),
        VariantE: BVariantE(),
        VariantF: BVariantF(),
        VariantG: BVariantG(),
        VariantH: BVariantH(),
        VariantI: BVariantI(),
        VariantJ: BVariantJ(),
        VariantK: BVariantK(),
        VariantM: BVariantM(),
        VariantN: BVariantN(),
        VariantO: BVariantO(),
        VariantP: BVariantP(),
        VariantQ: BVariantQ(),
        VariantR: BVariantR(),
        VariantS: BVariantS(),
        VariantT: BVariantT(),
        VariantU: BVariantU(),
        VariantW: BVariantW(),
        VariantX: BVariantX(),
        VariantY: BVariantY(),
        VariantZ: BVariantZ()
      }).read(reader),
      optionalEnum: const BOption(BEnum<ExampleEnum>({
        VariantA: BVariantA(),
        VariantB: BVariantB(),
        VariantC: BVariantC(),
        VariantD: BVariantD(),
        VariantE: BVariantE(),
        VariantF: BVariantF(),
        VariantG: BVariantG(),
        VariantH: BVariantH(),
        VariantI: BVariantI(),
        VariantJ: BVariantJ(),
        VariantK: BVariantK(),
        VariantM: BVariantM(),
        VariantN: BVariantN(),
        VariantO: BVariantO(),
        VariantP: BVariantP(),
        VariantQ: BVariantQ(),
        VariantR: BVariantR(),
        VariantS: BVariantS(),
        VariantT: BVariantT(),
        VariantU: BVariantU(),
        VariantW: BVariantW(),
        VariantX: BVariantX(),
        VariantY: BVariantY(),
        VariantZ: BVariantZ()
      })).read(reader),
      enumVec: const BArray(BEnum<ExampleEnum>({
        VariantA: BVariantA(),
        VariantB: BVariantB(),
        VariantC: BVariantC(),
        VariantD: BVariantD(),
        VariantE: BVariantE(),
        VariantF: BVariantF(),
        VariantG: BVariantG(),
        VariantH: BVariantH(),
        VariantI: BVariantI(),
        VariantJ: BVariantJ(),
        VariantK: BVariantK(),
        VariantM: BVariantM(),
        VariantN: BVariantN(),
        VariantO: BVariantO(),
        VariantP: BVariantP(),
        VariantQ: BVariantQ(),
        VariantR: BVariantR(),
        VariantS: BVariantS(),
        VariantT: BVariantT(),
        VariantU: BVariantU(),
        VariantW: BVariantW(),
        VariantX: BVariantX(),
        VariantY: BVariantY(),
        VariantZ: BVariantZ()
      })).read(reader),
      optionalEnumVec: const BOption(BArray(BEnum<ExampleEnum>({
        VariantA: BVariantA(),
        VariantB: BVariantB(),
        VariantC: BVariantC(),
        VariantD: BVariantD(),
        VariantE: BVariantE(),
        VariantF: BVariantF(),
        VariantG: BVariantG(),
        VariantH: BVariantH(),
        VariantI: BVariantI(),
        VariantJ: BVariantJ(),
        VariantK: BVariantK(),
        VariantM: BVariantM(),
        VariantN: BVariantN(),
        VariantO: BVariantO(),
        VariantP: BVariantP(),
        VariantQ: BVariantQ(),
        VariantR: BVariantR(),
        VariantS: BVariantS(),
        VariantT: BVariantT(),
        VariantU: BVariantU(),
        VariantW: BVariantW(),
        VariantX: BVariantX(),
        VariantY: BVariantY(),
        VariantZ: BVariantZ()
      }))).read(reader),
      enumArray: const BFixedArray(
          2,
          BEnum<ExampleEnum>({
            VariantA: BVariantA(),
            VariantB: BVariantB(),
            VariantC: BVariantC(),
            VariantD: BVariantD(),
            VariantE: BVariantE(),
            VariantF: BVariantF(),
            VariantG: BVariantG(),
            VariantH: BVariantH(),
            VariantI: BVariantI(),
            VariantJ: BVariantJ(),
            VariantK: BVariantK(),
            VariantM: BVariantM(),
            VariantN: BVariantN(),
            VariantO: BVariantO(),
            VariantP: BVariantP(),
            VariantQ: BVariantQ(),
            VariantR: BVariantR(),
            VariantS: BVariantS(),
            VariantT: BVariantT(),
            VariantU: BVariantU(),
            VariantW: BVariantW(),
            VariantX: BVariantX(),
            VariantY: BVariantY(),
            VariantZ: BVariantZ()
          })).read(reader),
      structWithEnum: const BStructWithEnum().read(reader),
      structWithOptionalEnum: const BStructWithOptionalEnum().read(reader),
    );
  }
}

ModifyEnumInstructionData _$ModifyEnumInstructionDataFromBorsh(Uint8List data) {
  final reader = BinaryReader(data.buffer.asByteData());

  return const BModifyEnumInstructionData().read(reader);
}
