# Entity relationships

The English model uses a fresh schema, autoloc_erwan. It leaves the French tables in autoloc_db unchanged. No old rows are copied.

| Link | Fetch | Cascade | Reason |
| --- | --- | --- | --- |
| Agency to Employee | LAZY | None | A phone lookup needs no staff list. An employee can change agencies. |
| Agency to Vehicle | LAZY | None | Load the fleet only on request. Move cars before deleting an agency. |
| Vehicle to Equipment | LAZY | None | Load options when displaying details. Shared items must survive a car deletion. |
| Vehicle to Maintenance | LAZY | PERSIST | A price check needs no repair history. New service records can be saved with the car. |
| Customer to Reservation | LAZY | PERSIST | Save a new booking with the customer without loading or deleting old bookings. |
| Reservation to Vehicle | LAZY | None | Dates can be read alone. A booking uses an existing car. |
| Reservation to Contract | LAZY | ALL | A booking may have no signed contract. An attached contract follows its booking. |
| Contract to Payment | LAZY | ALL with orphanRemoval | Only billing needs the list. A payment cannot exist without its contract. |

Reverse links use LAZY and no cascade. A child should not delete its parent.
Payment.contract owns contract_contract_id. Without Contract.payments, only the payment can reach the contract.
With mappedBy = "contract", both directions use the same key.
In H2, LAZY waited for list access and EAGER loaded the list with the contract. LAZY is restored.
