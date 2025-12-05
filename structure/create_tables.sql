CREATE TABLE data_source (
    id SERIAL PRIMARY KEY,
    api_token VARCHAR(255) NOT NULL,
    api_url TEXT NOT NULL,
    id_web INTEGER
);

CREATE TABLE data_output (
    id SERIAL PRIMARY KEY,
    extension VARCHAR(50) NOT NULL,
    id_data_source INTEGER NOT NULL,
    CONSTRAINT fk_data_source FOREIGN KEY (id_data_source) REFERENCES data_source(id) ON DELETE CASCADE
);

CREATE TABLE ftpserver (
    id SERIAL PRIMARY KEY,
    password TEXT NOT NULL,
    port INTEGER NOT NULL,
    url TEXT NOT NULL,
    username VARCHAR(100) NOT NULL,
    path VARCHAR(255) NOT NULL,
    id_data_source INTEGER NOT NULL,
    CONSTRAINT fk_ftp_data_source FOREIGN KEY (id_data_source) REFERENCES data_source(id) ON DELETE CASCADE
);

CREATE TABLE category (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    status BOOLEAN NOT NULL
);

CREATE TABLE plausible_metric_config (
    id SERIAL PRIMARY KEY,
    site_id VARCHAR(255) NOT NULL,
    date_range VARCHAR(50) NOT NULL DEFAULT '30d'
);

CREATE TABLE plausible_dimensions (
    id SERIAL PRIMARY KEY,
    config_id INT NOT NULL,
    dimension VARCHAR(255) NOT NULL,
    FOREIGN KEY (config_id) REFERENCES plausible_metric_config(id) ON DELETE CASCADE
);

CREATE TABLE kpi (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    status BOOLEAN NOT NULL,
    category_id INTEGER NOT NULL,
    config_id INTEGER NOT NULL,
    CONSTRAINT fk_kpi_category FOREIGN KEY (category_id) REFERENCES category(id) ON DELETE CASCADE,
    CONSTRAINT fk_kpi_config FOREIGN KEY (config_id) REFERENCES plausible_metric_config(id) ON DELETE CASCADE
);

CREATE TABLE kpi_metrics (
    kpi_id INTEGER NOT NULL,
    metric VARCHAR(255) NOT NULL,
    PRIMARY KEY (kpi_id, metric),
    FOREIGN KEY (kpi_id) REFERENCES kpi(id) ON DELETE CASCADE
);
