// db/schema.cds
// Business entities for the Vacation & Traveller Management application.
// Reusable code lists and types live in ./common.cds.

namespace manoj.claude;

using { cuid, Currency, managed } from '@sap/cds/common';
using { manoj.claude.AddressType, manoj.claude.Status, manoj.claude.Role } from './common';

entity Destinations : cuid {
    @title: '{i18n>Destinations.address}'
    address    : String(255);
    @title: '{i18n>Destinations.city}'
    city       : String(40);
    @title: '{i18n>Destinations.postalCode}'
    postalCode : String(8);
    @title: '{i18n>Destinations.country}'
    country    : String(40);
    @title: '{i18n>Destinations.traveller}'
    traveller  : Association to Travellers;
}

entity Travellers : cuid, managed {
    @title: '{i18n>Travellers.userName}'
    userName   : String(255) @mandatory;
    @title: '{i18n>Travellers.firstName}'
    firstName  : String(255);
    @title: '{i18n>Travellers.lastName}'
    lastName   : String(255);
    @title: '{i18n>Travellers.contacts}'
    contacts   : Composition of many Contacts on contacts.traveller = $self;
    @title: '{i18n>Travellers.gender}'
    gender     : String(10);
    @title: '{i18n>Travellers.age}'
    age        : Integer;
    @title: '{i18n>Travellers.status}'
    status     : Status default 'A';
    @title: '{i18n>Travellers.createdBy}'
    createdBy  : String(40);
    @title: '{i18n>Travellers.address}'
    address    : Composition of Destinations;
    @title: '{i18n>Travellers.vacations}'
    vacations  : Composition of many Vacations on vacations.traveller = $self;
}

annotate Travellers with {
    modifiedAt @odata.etag;
}

entity Contacts : cuid {
    @title: '{i18n>Contacts.type}'
    type      : AddressType;
    @title: '{i18n>Contacts.address}'
    address   : String(255);
    @title: '{i18n>Contacts.traveller}'
    traveller : Association to Travellers;
}

entity Vacations : cuid {
    @title: '{i18n>Vacations.name}'
    name        : String(255);
    @title: '{i18n>Vacations.budget}'
    budget      : Decimal(10,2);
    @title: '{i18n>Vacations.currency}'
    currency    : Currency;
    @title: '{i18n>Vacations.description}'
    description : String(1024);
    @title: '{i18n>Vacations.startsAt}'
    startsAt    : DateTime;
    @title: '{i18n>Vacations.endsAt}'
    endsAt      : DateTime;
    @title: '{i18n>Vacations.traveller}'
    traveller   : Association to Travellers;
}

entity AppUsers : cuid, managed {
    @title: '{i18n>AppUsers.userName}'
    userName    : String(100) @mandatory;
    @title: '{i18n>AppUsers.email}'
    email       : String(255) @mandatory;
    @title: '{i18n>AppUsers.fullName}'
    fullName    : String(255);
    @title: '{i18n>AppUsers.role}'
    role        : Role;
    @title: '{i18n>AppUsers.isActive}'
    isActive    : Boolean default true;
    @title: '{i18n>AppUsers.lastLoginAt}'
    lastLoginAt : DateTime;
    @title: '{i18n>AppUsers.traveller}'
    traveller   : Association to Travellers;
}
