# PortfolioSite

## TiDB and Render

The certificate controller uses local XAMPP MySQL and local files when
`PORTFOLIO_DB_HOST` is unset. On Render, set the following environment
variables using the TiDB Cloud connection details:

- `PORTFOLIO_DB_HOST`: hostname only, without `https://` or a port.
- `PORTFOLIO_DB_USER`: full TiDB username.
- `PORTFOLIO_DB_PASSWORD`: TiDB password.

The application connects to database `portfolio_site` on port 4000 with TLS
certificate and hostname verification. Do not put credentials in the
repository or share them in chat.

Before deploying the TiDB configuration, create an empty `portfolio_site`
database in TiDB's SQL Editor:

```sql
CREATE DATABASE portfolio_site;
```

With XAMPP MySQL running and no certificate edits in progress, run the
following in PowerShell on the XAMPP computer. Java and the JDK must be on
the PATH. The tool asks for the TiDB password without displaying it.

```powershell
powershell -NoProfile -File .\tools\import-certificates.ps1
```

The tool copies the existing local administrator and certificate records and
files into empty TiDB tables. It does not delete the local originals. It
refuses to import into non-empty destination tables, and rolls back copied
rows if an import fails. Verify the migration before setting Render's
environment variables and deploying. Existing certificate files are stored
in TiDB rather than on Render's ephemeral filesystem.

The cloud administrator must be migrated before the application is exposed;
initial administrator setup through the website is disabled in cloud mode.
Render and the computer running the import must be able to reach TiDB's
public endpoint. Keep TiDB's network access restrictions appropriately scoped.
