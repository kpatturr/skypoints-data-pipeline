# SkyPoints Data Pipeline

## Overview

SkyPoints is an airline loyalty data engineering project designed to process heterogeneous member profile datasets and semi-structured mileage redemption transactions.

The project aims to deliver a reliable, scalable and maintainable ETL pipeline with data validation, schema normalization, incremental processing and country-specific member management.

## Objectives

- Ingest member profiles from Australia, USA and India.
- Normalize heterogeneous source schemas.
- Validate and quarantine invalid records.
- Calculate member age and stale-member status.
- Maintain the latest member profile across countries.
- Flatten and process JSON redemption transactions.
- Provide automated testing and reproducible execution.

## Technology Stack

- Python
- Apache PySpark
- PostgreSQL
- SQL
- Pytest
- Git and GitHub

## Architecture

The solution follows a layered ETL architecture consisting of raw ingestion, staging transformations, canonical member management and country-specific target tables.

PySpark provides a distributed-ready transformation layer, while PostgreSQL provides persistent storage and transactional consistency.

## Scalability

The project is designed to run locally without paid cloud infrastructure while providing a path towards distributed processing and scalable storage in a production environment.

## Development Status

This project is under active development. Implementation, testing and documentation will be completed incrementally.