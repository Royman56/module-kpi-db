# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]
-

## [1.0.0] - 2025-07-17

### Added

- Entity Relationship Diagram in README for better database schema visualization
- Comprehensive README documentation for KPI Monitoring Database Component
- Configuration ID (`config_id`) field to KPI table for Plausible CE integration
- Enhanced KPI configuration management
- `path` field to `ftpserver` table for configurable export paths
- Enhanced FTP server configuration options
- New database tables for enhanced KPI management
- Additional schema modifications for better data organization
- Initial database schema for KPI monitoring
- PostgreSQL 17 Docker container setup
- Basic table structure for data sources and KPI management
- Docker configuration with automatic database initialization
- SQL scripts for table creation and sample data

### Changed

- Simplified README by removing contributing guidelines for better clarity
- Updated default site ID configuration
- Improved KPI-to-configuration relationship structure
- Major database schema refactoring for improved structure and relationships
- Updated sample data to match new schema
- Updated FTP server data structure to support custom paths
- Database structure improvements and optimizations
- Streamlined Docker image build and push process in GitLab CI
- Updated GitLab CI configuration to use security templates and enhanced Docker workflow

### Fixed

- Corrected PostgreSQL image name in GitLab CI configuration

### Removed

- Removed redundant Trivy scanning configuration for PostgreSQL image in GitLab CI
