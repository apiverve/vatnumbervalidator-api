declare module '@apiverve/vatnumbervalidator' {
  export interface vatnumbervalidatorOptions {
    api_key: string;
    secure?: boolean;
  }

  /**
   * Describes fields the current plan does not unlock. Locked fields arrive as null
   * in `data`; `locked_fields` names them, using dot paths for nested fields.
   * Absent when the plan unlocks everything.
   */
  export interface PremiumInfo {
    message: string;
    upgrade_url: string;
    locked_fields: string[];
  }

  export interface vatnumbervalidatorResponse {
    status: string;
    error: string | null;
    data: VATNumberValidatorData;
    code?: number;
    premium?: PremiumInfo;
  }


  interface VATNumberValidatorData {
      vatNumber:           null | string;
      isValid:             boolean | null;
      countryCode:         null | string;
      isoCountryCode:      null | string;
      countryName:         null | string;
      localNumber:         null | string;
      checks:              Checks;
      errors:              any[];
      numberType:          null;
      expectedCheckDigits: null;
      algorithm:           null | string;
      isEU:                boolean | null;
      inVies:              boolean | null;
  }
  
  interface Checks {
      country:  boolean | null;
      format:   boolean | null;
      checksum: boolean | null;
  }

  export default class vatnumbervalidatorWrapper {
    constructor(options: vatnumbervalidatorOptions);

    execute(callback: (error: any, data: vatnumbervalidatorResponse | null) => void): Promise<vatnumbervalidatorResponse>;
    execute(query: Record<string, any>, callback: (error: any, data: vatnumbervalidatorResponse | null) => void): Promise<vatnumbervalidatorResponse>;
    execute(query?: Record<string, any>): Promise<vatnumbervalidatorResponse>;
  }
}
