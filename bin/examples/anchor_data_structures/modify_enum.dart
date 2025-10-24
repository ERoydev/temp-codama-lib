

import 'dart:typed_data';

import 'package:solana/solana.dart';
import './constants.dart';
import 'package:lib/lib.dart';


void modifyEnum(RpcClient client, Ed25519HDKeyPair payer) async {

  final Ed25519HDKeyPair enumAcc = await Ed25519HDKeyPair.fromMnemonic(
    enumMnemonic,
  );
  
  final data = ModifyEnumInstructionData(
    discriminator: ModifyEnumInstructionData.DISCRIMINATOR,
    // myEnum: ExampleEnum.variantA(300, true),
    // TEST ALL VARIANTS
    // myEnum: ExampleEnum.variantJ([
    //   SimpleStruct(name: "Test1", age: 25, location: "Sofia"),
    //   SimpleStruct(name: "Test2", age: 30, location: "Plovdiv"),
    // ]),

    // VariantJ with null (Option is None)
    // myEnum: ExampleEnum.variantJ(null), -> Problem

    // // VariantK: [SimpleStruct; 2] - Fixed array of 2 SimpleStruct
    // myEnum: ExampleEnum.variantK([
    //   SimpleStruct(name: "Fixed1", age: 20, location: "Varna"),
    //   SimpleStruct(name: "Fixed2", age: 25, location: "Burgas"),
    // ]),

    // // VariantM: Vec<Vec<u64>>
    // myEnum: ExampleEnum.variantM([
    //   [BigInt.from(100), BigInt.from(200)],
    //   [BigInt.from(300), BigInt.from(400)],
    // ]),

    // VariantN: Option<[u32; 3]>
    // myEnum: ExampleEnum.variantN([1, 2, 3]),
    // myEnum: ExampleEnum.variantN([]),
    myEnum: ExampleEnum.variantG(null),

    // // VariantN with null (Option is None)
    // myEnum: ExampleEnum.variantN(null), -> Problem potential

    // // VariantO: Struct with Vec<NestedStruct> and Option<bool>
    // myEnum: ExampleEnum.variantO(
    //   items: [
    //     NestedStruct(a: 10, b: true),
    //     NestedStruct(a: 20, b: false),
    //   ],
    //   flag: true,
    // ),

    // // VariantO with null flag
    // myEnum: ExampleEnum.variantO(
    //   items: [NestedStruct(a: 5, b: true)],
    //   flag: null,
    // ),

    // // VariantP: Struct with Vec<String>
    // myEnum: ExampleEnum.variantP(
    //   names: ["Alice", "Bob"],
    // ),

    // // VariantQ: Option<Vec<Option<SimpleStruct>>>
    // myEnum: ExampleEnum.variantQ([
    //   SimpleStruct(name: "Optional1", age: 35, location: "Ruse"),
    //   null,
    // ]),

    // // VariantQ with null (Option is None)
    // myEnum: ExampleEnum.variantQ(null),

    // // VariantR: (u8, Option<NestedStruct>, [u64; 2], bool)
    // myEnum: ExampleEnum.variantR(
    //   42,
    //   NestedStruct(a: 15, b: true),
    //   [BigInt.from(1000), BigInt.from(2000)],
    //   false,
    // ),

    // // VariantR with null NestedStruct
    // myEnum: ExampleEnum.variantR(
    //   42,
    //   null,
    //   [BigInt.from(1000), BigInt.from(2000)],
    //   false,
    // ),

    // // VariantS: Option<Vec<u64>>
    // myEnum: ExampleEnum.variantS([
    //   BigInt.from(100),
    //   BigInt.from(200),
    //   BigInt.from(300),
    // ]),

    // // VariantS with null (Option is None)
    // myEnum: ExampleEnum.variantS(null),

    // // VariantT: [u8; 4] - Fixed array of 4 u8
    // myEnum: ExampleEnum.variantT([1, 2, 3, 4]),

    // // VariantU: Struct with Vec<NestedStruct> and Option<bool>
    // myEnum: ExampleEnum.variantU(
    //   nestedStructs: [
    //     NestedStruct(a: 5, b: false),
    //     NestedStruct(a: 10, b: true),
    //   ],
    //   flag: true,
    // ),

    // // VariantU with null flag
    // myEnum: ExampleEnum.variantU(
    //   nestedStructs: [NestedStruct(a: 7, b: true)],
    //   flag: null,
    // ),

    // // VariantW: Option<Vec<Option<u64>>>
    // myEnum: ExampleEnum.variantW([
    //   BigInt.from(500),
    //   null,
    // ]),

    // // VariantW with null (Option is None)
    // myEnum: ExampleEnum.variantW(null),

    // // VariantX: Struct with NestedStruct and Vec<NestedStruct>
    // myEnum: ExampleEnum.variantX(
    //   nestedStruct: NestedStruct(a: 99, b: false),
    //   nestedVec: [
    //     NestedStruct(a: 1, b: true),
    //     NestedStruct(a: 2, b: false),
    //   ],
    // ),

    // // VariantY: Option<[SimpleStruct; 2]>
    // myEnum: ExampleEnum.variantY([
    //   SimpleStruct(name: "Array1", age: 40, location: "Stara Zagora"),
    //   SimpleStruct(name: "Array2", age: 45, location: "Pleven"),
    // ]),

    // // VariantY with null (Option is None)
    // myEnum: ExampleEnum.variantY(null),

    // // VariantZ: Option<Vec<[u8; 2]>>
    // myEnum: ExampleEnum.variantZ([
    //   [1, 2],
    //   [3, 4],
    // ]),

    // // VariantZ with null (Option is None)
    // myEnum: ExampleEnum.variantZ(null),
    optionalEnum: ExampleEnum.variantD(15, 250, "Optional VariantD"),
    enumVec: [
      ExampleEnum.variantA(10, false),
      ExampleEnum.variantB(x: BigInt.from(20), y: "VariantB in vec"),
      ExampleEnum.variantC(),
      ExampleEnum.variantE(
        nested: SimpleStruct(name: "nested in vec", age: 30, location: "Sofia"),
        flag: false,
      ),
    ],
    optionalEnumVec: [
      ExampleEnum.variantF(Uint32List.fromList([1, 2, 3])),
      ExampleEnum.variantG("VariantG in optional vec"),
    ],
    enumArray: [
      ExampleEnum.variantH(Uint8List.fromList([1, 1, 1, 1])),
      ExampleEnum.variantC()
    ],
    structWithEnum: StructWithEnum(
      fieldEnum: ExampleEnum.variantA(123, false),
      fieldEnumVec: [
        ExampleEnum.variantB(x: BigInt.from(321), y: "In struct vec"),
        ExampleEnum.variantC(),
      ],
    ),
    structWithOptionalEnum: StructWithOptionalEnum(
      fieldOptionalEnum: ExampleEnum.variantD(31, 555, "Optional in struct")
    ),
    // Option<[ExampleEnum; 2]>
    // optionalEnumArray: [
    //   ExampleEnum.variantA(50, true),
    //   ExampleEnum.variantB(x: BigInt.from(60), y: "In optional array"),
    // ],
    // Option<Vec<[ExampleEnum; 2]>>
    // optionalEnumVecArray: [
    //   [
    //     ExampleEnum.variantA(1, false),
    //     ExampleEnum.variantC(),
    //   ],
    //   [
    //     ExampleEnum.variantB(x: BigInt.from(2), y: "Second array"),
    //     ExampleEnum.variantA(3, true),
    //   ],
    // ],
    // Vec<Option<ExampleEnum>>
    // vecOfOptionalEnum: [
    //   ExampleEnum.variantA(70, false),
    //   null,
    // ],
    // // Option<Vec<Option<ExampleEnum>>>
    // optionalVecOfOptionalEnum: [
    //   ExampleEnum.variantB(x: BigInt.from(80), y: "Optional vec item"),
    //   null,
    // ],
    // // Nested struct
    // nestedStruct: NestedStruct(a: 100, b: true),
    // // Vec<Vec<Vec<ExampleEnum>>>
    // superNested: [
    //   [
    //     [
    //       ExampleEnum.variantA(1, true),
    //       ExampleEnum.variantC(),
    //     ],
    //     [
    //       ExampleEnum.variantB(x: BigInt.from(2), y: "3D nested"),
    //     ],
    //   ],
    //   [
    //     [
    //       ExampleEnum.variantA(3, false),
    //     ],
    //   ],
    // ],
  );

  try {
    final modifyEnumIx = modifyEnumInstruction(
      enumsAcc: enumAcc.publicKey,
      data: data,
    );

    final message = Message(instructions: [modifyEnumIx]);
    final signature = await client.signAndSendTransaction(message, [payer]);
    print('Modify Enum Txn Signature: $signature');
              
  } catch (e) {
    print('Error in write Enum: $e');
  }
}
