/// VAT Number Validator API client for Dart/Flutter
///
/// VAT Number Validator checks the format and check digits of a VAT number from any EU member state, the UK, Northern Ireland (XI), Switzerland or Norway, using each tax authority's published algorithm. It returns whether the number is well formed, the country and a pass or fail for each check. It does not check registration: a number can pass and still not be registered. Paid plans add the number type, the correct check digits and EU and VIES flags.
///
/// For more information, visit: https://apiverve.com/marketplace/vatnumbervalidator?utm_source=dart&utm_medium=referral&utm_content=readme
library apiverve_vatnumbervalidator;

export 'src/client.dart';
export 'src/models.dart';
