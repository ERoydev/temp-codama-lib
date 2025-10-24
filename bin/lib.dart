import 'dart:io';
import 'dart:convert';
import 'dart:typed_data';
import 'package:solana/solana.dart';
import 'package:lib/lib.dart';

import './utils/airdrop_sol.dart';
import 'examples/anchor_data_structures/lib.dart' as anchorDataStructures;

RpcClient createSolanaClient() {
  return RpcClient('http://localhost:8899');
}

const int oneSolInLamports = 1000000000; // 1 SOL in lamports

void main(List<String> arguments) async {
  // Signer mnemonic file
  final String mnemonic = File('wallet.mnemonic').readAsStringSync();

  // Signer keypair
  final Ed25519HDKeyPair payer = await Ed25519HDKeyPair.fromMnemonic(mnemonic);

  // ProgramId's
  final dataStructuresProgramId = DataStructuresProgram.programId;

  // Programs Accounts
  final systemProgram = Ed25519HDPublicKey.fromBase58(SystemProgram.programId);

  // Rpc client
  final RpcClient client = createSolanaClient();

  // Airdrop SOL to the payer account ( use in when you deploy the anchor program )
  airdropSol(client, payer);

  // Data Structures Program Tests
  // anchorDataStructures.initArray(client, payer);
  // anchorDataStructures.initStructs(client, payer);
  // anchorDataStructures.initEnum(client, payer); 
  // anchorDataStructures.readArray(client, payer); // Proof of deserialization
  // anchorDataStructures.modifyArray(client, payer); // Proof of serialization
  // Methods/Operations
  // anchorDataStructures.readStruct(client, payer); // Proof of deserialization
  // anchorDataStructures.modifyStruct(client, payer); // Proof of serialization
  anchorDataStructures.readEnum(client, payer);
  // anchorDataStructures.modifyEnum(client, payer);
}
