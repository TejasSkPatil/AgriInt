# Datasets

Directory layout for dataset lifecycle management:
- `raw/`: Immutable source data (gitignored / DVC-tracked)
- `interim/`: Intermediate cleaned/transformed data
- `processed/`: Final model-ready datasets
- `external/`: Third-party reference datasets (weather, soil surveys, mandi prices)
- `schemas/`: Data validation schemas
- `synthetic/`: Generated synthetic datasets for testing and augmentation
- `metadata/`: Provenance, licensing, and data cards
