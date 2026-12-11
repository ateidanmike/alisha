# License Registry

Company registration status lookup. Enter a registration number (e.g. `PVT-PQ1EJKJD`) to see:

- Company Registration No
- Status
- Pending
- Remarks

Records can be added, edited and deleted from the page. There is no sign-in.

Direct link to a lookup: `https://<your-site>/?reg=PVT-PQ1EJKJD`

## Files

| File | Purpose |
|---|---|
| `index.html` | The app |
| `config.js` | Supabase settings (optional) |
| `records.json` | Records used when Supabase is not set up |
| `supabase.sql` | Creates the shared database table |

## Hosting on GitHub Pages

Repo **Settings → Pages → Source: Deploy from a branch → `main` / root → Save**. The site goes live at `https://<user>.github.io/<repo>/`.

## Two ways to store records

**1. `records.json` (default, no setup).** Everyone can look up the records in the file. To add or change a record for everyone, edit `records.json` on GitHub and commit. Edits made on the page itself are saved only in that browser.

**2. Supabase (shared, editable by everyone from the page).**
1. Create a free project at supabase.com.
2. SQL Editor → paste `supabase.sql` → Run.
3. Project Settings → API → copy the Project URL and the `anon` public key into `config.js`.
4. Commit. The page header will read "Live — shared with everyone".

> With no sign-in, anyone who opens the site can change or delete records. Keep the link private, or add authentication later if that becomes a problem.
