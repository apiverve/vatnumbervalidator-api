# [VAT Number Validator API](https://apiverve.com/marketplace/vatnumbervalidator?utm_source&#x3D;github&amp;utm_medium&#x3D;referral&amp;utm_content&#x3D;readme)

VAT Number Validator checks the format and check digits of a VAT number from any EU member state, the UK, Northern Ireland (XI), Switzerland or Norway, using each tax authority&#x27;s published algorithm. It returns whether the number is well formed, the country and a pass or fail for each check. It does not check registration: a number can pass and still not be registered. Paid plans add the number type, the correct check digits and EU and VIES flags.

The VAT Number Validator API provides a simple, reliable way to integrate vat number validator functionality into your applications. Built for developers who need production-ready vat number validator capabilities without the complexity of building from scratch.

**[View API Details →](https://apiverve.com/marketplace/vatnumbervalidator?utm_source&#x3D;github&amp;utm_medium&#x3D;referral&amp;utm_content&#x3D;readme)**

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![API Status](https://img.shields.io/badge/Status-Active-green.svg)](https://apiverve.com/marketplace/vatnumbervalidator?utm_source&#x3D;github&amp;utm_medium&#x3D;referral&amp;utm_content&#x3D;readme)
[![Method](https://img.shields.io/badge/Method-GET-blue.svg)](#)
[![Platform](https://img.shields.io/badge/Platform-Multi--Platform-orange.svg)](#installation)

**Available on:**
[![npm](https://img.shields.io/badge/npm-CB3837?style=flat&logo=npm&logoColor=white)](https://www.npmjs.com/package/@apiverve/vatnumbervalidator)
[![NuGet](https://img.shields.io/badge/NuGet-004880?style=flat&logo=nuget&logoColor=white)](https://www.nuget.org/packages/APIVerve.API.VATNumberValidator)
[![PyPI](https://img.shields.io/badge/PyPI-3776AB?style=flat&logo=python&logoColor=white)](https://pypi.org/project/apiverve-vatnumbervalidator/)
[![RubyGems](https://img.shields.io/badge/RubyGems-E9573F?style=flat&logo=rubygems&logoColor=white)](https://rubygems.org/gems/apiverve_vatnumbervalidator)
[![Packagist](https://img.shields.io/badge/Packagist-F28D1A?style=flat&logo=packagist&logoColor=white)](https://packagist.org/packages/apiverve/vatnumbervalidator)
[![Go](https://img.shields.io/badge/Go-00ADD8?style=flat&logo=go&logoColor=white)](#-go)
[![Dart](https://img.shields.io/badge/Dart-0175C2?style=flat&logo=dart&logoColor=white)](https://pub.dev/packages/apiverve_vatnumbervalidator)
[![JitPack](https://img.shields.io/badge/JitPack-2E7D32?style=flat&logo=android&logoColor=white)](#-android-jitpack)

---

## Quick Start

### Using JavaScript

```javascript
async function callVATNumberValidatorAPI() {
    try {
        const params = new URLSearchParams({
            vat: 'IE6388047V',
            country: 'DE'
        });

        const response = await fetch(`https://api.apiverve.com/v1/vatnumbervalidator?${params}`, {
            method: 'GET',
            headers: {
                'x-api-key': 'YOUR_API_KEY_HERE'
            }
        });

        const data = await response.json();
        console.log(data);
    } catch (error) {
        console.error('Error:', error);
    }
}

callVATNumberValidatorAPI();
```

### Using cURL

```bash
curl -X GET "https://api.apiverve.com/v1/vatnumbervalidator?vat=IE6388047V&country=DE" \
  -H "x-api-key: YOUR_API_KEY_HERE"
```

**Get your API key:** [https://apiverve.com](https://apiverve.com)

**📁 For more examples, see the [examples folder](./examples/)**

---

## Installation

Choose your preferred programming language:

### 📦 NPM (JavaScript/Node.js)

```bash
npm install @apiverve/vatnumbervalidator
```

[**View NPM Package →**](https://www.npmjs.com/package/@apiverve/vatnumbervalidator) | [**Package Code →**](./npm/)

---

### 🔷 NuGet (.NET/C#)

```bash
dotnet add package APIVerve.API.VATNumberValidator
```

[**View NuGet Package →**](https://www.nuget.org/packages/APIVerve.API.VATNumberValidator) | [**Package Code →**](./nuget/)

---

### 🐍 Python (PyPI)

```bash
pip install apiverve-vatnumbervalidator
```

[**View PyPI Package →**](https://pypi.org/project/apiverve-vatnumbervalidator/) | [**Package Code →**](./python/)

---

### 💎 Ruby (RubyGems)

```bash
gem install apiverve_vatnumbervalidator
```

[**View RubyGems Package →**](https://rubygems.org/gems/apiverve_vatnumbervalidator) | [**Package Code →**](./ruby/)

---

### 🐘 PHP (Packagist)

```bash
composer require apiverve/vatnumbervalidator
```

[**View Packagist Package →**](https://packagist.org/packages/apiverve/vatnumbervalidator) | [**Package Code →**](./php/)

---

### 🎯 Dart (pub.dev)

```bash
dart pub add apiverve_vatnumbervalidator
```

[**View pub.dev Package →**](https://pub.dev/packages/apiverve_vatnumbervalidator) | [**Package Code →**](./dart/)

---

### 🤖 Android (JitPack)

```gradle
implementation 'com.github.apiverve:vatnumbervalidator-api:1.0.0'
```

[**Package Code →**](./android/)

---

### 🐹 Go

```bash
go get github.com/apiverve/vatnumbervalidator-api/go
```

[**Package Code →**](./go/)

---

## Why Use This API?

| Feature | Benefit |
|---------|---------|
| **Multi-language SDKs** | Native packages for JavaScript, Python, C#, Go, and Android |
| **Simple Integration** | Single API key authentication, consistent response format |
| **Production Ready** | 99.9% uptime SLA, served from 24 global regions |
| **Comprehensive Docs** | Full examples, OpenAPI spec, and dedicated support |

---

## Documentation

- 🏠 **API Home:** [VAT Number Validator API](https://apiverve.com/marketplace/vatnumbervalidator?utm_source&#x3D;github&amp;utm_medium&#x3D;referral&amp;utm_content&#x3D;readme)
- 📚 **API Reference:** [docs.apiverve.com/ref/vatnumbervalidator](https://docs.apiverve.com/ref/vatnumbervalidator)
- 📖 **OpenAPI Spec:** [openapi.yaml](./openapi.yaml)
- 💡 **Examples:** [examples/](./examples/)

---

## What Can You Build?

The VAT Number Validator API is commonly used for:

- **Web Applications** - Add vat number validator features to your frontend or backend
- **Mobile Apps** - Native SDKs for Android development
- **Automation** - Integrate with n8n, Zapier, or custom workflows
- **SaaS Products** - Enhance your product with vat number validator capabilities
- **Data Pipelines** - Process and analyze data at scale

---

## API Reference

### Authentication
All requests require an API key in the header:
```
x-api-key: YOUR_API_KEY_HERE
```

Get your API key: [https://apiverve.com](https://apiverve.com)

### Response Format

Every APIVerve endpoint returns the same envelope — check `status`, then read `data`:

```json
{
  "status": "ok",
  "error": null,
  "data": { ... }
}
```

### Example Response

A real response from the VAT Number Validator API:

```json
{
  "status": "ok",
  "error": null,
  "data": {
    "vatNumber": "IE6388047V",
    "isValid": true,
    "countryCode": "IE",
    "isoCountryCode": "IE",
    "countryName": "Ireland",
    "localNumber": "6388047V",
    "checks": {
      "country": true,
      "format": true,
      "checksum": true
    },
    "errors": [],
    "numberType": null,
    "expectedCheckDigits": null,
    "algorithm": "weighted MOD 23 letter",
    "isEU": true,
    "inVies": true
  }
}
```

---

## Support & Community

- 🏠 **API Home**: [VAT Number Validator API](https://apiverve.com/marketplace/vatnumbervalidator?utm_source&#x3D;github&amp;utm_medium&#x3D;referral&amp;utm_content&#x3D;readme)
- 💬 **Support**: [https://apiverve.com/contact](https://apiverve.com/contact)
- 🐛 **Issues**: [GitHub Issues](../../issues)
- 📖 **Documentation**: [https://docs.apiverve.com](https://docs.apiverve.com)
- 🌐 **Website**: [https://apiverve.com](https://apiverve.com)

---

## Contributing

We welcome contributions! Please see [CONTRIBUTING.md](CONTRIBUTING.md) for guidelines.

---

## Security

For security concerns, please review our [Security Policy](SECURITY.md).

---

## License

This project is licensed under the **MIT License** - see the [LICENSE](LICENSE) file for details.

---

## Acknowledgments

Built with ❤️ by [APIVerve](https://apiverve.com)

Copyright © 2026 APIVerve. All rights reserved.
