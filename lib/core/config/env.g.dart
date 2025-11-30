// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'env.dart';

// **************************************************************************
// EnviedGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: type=lint
// generated_from: .env
final class _Env {
  static const List<int> _enviedkeybaseUrl = <int>[
    1137721779,
    421613160,
    2428915800,
    1627029533,
    2787828945,
    146197713,
    1424664437,
    603637975,
    3374689934,
    2099307754,
    3295680005,
    3545403642,
    762207105,
    3415296507,
    1024056276,
    3684081777,
    1867159334,
    2394237865,
    810908853,
    3445631955,
    1768332180,
    2781593248,
    2738900677,
  ];

  static const List<int> _envieddatabaseUrl = <int>[
    1137721819,
    421613084,
    2428915756,
    1627029613,
    2787828898,
    146197739,
    1424664410,
    603638008,
    3374690031,
    2099307674,
    3295680108,
    3545403604,
    762207204,
    3415296387,
    1024056245,
    3684081692,
    1867159382,
    2394237893,
    810908880,
    3445631997,
    1768332279,
    2781593295,
    2738900648,
  ];

  static final String baseUrl = String.fromCharCodes(
    List<int>.generate(
      _envieddatabaseUrl.length,
      (int i) => i,
      growable: false,
    ).map((int i) => _envieddatabaseUrl[i] ^ _enviedkeybaseUrl[i]),
  );

  static const List<int> _enviedkeyapiKey = <int>[];

  static const List<int> _envieddataapiKey = <int>[];

  static final String apiKey = String.fromCharCodes(
    List<int>.generate(
      _envieddataapiKey.length,
      (int i) => i,
      growable: false,
    ).map((int i) => _envieddataapiKey[i] ^ _enviedkeyapiKey[i]),
  );

  static const List<int> _enviedkeyenvironment = <int>[
    1778694687,
    4280195146,
    1968048094,
    164931299,
    1421256547,
    44813641,
    3699833899,
    1062352356,
    512034308,
    1565176523,
    1089333565,
  ];

  static const List<int> _envieddataenvironment = <int>[
    1778694779,
    4280195119,
    1968048040,
    164931206,
    1421256463,
    44813606,
    3699833947,
    1062352265,
    512034401,
    1565176485,
    1089333577,
  ];

  static final String environment = String.fromCharCodes(
    List<int>.generate(
      _envieddataenvironment.length,
      (int i) => i,
      growable: false,
    ).map((int i) => _envieddataenvironment[i] ^ _enviedkeyenvironment[i]),
  );
}
