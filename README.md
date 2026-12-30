<div align="center">
  <img src="Web/static/logo.svg" alt="Asset Inventory icon" width="96">
  <h1>Asset Inventory</h1>
  <p><strong>Register, label and track IT equipment.</strong></p>
  <p>A web app that gives every device a barcode, prints its QR label and shows what the device is worth today. It runs on your own server with Docker.</p>

  <p>
    <img src="https://img.shields.io/badge/built%20with-Flask%20%2B%20PostgreSQL-2f9563?style=flat-square" alt="Built with Flask and PostgreSQL">
    <img src="https://img.shields.io/badge/runs%20on-Docker%20Compose-333?style=flat-square&logo=docker&logoColor=white" alt="Runs on Docker Compose">
    <a href="https://github.com/cloudrisenx/Project-Inventory-IT-Asset/actions/workflows/ci.yml"><img src="https://img.shields.io/github/actions/workflow/status/cloudrisenx/Project-Inventory-IT-Asset/ci.yml?branch=main&style=flat-square&label=CI" alt="CI status"></a>
  </p>

  <p>
    <a href="#screenshots">Screenshots</a> ·
    <a href="#installation">Installation</a> ·
    <a href="#running-without-docker">Without Docker</a> ·
    <a href="#security-notes">Security</a>
  </p>
</div>

<p align="center">
  <img src="docs/screenshots/desktop-table.png" alt="Asset table on a computer: product, category, barcode, depreciated value, quantity and status, with a subtotal for each department" width="100%">
</p>

## Why Asset Inventory

IT equipment moves between rooms, breaks and loses value. The app keeps one record per device and links the sticker on the device to that record.

| Question | Where the app answers it |
| --- | --- |
| What is this device? | Scan its QR label. The page opens in the phone's browser. |
| Where should it be, and in what condition? | Each record has a department, a location and a status. |
| What is it worth now? | The value is calculated from the price, the purchase date and the expected life. |
| Is it still under warranty? | The detail view works out the end date from the purchase date and the warranty period. |

## Table of contents

- [Why Asset Inventory](#why-asset-inventory)
- [Features](#features)
- [Screenshots](#screenshots)
- [Installation](#installation)
- [Usage](#usage)
- [Users and roles](#users-and-roles)
- [Development](#development)
- [Notes](#notes)
- [Contributing](#contributing)
- [License](#license)
- [Acknowledgements](#acknowledgements)

## Features

**Records**
- **Asset details:** product, model, manufacturer, serial number, department, category, location, supplier, purchase date, cost, warranty and notes.
- **Several units at once:** adding a quantity of 3 creates three records with their own barcodes. The table groups them into one row that you can open.
- **Filters and totals:** filter by department, location, category or supplier. The table has a subtotal for each department and a grand total.
- **Depreciation:** current value by the straight-line method, down to zero at the end of the asset's life.

**Barcodes and labels**
- **Generated barcodes:** built from the department, category, model, location and purchase month, for example `IT/LAP-TE14/STG/2026-12/ORG-001`. The barcode ends with your organization code, `ORG` unless you type another, and the unit number.
- **QR labels:** print one label, or a range of assets, from the browser.
- **Scan page:** a page made for phones with the details of one asset. If the supplier has a phone number, it has a WhatsApp button.
- **Code changes carry over:** changing the code of a department, category or location updates the barcodes that use it. Print those labels again.

**Accounts and looks**
- **Three roles:** admin, user and guest. See [Users and roles](#users-and-roles).
- **Light and dark themes:** switched on the dashboard and remembered by the browser.

## Screenshots

The screenshots use the made-up data in [`db/demo.sql`](db/demo.sql), for a fictional property named Grand Pines.

<p align="center">
  <img src="docs/screenshots/desktop-dashboard.png" alt="Dashboard: number of assets, database status and buttons for the table, the add form, editing and settings" width="49%">
  <img src="docs/screenshots/desktop-add.png" alt="Form for a new asset, with a barcode generated from the entered data" width="49%">
</p>

<p align="center">
  <img src="docs/screenshots/qr-labels.png" alt="Sheet of QR labels as it is printed, each with its barcode" width="49%">
  <img src="docs/screenshots/desktop-table-dark.png" alt="Asset table in the dark theme" width="49%">
</p>

<p align="center">
  <img src="docs/screenshots/phone-scan.png" alt="Scan page on a phone: a file server with its serial number, location, status, price and current value" width="32%">
  <img src="docs/screenshots/phone-add.png" alt="Form for a new asset on a phone" width="32%">
  <img src="docs/screenshots/phone-login-dark.png" alt="Login page on a phone in the dark theme" width="32%">
</p>

## Installation

You need [Docker](https://docs.docker.com/get-docker/) with Compose.

1. Get the code and make the settings file:

   ```bash
   git clone https://github.com/cloudrisenx/Project-Inventory-IT-Asset.git
   cd Project-Inventory-IT-Asset
   cp .env.example .env
   ```

2. Open `.env` and replace both `CHANGE_ME` values.
3. Start the app and create the first admin. The command asks for a password:

   ```bash
   docker compose up --build -d
   docker compose exec web python create_user.py admin
   ```

4. Open <http://localhost:5000/inventory/> and log in.

To try it with sample data, load this into the empty database:

```bash
docker compose exec -T db psql -U inventory_admin -d inventory_db < db/demo.sql
```

In Windows PowerShell:

```powershell
Get-Content db/demo.sql | docker compose exec -T db psql -U inventory_admin -d inventory_db
```

### Configuration

Settings are read from environment variables or from `.env`.

| Variable | Default | Meaning |
| :-- | :-- | :-- |
| `SECRET_KEY` | none, required | Signs login sessions |
| `DB_PASSWORD` | none, required | PostgreSQL password |
| `DB_HOST` | `127.0.0.1` | Database host. Compose sets it to `db`. |
| `DB_PORT` | `5432` | Database port |
| `DB_NAME` | `inventory_db` | Database name |
| `DB_USER` | `inventory_admin` | Database user |
| `DB_POOL_MINCONN` | `1` | Fewest open connections per worker |
| `DB_POOL_MAXCONN` | `20` | Most open connections per worker |

### Running without Docker

You need Python 3.12 and PostgreSQL. Create the database and its user, copy `.env.example` to `.env` and fill it in. Then:

```bash
psql -h 127.0.0.1 -U inventory_admin -d inventory_db -f db/schema.sql
python -m venv venv
source venv/bin/activate        # Windows: venv\Scripts\activate
pip install -r Web/requirements.txt
cd Web
python create_user.py admin
python app.py
```

`python app.py` is the development server. In production, run Gunicorn behind a reverse proxy with HTTPS:

```bash
gunicorn --workers 3 --bind 127.0.0.1:5000 wsgi:app
```

The app always serves its pages under `/inventory`.

## Usage

The interface is in Indonesian. The names in bold are its labels.

| To… | Do this |
| --- | --- |
| **Set up departments, categories, locations and suppliers** | Open **Pengaturan** (Settings). The codes of departments, categories and locations become part of the barcodes. |
| **Add an asset** | Open **Tambah Data** (Add data). Turn on **Auto TagID** to generate the barcode. |
| **Change or delete an asset** | Open **Edit Tabel** (Edit table). |
| **Print one label** | In **Lihat Tabel** (View table), click **Tampilkan QR** (Show QR), click a code, then **Cetak Code Ini** (Print this code). |
| **Print many labels** | In the table's side menu, choose **Cetak QR Massal** (Print QR in bulk) and enter the first and last row. |
| **Look up a device** | Scan its label with a phone camera. |

A label contains the address you used to open the table. Before you print, open the app at an address that phones can reach, not at `localhost`.

## Users and roles

| Action | Admin | User | Guest |
| :-- | :-: | :-: | :-: |
| View the dashboard and asset table | Yes | Yes | Yes |
| Add or edit locations and suppliers | Yes | Yes | No |
| Add, edit or delete assets | Yes | No | No |
| Delete locations and suppliers | Yes | No | No |
| Manage departments, categories and statuses | Yes | No | No |
| Manage users | Yes | No | No |

`create_user.py` creates a user, or resets the password and role of an existing one:

```bash
docker compose exec web python create_user.py NAME user
```

The **Login sebagai Guest** (Log in as guest) button needs no password. It only works if an account with the `guest` role exists, so leave that role unused if visitors should not see your assets.

## Development

### Tests

With the containers running:

```bash
docker compose exec web python -m unittest -v
```

The tests cover login, password reset, the limits of the guest role and barcode endings. They add temporary users to the connected database and remove them afterwards.

### Project layout

| Path | Contents |
| :-- | :-- |
| `Web/` | Flask app: routes, templates, static files |
| `db/schema.sql` | Tables and the four asset statuses |
| `db/demo.sql` | Optional made-up data |
| `docs/screenshots/` | Pictures in this README |

<details>
<summary>Database diagram</summary>

```mermaid
erDiagram
    departments ||--o{ categories : groups
    departments |o--o{ assets : owns
    categories |o--o{ assets : classifies
    locations |o--o{ assets : holds
    suppliers |o--o{ assets : supplied
    asset_status |o--o{ assets : describes

    assets {
        int asset_id PK
        varchar barcode UK
        varchar product_name
        varchar serial_number
        int department_id FK
        int category_id
        int location_id FK
        int status_id
        int supplier_id FK
        date purchase_date
        numeric purchase_cost
        int age_asset
        int qty
    }
    departments {
        int department_id PK
        varchar name UK
        varchar code UK
    }
    categories {
        int category_id PK
        int department_id FK
        varchar name
        varchar code UK
    }
    locations {
        int location_id PK
        varchar name
        varchar code UK
    }
    suppliers {
        int supplier_id PK
        varchar company_name
        varchar contact_person
        varchar phone
    }
    asset_status {
        int status_id PK
        varchar status_name UK
    }
```

The diagram leaves out some columns of `assets` and `asset_status`, and the `users` table, which has no relations. `category_id` and `status_id` are linked by the app, without a foreign key in the database. The full definition is in [`db/schema.sql`](db/schema.sql).

</details>

<details>
<summary>Page flow</summary>

```mermaid
flowchart TD
    login[Login] --> dashboard[Dashboard]
    dashboard --> table[Asset table]
    dashboard --> add["Add form<br/>(admin, user)"]
    dashboard --> edit["Edit table<br/>(admin)"]
    dashboard --> settings["Settings<br/>(admin, user)"]
    table --> labels[Print QR labels]
    labels -.->|label scanned with a phone| scan["Scan page<br/>(no login)"]
```

</details>

## Notes

### Known limits

- The add form opens for the user role, but saving a new asset is limited to admins. A user is sent back to the dashboard and nothing is saved.
- The fonts and the QR code library are loaded from Google Fonts and cdnjs. Without internet access in the browser, no QR codes are drawn.

### Security notes

- **Scan pages are public.** Anyone who knows or guesses a barcode can open its page without logging in, and the page shows the serial number, purchase cost and supplier. Keep the app on an internal network if that matters to you.
- Forms have no CSRF tokens. Session cookies use `SameSite=Lax`, which blocks form posts from other sites in current browsers.
- There is no limit on login attempts.

Please report a security problem privately through [risenx.my.id](https://risenx.my.id), not in a public issue.

## Contributing

Issues and pull requests are welcome. Keep each pull request to one change, and run the tests first.

## License

No license has been chosen yet, so the usual copyright rules apply.

## Acknowledgements

- [Flask](https://flask.palletsprojects.com/), [Flask-Login](https://github.com/maxcountryman/flask-login), [psycopg2](https://www.psycopg.org/) and [Gunicorn](https://gunicorn.org/) for the server.
- [QRCode.js](https://github.com/davidshimjs/qrcodejs) for the QR codes.
- Fonts: Plus Jakarta Sans, Inter and JetBrains Mono.
