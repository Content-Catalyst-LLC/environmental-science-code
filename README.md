# Environmental Science Code

Open computational repository for the Environmental Science knowledge series.

This repository supports article-level environmental science workflows across environmental monitoring, exposure-pathway screening, contaminant transport, air-quality analysis, water-quality analysis, ecological indicators, environmental justice mapping, GIS, remote sensing, environmental risk modeling, sample metadata, and reproducible environmental research.

## Repository Structure

- `articles/` — article-level folders with code, data, notebooks, documentation, and outputs
- `shared/schemas/` — SQL schemas and reusable data structures
- `shared/governance/` — provenance, data-quality, ethics, and reproducibility notes
- `shared/tests/` — lightweight tests for reusable scripts
- `shared/workflows/` — reusable workflow notes and templates
- `shared/tools/` — optional Rust, Go, and C utilities for validation, services, or monitoring examples

## Language Strategy

Core:
- Python for environmental monitoring pipelines, exposure screening, geospatial workflows, automation, simulation, and machine learning
- R for environmental statistics, trend analysis, air-quality and water-quality summaries, uncertainty, and reproducible reporting
- SQL for station metadata, sample tracking, contaminant records, monitoring logs, and provenance
- Notebooks for transparent, executable explanation

Selective advanced use:
- Julia for environmental systems modeling, differential equations, contaminant diffusion, hydrology, and ecosystem simulation
- C++ and Fortran for performance-aware numerical examples and legacy/HPC-style modeling patterns
- Rust for safe command-line validation tools
- Go for lightweight data services and monitoring APIs
- C for low-level environmental sensing examples when useful

## License

MIT License.
