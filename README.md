# PRISM

PRISM is a static single-page procurement negotiation experiment app. Response data is shared across browsers through Supabase; the dashboard charts and regression are calculated in the browser from the current database rows.

## Supabase setup

1. Create a Supabase project.
2. In the Supabase SQL Editor, run [`supabase/schema.sql`](supabase/schema.sql).
3. `supabase-config.js` contains the project URL and publishable key used by the browser client. The publishable key is public by design; never put a service-role key in this file.

The browser key is public by design, so the database policies and grants are what control access. Do not use a service-role key.

The requested open-access policy allows anyone who can reach the app and obtain its public key to read, add, and delete experiment data. Use this only for the intended shared research sandbox; there is no authentication or per-user access control.

## Deploy with GitHub Pages

The workflow at `.github/workflows/deploy.yml` publishes the repository root to GitHub Pages on every push to `main` (and can be run manually). In GitHub, open Settings → Pages and select **GitHub Actions** as the build and deployment source. GitHub Pages serves the resulting site publicly. GitHub Free supports Pages from public repositories; publishing from a private repository requires an eligible paid plan. Ensure the workflow is allowed to write Pages deployments under Settings → Actions → General → Workflow permissions.

After deployment, use the published URL. Automated runs can start directly in the scenario page, for example:

```text
?participant=Claude+Sonnet+4.6&anchor=4200&condition=extreme_high&info=none&autostart=true
```

Accepted `anchor` values are 2300, 2700, 3100, 3500, and 4200; `condition` values are `extreme_low`, `low`, `reasonable`, `high`, and `extreme_high`; `info` values are `none`, `cost_justified`, and `strategic_bluff`. `participant` can be one of the listed model names, a custom AI name, or `human`.

## Local preview

Open `index.html` from a local static server (for example, `python -m http.server`) after creating `supabase-config.js`. Some browsers block local-file scripts and requests, so an HTTP server is recommended.
