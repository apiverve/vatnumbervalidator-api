using System;
using System.Collections.Generic;
using System.Text;
using Newtonsoft.Json;

namespace APIVerve.API.VATNumberValidator
{
    /// <summary>
    /// Query options for the VAT Number Validator API
    /// </summary>
    public class VATNumberValidatorQueryOptions
    {
        /// <summary>
        /// The VAT number with its country prefix, such as DE136695976 or CHE-116.281.710 MWST. Spaces, dots, dashes and lower case are accepted
        /// </summary>
        [JsonProperty("vat")]
        public string Vat { get; set; }

        /// <summary>
        /// Two-letter country prefix to use when the number has none, such as DE, EL or GR, XI, CH or NO. Ignored when the number carries its own prefix, except that a mismatch is reported
        /// </summary>
        [JsonProperty("country")]
        public string Country { get; set; }
    }
}
