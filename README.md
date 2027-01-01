# StockWise — Inventory & Demand Forecasting
Based on CampusLight 2026 Playbook, SA-07: Retail Demand Forecasting (page 51).

## Features
- Responsive React dashboard
- Product create/read/update/delete
- Low-stock status and reorder thresholds
- Sales CSV import (`date,sku,quantity`)
- Seven-day moving-average demand estimate
- Suggested reorder quantities
- CSV export for inventory and forecast
- Netlify Functions backend with Supabase PostgreSQL persistence

## Local setup
1. Install Node.js 20+.
2. Run `npm install`.
3. Create a Supabase project.
4. Run `supabase-schema.sql` in Supabase Dashboard → SQL Editor.
5. Copy `.env.example` to `.env`, fill in `SUPABASE_URL` and `SUPABASE_SERVICE_ROLE_KEY`.
6. Install Netlify CLI: `npm install -g netlify-cli`.
7. Run `netlify dev` and open the local URL it prints.

The dashboard starts with sample data. To save product changes permanently, Supabase must be configured. Without it, backend requests show a setup error; demo data remains viewable.

## Deploy to Netlify
1. Push this project to GitHub.
2. Netlify → Add new site → Import an existing project.
3. Set build command `npm run build` and publish directory `dist`.
4. In Netlify Site configuration → Environment variables, add `SUPABASE_URL` and `SUPABASE_SERVICE_ROLE_KEY`.
5. Deploy. Netlify discovers `netlify/functions/products.js` as `/api/products`.

Never put the Supabase service-role key in frontend code, a `VITE_` variable, or GitHub.

## Sales CSV
Exact header: `date,sku,quantity`. Every SKU must already exist in the product catalogue. Example:
```csv
date,sku,quantity
2026-12-30,GR-002,5
2026-12-31,GR-002,7
```

## Forecast method
Average daily sales = imported quantity total / number of imported sales rows.
Predicted 7-day demand = ceiling(average daily sales × 7).
Suggested order = max(0, predicted demand + max(0, reorder level − current stock) − current stock).

This is a transparent starter estimate, not machine learning. It does not account for supplier lead time, seasonality, promotions or stock already on order.

## Important production work
This starter backend has no user login or multi-tenant access controls. Do not use it with real customer data or launch it commercially until authentication, authorization, tenant isolation, rate limiting and audit logging are added. The sample sales history is illustrative.
