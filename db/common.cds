// db/common.cds
// Reusable types, code lists, and type definitions shared across the
// Vacation & Traveller Management data model.
// Single source of truth for reusable artifacts — import via `using from './common'`.

namespace manoj.claude;

using { sap } from '@sap/cds/common';

entity AddressTypes : sap.common.CodeList {
    @title: '{i18n>AddressTypes.code}'
    key code : String(1);
}

entity TravellerStatus : sap.common.CodeList {
    @title: '{i18n>TravellerStatus.code}'
    key code : String(1);
}

entity Roles : sap.common.CodeList {
    @title: '{i18n>Roles.code}'
    key code : String(10);
}

type AddressType : Association to AddressTypes;
type Status      : Association to TravellerStatus;
type Role        : Association to Roles;
