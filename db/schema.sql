CREATE TABLE asset_status (
    status_id   SERIAL PRIMARY KEY,
    status_name VARCHAR(50) NOT NULL UNIQUE,
    description TEXT
);

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    code VARCHAR(50) UNIQUE
);

CREATE TABLE categories (
    category_id   SERIAL PRIMARY KEY,
    name          VARCHAR(100) NOT NULL,
    department_id INTEGER NOT NULL REFERENCES departments ON DELETE CASCADE,
    code          VARCHAR(50) UNIQUE
);
CREATE INDEX idx_department_id ON categories (department_id);

CREATE TABLE locations (
    location_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    code VARCHAR(50) UNIQUE
);

CREATE TABLE suppliers (
    supplier_id    SERIAL PRIMARY KEY,
    company_name   VARCHAR(150) NOT NULL,
    contact_person VARCHAR(100),
    phone          VARCHAR(20)
);

CREATE TABLE users (
    id           SERIAL PRIMARY KEY,
    username     VARCHAR(50) NOT NULL UNIQUE,
    password     VARCHAR(255) NOT NULL,
    nama_lengkap VARCHAR(100),
    role         VARCHAR(20) DEFAULT 'user'
);

CREATE TABLE assets (
    asset_id      SERIAL PRIMARY KEY,
    barcode       VARCHAR(50) UNIQUE,
    product_name  VARCHAR(200) NOT NULL,
    model         VARCHAR(100),
    manufacturer  VARCHAR(100),
    category_id   INTEGER,
    location_id   INTEGER REFERENCES locations ON DELETE SET NULL,
    status_id     INTEGER,
    supplier_id   INTEGER REFERENCES suppliers,
    image_path    TEXT,
    serial_number VARCHAR(100),
    purchase_date DATE,
    purchase_cost NUMERIC(15,2),
    keterangan    TEXT,
    created_at    TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    warranty_info VARCHAR,
    department_id INTEGER REFERENCES departments ON DELETE CASCADE,
    qty           INTEGER,
    age_asset     INTEGER
);

-- The app uses status 1 when an asset is saved without a status.
INSERT INTO asset_status (status_name) VALUES ('Available'), ('In Use'), ('Broken'), ('Services');
