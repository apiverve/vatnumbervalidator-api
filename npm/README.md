# VAT Number Validator API

VAT Number Validator checks the format and check digits of a VAT number from any EU member state, the UK, Northern Ireland (XI), Switzerland or Norway, using each tax authority's published algorithm. It returns whether the number is well formed, the country and a pass or fail for each check. It does not check registration: a number can pass and still not be registered. Paid plans add the number type, the correct check digits and EU and VIES flags.

[![npm version](https://img.shields.io/npm/v/@apiverve/vatnumbervalidator.svg)](https://www.npmjs.com/package/@apiverve/vatnumbervalidator)

This is a JavaScript wrapper for the [VAT Number Validator API](https://apiverve.com/marketplace/vatnumbervalidator?utm_source=npm&utm_medium=referral&utm_content=readme)

---

## Installation

Using npm:
```shell
npm install @apiverve/vatnumbervalidator
```

Using yarn:
```shell
yarn add @apiverve/vatnumbervalidator
```

---

## Configuration

Before using the VAT Number Validator API client, you have to setup your account and obtain your API Key.
You can get it by signing up at [https://apiverve.com](https://apiverve.com?utm_source=npm&utm_medium=referral&utm_content=readme)

---

## Quick Start

[Get started with the Quick Start Guide](https://docs.apiverve.com/quickstart?utm_source=npm&utm_medium=referral&utm_content=readme)

The VAT Number Validator API documentation is found here: [https://docs.apiverve.com/ref/vatnumbervalidator](https://docs.apiverve.com/ref/vatnumbervalidator?utm_source=npm&utm_medium=referral&utm_content=readme).
You can find parameters, example responses, and status codes documented here.

### Setup

```javascript
const vatnumbervalidatorAPI = require('@apiverve/vatnumbervalidator');
const api = new vatnumbervalidatorAPI({
    api_key: '[YOUR_API_KEY]'
});
```

---

## Usage

---

### Perform Request

Using the API is simple. All you have to do is make a request. The API will return a response with the data you requested.

```javascript
var query = {
  vat: "IE6388047V",
  country: "DE"
};

api.execute(query, function (error, data) {
    if (error) {
        return console.error(error);
    } else {
        console.log(data);
    }
});
```

---

### Using Promises

You can also use promises to make requests. The API returns a promise that you can use to handle the response.

```javascript
var query = {
  vat: "IE6388047V",
  country: "DE"
};

api.execute(query)
    .then(data => {
        console.log(data);
    })
    .catch(error => {
        console.error(error);
    });
```

---

### Using Async/Await

You can also use async/await to make requests. The API returns a promise that you can use to handle the response.

```javascript
async function makeRequest() {
    var query = {
  vat: "IE6388047V",
  country: "DE"
};

    try {
        const data = await api.execute(query);
        console.log(data);
    } catch (error) {
        console.error(error);
    }
}
```

---

## Example Response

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

## Customer Support

Need any assistance? [Get in touch with Customer Support](https://apiverve.com/contact?utm_source=npm&utm_medium=referral&utm_content=readme).

---

## Updates

Stay up to date by following [@apiverveHQ](https://twitter.com/apiverveHQ) on Twitter.

---

## Legal

All usage of the APIVerve website, API, and services is subject to the [APIVerve Terms of Service](https://apiverve.com/terms?utm_source=npm&utm_medium=referral&utm_content=readme) and [Privacy Policy](https://apiverve.com/privacy?utm_source=npm&utm_medium=referral&utm_content=readme).

---

## License
Licensed under the MIT License (MIT)

Copyright (&copy;) 2026 APIVerve, and EvlarSoft LLC

Permission is hereby granted, free of charge, to any person obtaining a copy of this software and associated documentation files (the "Software"), to deal in the Software without restriction, including without limitation the rights to use, copy, modify, merge, publish, distribute, sublicense, and/or sell copies of the Software, and to permit persons to whom the Software is furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.
