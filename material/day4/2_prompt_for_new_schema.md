Create a SAP Cloud Application Programming Model (CAP) data model file named schema.cds with the following specifications:

NAMESPACE: anubhav.claude

IMPORTS:

Import 'sap' from '@sap/cds/common'
Import cuid, Currency, and managed from '@sap/cds/common'
CODE LIST ENTITIES (extending sap.common.CodeList):

Entity "AddressTypes" with:

key code: String(1)
This will store values like Home, Office, Permanent, Temporary
Entity "TravellerStatus" with:

key code: String(1)
This will store traveller statuses like Active, Inactive, Suspended
TYPE DEFINITIONS:

AddressType: Association to AddressTypes
Status: Association to TravellerStatus
MAIN ENTITIES:

Entity "Destinations" using cuid:

address: String(255)
city: String(40)
postalCode: String(8)
country: String(40)
traveller: Association to Travellers
Entity "Travellers" using cuid and managed:

userName: String(255) with @mandatory annotation
firstName: String(255)
lastName: String(255)
contacts: Composition of many Contacts on contacts.traveller = $self
gender: String(10)
age: Integer
status: Status with default value 'A'
createdBy: String(40)
address: Composition of Destinations
vacations: Composition of many Vacations on vacations.traveller = $self
Annotate Travellers entity with: modifiedAt @odata.etag
Entity "Contacts" using cuid:

type: AddressType
address: String(255)
traveller: Association to Travellers
Entity "Vacations" using cuid:

name: String(255)
budget: Decimal(10,2)
currency: Currency
description: String(1024)
startsAt: DateTime
endsAt: DateTime
traveller: Association to Travellers