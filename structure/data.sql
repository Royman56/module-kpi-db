-- Insertar datos en data_source
INSERT INTO data_source (api_token, api_url, id_web) VALUES
('token123', 'https://api.example.com', 1);

-- Insertar datos en data_output
INSERT INTO data_output (extension, id_data_source) VALUES
('.csv', 1);

-- Insertar datos en ftpserver
INSERT INTO ftpserver (password, port, url, username, id_data_source, path) VALUES
('pass123', 21, 'ftp://ftp.example.com', 'user1', 1, '/default/path');

-- Insertar categorías
INSERT INTO category (name, status) VALUES ('Number of accesses', TRUE);
INSERT INTO category (name, status) VALUES ('Visits per user', TRUE);
INSERT INTO category (name, status) VALUES ('Simultaneous Accesses', TRUE);
INSERT INTO category (name, status) VALUES ('Duration of stay', TRUE);
INSERT INTO category (name, status) VALUES ('Conversion Rate', FALSE);
INSERT INTO category (name, status) VALUES ('Bounce Rate', FALSE);
INSERT INTO category (name, status) VALUES ('Device Type', FALSE);

-- Inserción en plausible_metric_config
INSERT INTO plausible_metric_config (id, site_id, date_range) VALUES
(1, 'your-site-id.com', 'day'),
(2, 'your-site-id.com', 'day'),
(3, 'your-site-id.com', 'day'),
(4, 'your-site-id.com', 'day');

-- Insertar KPIs y relacionarlos con las categorías
INSERT INTO kpi (name, status, category_id, config_id) VALUES ('Number of accesses per hour', FALSE, (SELECT id FROM category WHERE name = 'Number of accesses'), 4);
INSERT INTO kpi (name, status, category_id, config_id) VALUES ('Number of accesses successful per hour', TRUE, (SELECT id FROM category WHERE name = 'Number of accesses'), 4);
INSERT INTO kpi (name, status, category_id, config_id) VALUES ('Number of accesses failed per hour', TRUE, (SELECT id FROM category WHERE name = 'Number of accesses'), 1);
INSERT INTO kpi (name, status, category_id, config_id) VALUES ('Visits per user', FALSE, (SELECT id FROM category WHERE name = 'Visits per user'), 1);
INSERT INTO kpi (name, status, category_id, config_id) VALUES ('Simultaneous accesses', TRUE, (SELECT id FROM category WHERE name = 'Simultaneous Accesses'), 1);
INSERT INTO kpi (name, status, category_id, config_id) VALUES ('Duration of stay per view', TRUE, (SELECT id FROM category WHERE name = 'Duration of stay'), 3);
INSERT INTO kpi (name, status, category_id, config_id) VALUES ('Duration of stay on the portal', TRUE, (SELECT id FROM category WHERE name = 'Duration of stay'), 1);
INSERT INTO kpi (name, status, category_id, config_id) VALUES ('Conversion rate', TRUE, (SELECT id FROM category WHERE name = 'Conversion Rate'), 2);
INSERT INTO kpi (name, status, category_id, config_id) VALUES ('Bounce rate', FALSE, (SELECT id FROM category WHERE name = 'Bounce Rate'), 1);
INSERT INTO kpi (name, status, category_id, config_id) VALUES ('Device type', TRUE, (SELECT id FROM category WHERE name = 'Device Type'), 1);

INSERT INTO kpi_metrics (kpi_id, metric) VALUES (1, 'pageviews');
INSERT INTO kpi_metrics (kpi_id, metric) VALUES (2, 'visitors');
INSERT INTO kpi_metrics (kpi_id, metric) VALUES (4, 'visits');
INSERT INTO kpi_metrics (kpi_id, metric) VALUES (5, 'visitors');
INSERT INTO kpi_metrics (kpi_id, metric) VALUES (6, 'visit_duration');
INSERT INTO kpi_metrics (kpi_id, metric) VALUES (7, 'visit_duration');
INSERT INTO kpi_metrics (kpi_id, metric) VALUES (8, 'conversion_rate');
INSERT INTO kpi_metrics (kpi_id, metric) VALUES (9, 'bounce_rate');

-- Inserción en plausible_dimensions
INSERT INTO plausible_dimensions (config_id, dimension) VALUES
(1, 'visit:device'),
(1, 'time:hour'),
(2, 'event:goal'),
(2, 'time:hour'),
(3, 'time:hour'),
(3, 'event:page'),
(4, 'time:hour');