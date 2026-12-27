# ShopLedger MVP

## What is included
- Android-friendly installable Progressive Web App (PWA)
- Offline-first local database using IndexedDB
- Product master with SKU and unique barcode ID
- Code 128 barcode label generation (JsBarcode CDN; load once while online)
- Camera scanning using Android Chrome's BarcodeDetector API, plus manual code entry fallback
- Stock-in ledger with quantity, cost, batch and supplier
- Sales ledger with stock deduction, per-sale negotiated price, part payment and customer credit
- Customer ledger and receipt posting
- Invoice view and print-to-PDF using Android/Chrome print dialog
- JSON backup/restore and CSV exports
- Optional Supabase sign-in and cloud backup/sync, when configured

## Run locally / on Android
A PWA service worker requires HTTPS or localhost. The simplest free option:
1. Unzip this folder.
2. Upload the folder to a free static host such as GitHub Pages or Cloudflare Pages (or run a local HTTPS server).
3. Open the HTTPS site in Chrome on Android while online once.
4. Allow camera access when scanning.
5. Chrome menu > Install app / Add to Home screen.
6. Use it offline after the first successful load. For barcode label generation, open it online once so the barcode library is cached.

You can also test on a computer with a local server:
`python -m http.server 8000`
Then open `http://localhost:8000` in a browser. Camera scanning on a phone requires HTTPS.

## Optional cloud sync setup
Cloud sync is optional. Local operation does not require an account or internet.
1. Create a free Supabase project.
2. In Supabase SQL Editor, run `supabase_setup.sql`.
3. In Project Settings > API, copy the Project URL and anon/publishable key.
4. In ShopLedger > More > Optional cloud sync, paste these values.
5. Enter an email and password and tap "Sign in / create account".
6. Confirm email if Supabase requires email confirmation, then sign in again.
7. Tap Sync now once. Thereafter, changes are automatically pushed after a short delay while online.

The app uses Supabase Auth and Row Level Security. The SQL policy restricts each user to their own backup row. Never put a Supabase service-role key in the app.

## Important limitations of this MVP
- Intended for one shop and one primary phone. This is not a multi-device concurrent database.
- Cloud sync is a single-user backup snapshot, not a conflict-free multi-device sync engine. If a newer cloud snapshot is detected, the app asks before replacing local data.
- BarcodeDetector support varies by browser/device. If unavailable, enter the barcode/SKU manually or use a compatible USB/Bluetooth scanner that types the scanned code into the input.
- The barcode library is loaded from jsDelivr and cached by the service worker after first online use.
- Invoice is a basic commercial invoice layout. GST tax breakup, HSN/SAC, e-invoice, e-way bill, credit notes, purchase invoices and statutory compliance need a later business-specific release.
- Batch is recorded on stock-in movements; this MVP's barcode identifies a product, not an individual batch. If the same product has multiple batches with different expiry dates, use a separate product record/barcode per batch for now.
- Profit is a basic gross estimate using the cost saved on the sale line; weighted average/FIFO costing and returns are not yet implemented.
- Test with sample data before using for real transactions. Export regular JSON backups.

## Recommended next development
1. Batch-wise stock and expiry tracking.
2. GST invoice configuration and tax rates.
3. Sales returns, purchase returns and stock adjustments.
4. Supplier ledger and purchase register.
5. More robust sync queue, conflict resolution and automatic token refresh.
6. Bluetooth thermal printer support and label-sheet layouts.
