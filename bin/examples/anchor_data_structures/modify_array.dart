import 'dart:typed_data';

import 'package:solana/solana.dart';
import 'package:lib/lib.dart';

import 'constants.dart';

void modifyArray(RpcClient client, Ed25519HDKeyPair payer) async {
  final systemProgram = Ed25519HDPublicKey.fromBase58(SystemProgram.programId);

  final Ed25519HDKeyPair arrayAcc = await Ed25519HDKeyPair.fromMnemonic(
    arrayMnemonic,
  );

  try {
    final data = ModifyArrayInstructionData(
      discriminator: ModifyArrayInstructionData.DISCRIMINATOR,
      u8Array: Uint8List.fromList([10, 20]),
      i8Array: Int8List.fromList([-10, -20]),
      u16Array: Uint16List.fromList([3000, 4000]),
      i16Array: Int16List.fromList([-3000, -4000]),
      u32Array: Uint32List.fromList([300000, 400000]),
      i32Array: Int32List.fromList([-300000, -400000]),
      u64Array: [BigInt.from(30000000000),BigInt.from(40000000000)],
      i64Array: [BigInt.from(-30000000000),BigInt.from(-40000000000)],
      stringVector: ['hello', 'solana'],
      booleanVector: [true, false],
      pubkeyVector: [
        (await Ed25519HDKeyPair.random()).publicKey,
        (await Ed25519HDKeyPair.random()).publicKey,
      ],
      structVector: [
        SimpleStruct(name: 'alice', age: 28, location: 'wonderland'),
        SimpleStruct(name: 'bob', age: 32, location: 'builderland'),
      ],
      optionU32: Uint32List.fromList([100]),
      optionalVecStruct: [
        SimpleStruct(name: 'char', age: 40, location: 'chocolate factory')
      ],
      optionalStr: "opti",
      optionalFixArr: Uint32List.fromList([1, 2]),
    );


    final ModifyArrayInstructionIx = modifyArrayInstruction(
      arrayAcc: arrayAcc.publicKey,
      data: data,
    );


    final message = Message(instructions: [ModifyArrayInstructionIx]);
    final signature = await client.signAndSendTransaction(message, [payer]);

    print('Modification of Array Txn Signature: $signature');

  } catch (e) {
    print('Error: $e');
  }
}


// u8Array: Uint8List.fromList([1, 2]),
//       i8Array: Int8List.fromList([-1, -2]),
//       u16Array: Uint16List.fromList([1000, 2000]),
//       i16Array: Int16List.fromList([-1000, -2000]),
//       u32Array: Uint32List.fromList([100000, 200000]),
//       i32Array: Int32List.fromList([-100000, -200000]),
//       u64Array: Uint64List.fromList([10000000000, 20000000000]),
//       i64Array: Int64List.fromList([-10000000000, -20000000000]),
//       stringVector: ['emilasdadasdas', 'roydev'],
//       boolenVector: [false], // Till here everything works 
//       pubkeyVector: [
//         (await Ed25519HDKeyPair.random()).publicKey,
//         (await Ed25519HDKeyPair.random()).publicKey,
//       ],
//       structVector: [ // This is set correct too
//         SimpleStruct(name: 'emil', age: 22, location: 'belgium'),
//         SimpleStruct(name: 'roy', age: 25, location: 'france'),
//       ],
//       // Optional fields works when i provide them all or i pass 'null' to all of them since they are optional
//       optional_str: "now I am d",
//       option_u32: Uint32List.fromList([42]),
//       optional_vec_struct: [SimpleStruct(name: 'optional', age: 30, location: 'nowhere'), SimpleStruct(name: 'another', age: 18, location: 'office')],
//       optional_fix_arr: Uint32List.fromList([7, 10, 9]),  // So this works even if i have fixed-sized it just cuts the last element