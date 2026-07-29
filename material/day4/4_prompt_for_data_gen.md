Generate test data CSV files for a SAP CAP application with namespace "manoj.claude" for travel management, matching the schema.cds data model exactly. Create the following CSV files inside a folder called "db/data/" following SAP CAP naming convention (namespace-EntityName.csv).

## REQUIRED CSV FILES

### File: `manoj.claude-AddressTypes.csv`
**Columns:** `code, name, descr`

Generate 4 records:
| code | name | descr |
|------|------|-------|
| H | Home | Home address for personal communication |
| O | Office | Work address for business communication |
| P | Permanent | Permanent residential address |
| T | Temporary | Temporary stay address |

---

### File: `manoj.claude-AddressTypes_texts.csv`
**Columns:** `locale, code, name, descr`

Generate localization records for English (`en`) and German (`de`) for all 4 address types.

---

### File: `manoj.claude-TravellerStatus.csv`
**Columns:** `code, name, descr`

Generate 4 records:
| code | name | descr |
|------|------|-------|
| A | Active | Active traveller |
| I | Inactive | Inactive traveller |
| S | Suspended | Suspended traveller |
| P | Pending | Pending verification |

---

### File: `manoj.claude-Travellers.csv`
**Columns:** `ID, userName, firstName, lastName, gender, age, status_code, createdBy, createdAt, modifiedAt`

Generate 10 diverse traveller records with:
- UUID format for `ID` (e.g., `a1b2c3d4-e5f6-7890-abcd-ef1234567890`)
- Mix of male and female names from different cultures (Indian, American, European, Asian)
- Ages between 22 and 65
- Mix of `status_code` values (mostly `A`, some `I`)
- `createdBy` as email format
- `createdAt` and `modifiedAt` as ISO 8601 timestamps

---

### File: `manoj.claude-Contacts.csv`
**Columns:** `ID, type_code, address, traveller_ID`

Generate 20 contact records (2 per traveller):
- Mix of email addresses and phone numbers
- `traveller_ID` must reference an existing `ID` from `Travellers.csv`
- Mix of all 4 `type_code` values (H, O, P, T)

---

### File: `manoj.claude-Destinations.csv`
**Columns:** `ID, address, city, postalCode, country, traveller_ID`

Generate **10 destination records — exactly one per traveller** (schema defines `Travellers.address` as a to-one Composition of `Destinations`, so each traveller can have only a single destination record, not multiple):
- Mix of international cities: Paris, Tokyo, New York, Dubai, Singapore, London, Sydney, Bangkok, Rome, Bali
- Realistic addresses and postal codes
- `traveller_ID` must reference an existing `ID` from `Travellers.csv`, with no duplicate `traveller_ID` values across rows

---

### File: `manoj.claude-Vacations.csv`
**Columns:** `ID, name, budget, currency_code, description, startsAt, endsAt, traveller_ID`

Generate 15 vacation records (travellers may have multiple vacations, consistent with the `Composition of many Vacations` relationship):
- Creative vacation names like "Paris Romance Tour", "Tokyo Cherry Blossom Trip", "Bali Beach Getaway"
- Budgets between 1500.00 and 25000.00, matching `Decimal(10,2)`
- Mix of `currency_code` values: USD, EUR, INR, GBP, JPY, AUD
- Detailed descriptions (50–100 words each, within `String(1024)`)
- `startsAt`/`endsAt` as future ISO 8601 DateTime values spanning the next 12 months
- Trip duration between 3 and 21 days
- `traveller_ID` must reference an existing `ID` from `Travellers.csv`


### File: manoj.claude-AppUsers.csv

Columns: ID, userName, email, fullName, role_code, isActive, lastLoginAt, traveller_ID, createdBy, createdAt, modifiedAt
Generate 12 app user records:
2 ADMIN users
3 AGENT users
7 TRAVELLER users (linked to existing traveller_ID)
Realistic email addresses
Recent lastLoginAt timestamps
Mix of active and inactive users
---

## IMPORTANT GUIDELINES

- Use semicolon (`;`) as CSV separator (SAP CAP standard)
- First row must contain column headers
- Use UUID format consistently across all entity `ID` fields
- Ensure referential integrity — every foreign key (`traveller_ID`, `status_code`, `type_code`) must exist in its parent entity's CSV
- Use ISO 8601 format for all DateTime fields (`YYYY-MM-DDTHH:mm:ssZ`)
- Provide realistic, diverse, and culturally varied sample data
- Ensure data tells a coherent story (e.g., a traveller with one destination, multiple vacations, and multiple contacts that make logical sense together)   