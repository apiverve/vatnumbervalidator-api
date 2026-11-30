/// Response models for the VAT Number Validator API.

/// API Response wrapper.
class VatnumbervalidatorResponse {
  final String status;
  final dynamic error;
  final VatnumbervalidatorData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  VatnumbervalidatorResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory VatnumbervalidatorResponse.fromJson(Map<String, dynamic> json) => VatnumbervalidatorResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? VatnumbervalidatorData.fromJson(json['data']) : null,
    premium: json['premium'] != null ? PremiumInfo.fromJson(json['premium']) : null,
  );

  Map<String, dynamic> toJson() => {
    'status': status,
    if (error != null) 'error': error,
    if (data != null) 'data': data,
    if (premium != null) 'premium': premium!.toJson(),
  };
}

/// Describes fields the current plan does not unlock. Locked fields arrive as null
/// in [data], and [lockedFields] names them (nested ones use dot paths).
class PremiumInfo {
  final String? message;
  final String? upgradeUrl;
  final List<String>? lockedFields;

  PremiumInfo({this.message, this.upgradeUrl, this.lockedFields});

  factory PremiumInfo.fromJson(Map<String, dynamic> json) => PremiumInfo(
    message: json['message'] as String?,
    upgradeUrl: json['upgrade_url'] as String?,
    lockedFields: (json['locked_fields'] as List?)?.map((e) => e.toString()).toList(),
  );

  Map<String, dynamic> toJson() => {
    if (message != null) 'message': message,
    if (upgradeUrl != null) 'upgrade_url': upgradeUrl,
    if (lockedFields != null) 'locked_fields': lockedFields,
  };
}

/// Response data for the VAT Number Validator API.

class VatnumbervalidatorData {
  String? vatNumber;
  bool? isValid;
  String? countryCode;
  String? isoCountryCode;
  String? countryName;
  String? localNumber;
  VatnumbervalidatorDataChecks? checks;
  List<dynamic>? errors;
  dynamic numberType;
  dynamic expectedCheckDigits;
  String? algorithm;
  bool? isEU;
  bool? inVies;

  VatnumbervalidatorData({
    this.vatNumber,
    this.isValid,
    this.countryCode,
    this.isoCountryCode,
    this.countryName,
    this.localNumber,
    this.checks,
    this.errors,
    this.numberType,
    this.expectedCheckDigits,
    this.algorithm,
    this.isEU,
    this.inVies,
  });

  factory VatnumbervalidatorData.fromJson(Map<String, dynamic> json) => VatnumbervalidatorData(
      vatNumber: json['vatNumber'],
      isValid: json['isValid'],
      countryCode: json['countryCode'],
      isoCountryCode: json['isoCountryCode'],
      countryName: json['countryName'],
      localNumber: json['localNumber'],
      checks: json['checks'] != null ? VatnumbervalidatorDataChecks.fromJson(json['checks']) : null,
      errors: (json['errors'] as List?)?.cast<dynamic>(),
      numberType: json['numberType'],
      expectedCheckDigits: json['expectedCheckDigits'],
      algorithm: json['algorithm'],
      isEU: json['isEU'],
      inVies: json['inVies'],
    );
}

class VatnumbervalidatorDataChecks {
  bool? country;
  bool? format;
  bool? checksum;

  VatnumbervalidatorDataChecks({
    this.country,
    this.format,
    this.checksum,
  });

  factory VatnumbervalidatorDataChecks.fromJson(Map<String, dynamic> json) => VatnumbervalidatorDataChecks(
      country: json['country'],
      format: json['format'],
      checksum: json['checksum'],
    );
}

class VatnumbervalidatorRequest {
  String vat;
  String? country;

  VatnumbervalidatorRequest({
    required this.vat,
    this.country,
  });

  Map<String, dynamic> toJson() => {
      'vat': vat,
      if (country != null) 'country': country,
    };
}
