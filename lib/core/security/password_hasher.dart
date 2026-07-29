import 'dart:convert';
import 'dart:math';

import 'package:cryptography/cryptography.dart';

class PasswordDigest {
  const PasswordDigest({required this.hash, required this.salt});

  final String hash;
  final String salt;
}

class PasswordHasher {
  PasswordHasher({Argon2id? algorithm, Random? random})
    : _algorithm =
          algorithm ??
          Argon2id(
            memory: 10000,
            parallelism: 2,
            iterations: 1,
            hashLength: 32,
          ),
      _random = random ?? Random.secure();

  final Argon2id _algorithm;
  final Random _random;

  Future<PasswordDigest> hash(String value) async {
    final salt = List<int>.generate(16, (_) => _random.nextInt(256));
    final hashBytes = await _derive(value, salt);
    return PasswordDigest(
      hash: base64UrlEncode(hashBytes),
      salt: base64UrlEncode(salt),
    );
  }

  Future<bool> verify({
    required String value,
    required String expectedHash,
    required String salt,
  }) async {
    final expected = base64Url.decode(expectedHash);
    final actual = await _derive(value, base64Url.decode(salt));
    return _constantTimeEquals(actual, expected);
  }

  Future<List<int>> _derive(String value, List<int> salt) async {
    final secretKey = await _algorithm.deriveKeyFromPassword(
      password: value,
      nonce: salt,
    );
    return secretKey.extractBytes();
  }

  bool _constantTimeEquals(List<int> left, List<int> right) {
    if (left.length != right.length) {
      return false;
    }

    var difference = 0;
    for (var index = 0; index < left.length; index++) {
      difference |= left[index] ^ right[index];
    }
    return difference == 0;
  }
}
