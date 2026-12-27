# ShopLedger v2 (combined build)

This build combines the original ShopLedger offline-first IndexedDB/POS foundation with selected interface and workflow ideas from the uploaded Maa Mahamayi Enterprises app.

## Included in this build
- Android-friendly installable PWA; local IndexedDB storage.
- Product master, SKU and unique internal product ID.
- Code 128 barcode and QR product label; QR encodes only the internal product ID.
- Camera scanning using the browser BarcodeDetector API (supported formats include Code 128 and QR); manual entry remains available.
- Stock-in ledger with quantity, cost, batch text and supplier text.
- Sales cart, stock validation, negotiated per-sale price, multiple payment modes and part-payment/customer credit.
- Customer ledger and receipts.
- Invoice print/Save PDF layouts with selectable 58mm, 80mm, A6, A5 and A4 widths; WhatsApp invoice text sharing.
- Daily/weekly/monthly/quarterly/yearly report presets, custom date range, expense entries and expense CSV.
- JSON backup/restore and CSV exports.
- Optional Supabase cloud snapshot backup and offline fallback.
- Initial English/Odia toggle for key dashboard headings; not every field is translated yet.

## Important limitations (do not skip)
- This is a development build, not a fully tested commercial accounting product. Test on a copy with dummy data first.
- Inventory still tracks batches as text on stock movements; it does not yet maintain independent batch-level balances, expiry alerts, FIFO/weighted-average costing, or batch-specific QR labels.
- Supplier names are stored on stock-in movements; a full supplier master/ledger and purchase register are not yet implemented.
- Expenses reduce the displayed period profit estimate only; no double-entry accounting is implemented.
- GST tax breakup, HSN/SAC, e-invoice, e-way bill, credit notes and statutory compliance are not implemented.
- Supabase remains a single snapshot backup model; not safe for concurrent multi-device edits/conflict-free sync.
- QR and Code 128 libraries are loaded from CDNs and cached after first online use.
- Camera scanning requires HTTPS and browser support for BarcodeDetector. Manual code entry is the fallback.

## Deploy/update on GitHub Pages
1. Download and extract this ZIP.
2. In the existing GitHub repository, upload and replace `index.html`, `manifest.webmanifest`, `sw.js`, `supabase_setup.sql`, and `README.md` with these files.
3. Commit the changes.
4. Open the published app online once and refresh. If an old version persists, close the installed app, open the site in Chrome, clear that site's cached data if needed, and reload.
5. Export a JSON backup before testing with existing business records. Do not reset the app.

## Data safety
The new build uses the same IndexedDB database name and state object as the original ShopLedger MVP so existing local records should remain available. Nevertheless, export a JSON backup before updating.
