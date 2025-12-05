# KPI Monitoring Database Component

A PostgreSQL database component designed to store and manage Key Performance Indicators (KPIs) from Plausible CE analytics platform.

## Overview

This component provides a robust database schema for managing KPIs with integration to Plausible CE, a privacy-focused web analytics platform. It supports multiple data sources, configurable metrics, and flexible output formats.

## Database Schema

### Entity Relationship Diagram

```mermaid
erDiagram
    data_source {
        int id PK
        varchar api_token
        text api_url
        int id_web
    }

    data_output {
        int id PK
        varchar extension
        int id_data_source FK
    }

    ftpserver {
        int id PK
        text password
        int port
        text url
        varchar username
        varchar path
        int id_data_source FK
    }

    category {
        int id PK
        varchar name
        boolean status
    }

    plausible_metric_config {
        int id PK
        varchar site_id
        varchar date_range
    }

    plausible_dimensions {
        int id PK
        int config_id FK
        varchar dimension
    }

    kpi {
        int id PK
        varchar name
        boolean status
        int category_id FK
        int config_id FK
    }

    kpi_metrics {
        int kpi_id FK
        varchar metric
    }

    %% Relationships
    data_source ||--o{ data_output : "has"
    data_source ||--o{ ftpserver : "has"
    category ||--o{ kpi : "contains"
    plausible_metric_config ||--o{ kpi : "configures"
    plausible_metric_config ||--o{ plausible_dimensions : "has"
    kpi ||--o{ kpi_metrics : "includes"
```

### Core Tables

#### `data_source`

Manages API connections and data sources:

- `api_token`: Authentication token for API access
- `api_url`: API endpoint URL
- `id_web`: Website identifier

#### `plausible_metric_config`

Configuration for Plausible CE metrics:

- `site_id`: Plausible site identifier (e.g., 'your-site-id.com')
- `date_range`: Time period for metrics ('day', '30d', etc.)

#### `category`

KPI categories for organization:

- `name`: Category name (e.g., 'Number of accesses', 'Conversion Rate')
- `status`: Active/inactive status

#### `kpi`

Main KPI definitions:

- `name`: KPI name
- `status`: Active/inactive status
- `category_id`: Reference to category
- `config_id`: Reference to Plausible configuration

#### `kpi_metrics`

Metrics associated with each KPI:

- `kpi_id`: Reference to KPI
- `metric`: Metric type (pageviews, visitors, bounce_rate, etc.)

#### `plausible_dimensions`

Dimensions for data filtering and grouping:

- `config_id`: Reference to configuration
- `dimension`: Dimension type (visit:device, time:hour, event:goal, etc.)

### Supporting Tables

- `data_output`: Export format configuration
- `ftpserver`: FTP server configuration for data export

## Docker Setup

The component uses PostgreSQL 17 with automatic initialization:

```dockerfile
FROM registry.gitlab.com/sixbell/automation/mirror-docker/postgres:17
COPY structure/*.sql /docker-entrypoint-initdb.d/
RUN chmod 755 /docker-entrypoint-initdb.d/*.sql
```

## KPI Categories

### Available Categories

1. **Number of accesses** - Track page views and access patterns
2. **Visits per user** - Monitor user engagement patterns
3. **Simultaneous Accesses** - Real-time access monitoring
4. **Duration of stay** - Session duration metrics
5. **Conversion Rate** - Goal completion tracking
6. **Bounce Rate** - Single-page session analysis
7. **Device Type** - Device-based analytics

### Sample KPIs

- Number of accesses per hour
- Number of successful/failed accesses per hour
- Visits per user
- Simultaneous accesses
- Duration of stay per view/portal
- Conversion rate
- Bounce rate
- Device type analytics

## Plausible CE Integration

### Supported Metrics

- `pageviews`: Total page views
- `visitors`: Unique visitors
- `visits`: Total visits
- `visit_duration`: Session duration
- `conversion_rate`: Goal conversion rates
- `bounce_rate`: Bounce rate percentage

### Supported Dimensions

- `visit:device`: Device type breakdown
- `time:hour`: Hourly time series data
- `event:goal`: Goal-based events
- `event:page`: Page-specific events

## Getting Started

### 1. Build Docker Image

```bash
docker build -t kpi-monitoring-db .
```

### 2. Run Container

```bash
docker run -d \
  --name kpi-db \
  -e POSTGRES_DB=kpi_monitoring \
  -e POSTGRES_USER=your_user \
  -e POSTGRES_PASSWORD=your_password \
  -p 5432:5432 \
  kpi-monitoring-db
```

### 3. Configure Plausible Integration

Update the `plausible_metric_config` table with your site information:

```sql
UPDATE plausible_metric_config
SET site_id = 'your-actual-site-id.com'
WHERE site_id = 'your-site-id.com';
```

### 4. Configure Data Sources

Update the `data_source` table with your API credentials:

```sql
UPDATE data_source
SET api_token = 'your_plausible_api_token',
    api_url = 'https://plausible.io/api/v1/stats'
WHERE id = 1;
```

## Configuration

### Environment Variables

- `POSTGRES_DB`: Database name
- `POSTGRES_USER`: Database user
- `POSTGRES_PASSWORD`: Database password

### API Configuration

Ensure your Plausible CE instance is configured with:

- Valid API tokens
- Proper site IDs
- Enabled stats API

## Data Export

The system supports CSV export via FTP. Configure the `ftpserver` table with your FTP credentials:

```sql
UPDATE ftpserver
SET url = 'ftp://your-ftp-server.com',
    username = 'your_username',
    password = 'your_password',
    path = '/path/to/export'
WHERE id = 1;
```

## Monitoring and Maintenance

### Health Checks

Monitor database health and KPI processing status through the `status` fields in various tables

## Security Considerations

- Store API tokens securely
- Use environment variables for sensitive data
- Implement proper database access controls

## Support

For issues related to:

- Database schema: Check table constraints and relationships
- Plausible integration: Verify site IDs and API tokens
- Data export: Check FTP configuration and permissions
