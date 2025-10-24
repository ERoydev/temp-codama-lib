

import 'dart:typed_data';

import 'package:solana/solana.dart';
import './constants.dart';
import 'package:lib/lib.dart';


void modifyStruct(RpcClient client, Ed25519HDKeyPair payer) async {
  final systemProgram = Ed25519HDPublicKey.fromBase58(SystemProgram.programId);

  final Ed25519HDKeyPair structAccKeypair = await Ed25519HDKeyPair.fromMnemonic(
    structMnemonic,
  );

  try {
    final data = ModifyStructInstructionData(
      discriminator: ModifyStructInstructionData.DISCRIMINATOR,
      simpleStruct: SimpleStruct(
        name: "Yordan",
        age: 21,
        location: "Sofia",
      ),     

      primitiveAccount: PrimitiveAccount(
        u8Field: 1,
        i8Field: -1,
        u16Field: 100,
        i16Field: -100,
        u32Field: 1000,
        i32Field: -1000,
        u64Field: BigInt.from(10000),
        i64Field: BigInt.from(-10000),
        boolField: true,
        pubkeyField: (await Ed25519HDKeyPair.random()).publicKey,
        stringField: "abc",
      ),

      stringAccount: StringAccount(
        simpleString: "hello",
        optionalString: "random",
      ),

      vectorAccount: VectorAccount(
        u8Vec: Uint8List.fromList([1, 2]),
        i64Vec: [BigInt.from(-12349), BigInt.from(9871)],
        stringVec: ["hey"],
        pubkeyVec: [Ed25519HDPublicKey(Uint8List.fromList(List.filled(32, 1)))],
      ),

      optionalAccount: OptionalAccount(
        optionalU32: 12,
        optionalVec: [BigInt.from(2), BigInt.from(1)],
        optionalStruct: SimpleStruct(
          name: "hey",
          age: 23,
          location: "Ruse",
        ),
      ),

      nestedStructs: StructAcc(
        simpleStruct: NestedStruct(a: 25, b: false),
        nestedVecStruct: [
          NestedStruct(a: 30, b: false),
          NestedStruct(a: 20, b: true),
        ],
        optionalNested: NestedStruct(a: 25, b: true), // If optional, use null if absent
      ),

      fixedArrayAccount: FixedArrayAccount(
        u8Array: Uint8List.fromList([54, 120, 200, 45]),
        i32Array: Int32List.fromList([-100, -50, 12]),
        pubkeyArray: [
          Ed25519HDPublicKey.fromBase58("4vJ9JU1bJJE96FWSJKvHsmmFADCg4gpZQff4P3bkLKi"),
          Ed25519HDPublicKey.fromBase58("4vJ9JU1bJJE96FWSJKvHsmmFADCg4gpZQff4P3bkLKi"),
        ],
      ),

      // simple_enum: VariantI(a: 32, b: BigInt.from(64), c: true, d: 'helloworld')

    );

    final modifyStructIx = modifyStructInstruction(
      structAcc: structAccKeypair.publicKey,
      data: data
    );

    final message = Message(instructions: [modifyStructIx]);
    final signature = await client.signAndSendTransaction(message, [payer]);
    print('Modify Struct Txn Signature: $signature');
              
  } catch (e) {
    print('Error in write Struct: $e');
  }
}