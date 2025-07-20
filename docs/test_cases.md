# Test Case Descriptions

## 1. Asset Bulk Import (BulkImportWorkerJob)

- Creator can upload a valid JSON file and import assets.
- System rejects invalid JSON (malformed file).
- File must include all the fields required (title, file_url, ...).
- Background job enqueues properly after file upload.

## 2. Creator Earnings API (Admin)

- Admin can access `/api/v1/admin/earnings` and view total earnings per creator.
- Non-admin user gets 403 Forbidden on same endpoint.
- Earnings total reflects sum of purchased asset prices per creator.
- Empty data returns an empty array (not error).

## 3. Purchase & Download Flow

- Customer can select one or more assets and create a purchase.
- Purchase record is created with correct associations.
- Customer can view purchased assets in `/purchases`.
- Customer can securely download only purchased assets.
- Download fails if asset is not purchased.
- Download returns proper `Content-Disposition: attachment` header.

## 4. Validation Cases

- Relationship, uniqueness, presence validations for all models should match
- Asset must have title, description, price, and valid file_url.
- Only users with `creator` role can import assets.

