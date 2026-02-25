# API Daerah Indonesia (Rails)

API wilayah Indonesia berbasis Ruby on Rails (API-only), meliputi:
- Provinsi
- Kabupaten/Kota
- Kecamatan
- Kelurahan/Desa

Sumber data: [`laravolt/indonesia`](https://github.com/laravolt/indonesia) (CSV resmi package Laravolt).

## Stack
- Ruby `4.0.1` (dikunci via `mise` lokal project)
- Rails `8.1.2`
- SQLite (development)
- Swagger UI (OpenAPI YAML)

## Environment terisolasi (mise)
Konfigurasi `mise` untuk project ini ada di [`mise.toml`](./mise.toml) dan mengatur:
- runtime Ruby lokal project
- `GEM_HOME` lokal (`.gem`)
- bundler path lokal (`vendor/bundle`)

Jadi dependency project tidak tercampur dengan global environment.

## Setup
1. Install runtime:
```bash
mise install
```

2. Install gems:
```bash
mise exec --no-prepare ruby@4.0.1 -- bundle install
```

3. Buat database + migrasi:
```bash
mise exec --no-prepare ruby@4.0.1 -- bin/rails db:create db:migrate
```

4. Import data Laravolt:
```bash
mise exec --no-prepare ruby@4.0.1 -- bin/rails regions:import_laravolt
```

5. Jalankan server:
```bash
mise exec --no-prepare ruby@4.0.1 -- bin/rails server
```

## Swagger / Dokumentasi API
- Swagger UI: `http://localhost:3000/api-docs`
- OpenAPI file: `http://localhost:3000/openapi.yaml`

## Endpoint API
- `GET /api/provinces`
- `GET /api/provinces/:code`
- `GET /api/cities?province_code=11`
- `GET /api/provinces/:province_code/cities`
- `GET /api/districts?city_code=1101`
- `GET /api/cities/:city_code/districts`
- `GET /api/villages?district_code=110101`
- `GET /api/districts/:district_code/villages`

Semua endpoint list mendukung query:
- `page` (default `1`)
- `per_page` (default `100`, max `1000`)
