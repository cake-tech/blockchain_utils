import 'package:blockchain_utils/blockchain_utils.dart';
import 'package:test/test.dart';

void main() {
  test('signTransaction encodes a normalized low-S value minimally', () {
    final signer = BitcoinSigner.fromKeyBytes(BytesUtils.fromHexString(
        '72cd6e8422c407fb6d098690f1130b7ded7ec2f7f5e1d30bd9d521f015363793'));
    final signature = signer.signTransaction(BytesUtils.fromHexString(
        '8df001f01a69e30cfc22dbe3206ee1e1ab3e1a3fac57f29a60fe0ff7eaa65d90'));
    expect(
        BytesUtils.toHexString(signature),
        '304302201e170bdace434d4560acdf0762af39a4327fece7d58014fd867c72fe2d0a342b'
        '021f753a85277f2edafd3efd1009cc86ea125fab0bd6a7d29675f29d21d5337c1f');
  });

  test('signSchnorrTransaction matches the BIP-340 vectors', () {
    const vectors = [
      {
        'key':
            '0000000000000000000000000000000000000000000000000000000000000003',
        'aux':
            '0000000000000000000000000000000000000000000000000000000000000000',
        'message':
            '0000000000000000000000000000000000000000000000000000000000000000',
        'signature':
            'e907831f80848d1069a5371b402410364bdf1c5f8307b0084c55f1ce2dca8215'
                '25f66a4a85ea8b71e482a74f382d2ce5ebeee8fdb2172f477df4900d310536c0',
      },
      {
        'key':
            'b7e151628aed2a6abf7158809cf4f3c762e7160f38b4da56a784d9045190cfef',
        'aux':
            '0000000000000000000000000000000000000000000000000000000000000001',
        'message':
            '243f6a8885a308d313198a2e03707344a4093822299f31d0082efa98ec4e6c89',
        'signature':
            '6896bd60eeae296db48a229ff71dfe071bde413e6d43f917dc8dcf8c78de3341'
                '8906d11ac976abccb20b091292bff4ea897efcb639ea871cfa95f6de339e4b0a',
      },
      {
        'key':
            'c90fdaa22168c234c4c6628b80dc1cd129024e088a67cc74020bbea63b14e5c9',
        'aux':
            'c87aa53824b4d7ae2eb035a2b5bbbccc080e76cdc6d1692c4b0b62d798e6d906',
        'message':
            '7e2d58d8b3bcdf1abadec7829054f90dda9805aab56c77333024b9d0a508b75c',
        'signature':
            '5831aaeed7b44bb74e5eab94ba9d4294c49bcf2a60728d8b4c200f50dd313c1b'
                'ab745879a5ad954a72c45a91c3a51d3c7adea98d82f8481e0e1e03674a6f3fb7',
      },
      {
        'key':
            '0b432b2677937381aef05bb02a66ecd012773062cf3fa2549e44f58ed2401710',
        'aux':
            'ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff',
        'message':
            'ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff',
        'signature':
            '7eb0509757e246f19449885651611cb965ecc1a187dd51b64fda1edc9637d5ec'
                '97582b9cb13db3933705b32ba982af5af25fd78881ebb32771fc5922efc66ea3',
      },
    ];
    for (final vector in vectors) {
      final signer =
          BitcoinSigner.fromKeyBytes(BytesUtils.fromHexString(vector['key']!));
      final signature = signer.signSchnorrTransaction(
          BytesUtils.fromHexString(vector['message']!),
          tapScripts: const [],
          tweak: false,
          aux: BytesUtils.fromHexString(vector['aux']!));
      expect(BytesUtils.toHexString(signature), vector['signature']);
    }
  });

  test('signSchnorrTransaction matches the BIP-341 key path vector', () {
    final signer = BitcoinSigner.fromKeyBytes(BytesUtils.fromHexString(
        '6b973d88838f27366ed61c9ad6367663045cb456e28335c109e30717ae0c6baa'));
    final signature = signer.signSchnorrTransaction(
        BytesUtils.fromHexString(
            '2514a6272f85cfa0f45eb907fcb0d121b808ed37c6ea160a5a9046ed5526d555'),
        tapScripts: const [],
        tweak: true,
        aux: List.filled(32, 0));
    expect(
        BytesUtils.toHexString(signature),
        'ed7c1647cb97379e76892be0cacff57ec4a7102aa24296ca39af7541246d8ff1'
        '4d38958d4cc1e2e478e4d4a764bbfd835b16d4e314b72937b29833060b87276c');
  });
}
