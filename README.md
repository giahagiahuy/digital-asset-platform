# Digital Assets Platform

A simple Ruby on Rails application where creators can upload and sell digital assets, and customers can purchase and download them. Includes background job processing and an admin API for reporting earnings.

## Tech Stack

- Ruby 3.4.4
- Rails 7.1.x
- PostgreSQL 15
- Sidekiq + Redis
- Kaminari
- Pundit
- ActiveModelSerializers

## Getting Started

1. Install Ruby 3.4.4 (recommended via rbenv or rvm)
2. Install gems:  
   `bundle install`
3. Setup the database (includes seeding sample users):  
   `bin/rails db:setup`
4. (Optional) Reseed manually at any time:  
   `bin/rails db:seed`
5. Start Redis (via Docker or local install):  
   `docker run --rm -p 6379:6379 redis`
6. Run Sidekiq:  
   `bundle exec sidekiq`
7. Start Rails server:  
   `bin/rails server`
8. Visit the app at:  
   `http://localhost:3000`

## User Access

This application does **not use Devise** or any built-in authentication system.

Instead, access is simulated by passing a user email via the `as_user` query parameter in the URL.

You can choose from available creators and customers on the homepage (`/`) which dynamically generates links like:

- `/assets/import_form?as_user=creator@example.com` – simulate Creator
- `/assets?as_user=customer@example.com` – simulate Customer

This approach is intended for **development and demonstration only**. In production, a proper authentication solution (e.g., Devise or JWT-based auth) should be implemented.

## Features

- Creators can bulk import assets via JSON file
- Background jobs process imports with Sidekiq
- Customers can browse and purchase assets
- Download purchased assets (from file URL)
- Admin API to view total earnings per creator
- Role-based access control with Pundit
- Pagination via Kaminari
- Simulated login using `?as_user=email@example.com`

## Testing

- Test case list file is in `docs/test_case.md`

## Folder Highlights

- `app/jobs/` – background jobs like `BulkImportWorkerJob`
- `app/services/` – business logic (e.g. `CreatePurchaseService`)
- `app/policies/` – Pundit authorization policies
- `app/controllers/api/v1/admin/` – Admin API (earnings endpoint)

## API Usage

GET creator earnings:  
`GET /api/v1/admin/earnings?page=1&per=10`
