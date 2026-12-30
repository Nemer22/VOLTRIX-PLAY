# VOLTRIX PLAY API — deployment notes

This API is a secure starting backend, not a live-money payment service.

## Setup
1. Create a PostgreSQL database.
2. Run `db/schema.sql`.
3. Copy `.env.example` to `.env` and set secrets in the hosting provider's secret manager.
4. `npm install && npm start`.
5. Set `frontend/app.js` `apiBase` via `window.VOLTRIX_API_URL` (add a config script before app.js).

## Security gates still required before launch
- Implement TON Connect proof verification on the server and bind the verified wallet to the authenticated Telegram user. A connected wallet address alone is NOT proof of ownership.
- Implement atomic ledger transactions, daily VLT cap, anti-replay/idempotency, game result validation, task proof validation and rate limits.
- Implement funded TON reserve and a manual payout workflow with transaction hash, operator confirmation and audit log.
- Conversion and withdrawals intentionally return HTTP 501 and are disabled until these controls exist.
- Configure moderator roles and per-section permissions; only `SUPER_ADMIN_TELEGRAM_ID` receives super_admin.
- Add advertiser approval, campaign budgets escrow, participant limits, task verification, reporting, moderation and privacy policy.
- Use HTTPS, backups, monitoring, secret manager, database migrations and a production security review.
- Never request a seed phrase/private key. Never put bot token or JWT secret in frontend files.

## Important
GitHub Pages hosts only static frontend files. Deploy this backend separately to a Node-capable host and PostgreSQL provider. No real VLT/TON balances or payouts should be advertised until audited and funded.
