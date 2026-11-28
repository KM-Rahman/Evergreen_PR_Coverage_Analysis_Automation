# Evergreen PR Coverage Analysis & Automation

> Automating a quarterly PR coverage analysis and 45-slide management reporting workflow using Microsoft Excel and Power Query.

## Overview

This project demonstrates the automation of a quarterly Public Relations (PR) coverage analysis and reporting workflow. A process that previously involved 116 manual steps across data preparation, filtering, summaries, tables and charts was redesigned into a structured, refresh-led workflow requiring only six operating steps.

The solution integrates source data, standardizes data through Power Query, supports reusable analytical structures through PivotTables and PivotCharts, and prepares report-supporting outputs for a 45-slide quarterly management presentation.

### Key Results

| Metric | Before | After |
|---|---:|---:|
| Operating steps | 116 manual steps | 6 operating steps |
| Average processing time | ~3.3 hours | ~2 minutes |
| Processing-time reduction | — | 98.98% |

---

## Business Problem

The quarterly PR coverage reporting process required repeated manual work to prepare multiple datasets, apply filters, standardize fields, calculate reporting metrics, construct summaries, prepare charts and assemble presentation-ready outputs.

The workflow involved:

- Combining Print/Online and TV coverage data.
- Preparing competitor coverage data separately.
- Repeated data filtering, value replacement, column renaming and formatting.
- Creating analytical summaries and chart-supporting tables.
- Retrieving campaign and content details for information cards.
- Preparing a structured 45-slide quarterly reporting presentation.

The repetitive nature of these tasks made the reporting process time-consuming.

## Solution

An Excel-based reporting automation workflow was developed using Power Query, PivotTables, PivotCharts, slicers and supporting formulas.

The workbook separates source inputs, transformed datasets and analytical outputs, allowing the data preparation and reporting-supporting structures to be reused.

### Workflow Architecture

| Layer | Components |
|---|---|
| Source Layer | Print/Online, TV and competitor datasets |
| Transformation Layer | Power Query cleaning, standardization, integration, mapping and derived fields |
| Reporting Layer | Combined datasets, PivotTables, PivotCharts, Data Summary and Graphs |

## Data Sources

The portfolio demonstration uses dummy/synthetic data.

| Source | Records | Purpose |
|---|---:|---|
| Print / Online | 989 | News coverage from print and online media |
| TV | 55 | Television coverage and broadcast details |
| Competitor Print / Online | 3,322 | Competitor coverage benchmarking |
| Competitor TV | 210 | Competitor television coverage |

The primary combined Evergreen dataset contains 1,044 records from Print/Online and TV inputs. Competitor datasets are maintained separately for competitive analysis.

## Data Transformation

Power Query was used to automate recurring data preparation tasks.

Key transformation activities include:

- Appending Print/Online and TV records into a combined dataset.
- Processing competitor Print/Online and TV datasets through separate queries.
- Standardizing data fields and column names.
- Filling missing TV media-type values.
- Trimming publication-place text.
- Mapping districts to divisions.
- Calculating PR Value in million BDT.
- Deriving Digital classification based on the project rule.
- Creating fields such as Exclusiveness, Is_Special, Coverage Type and Contents.
- Standardizing competitor names through a Custom Company field.

## Analytical Reporting

The workbook supports reusable analysis across multiple reporting dimensions.

### Reporting Areas

- Media type
- Tonality
- PR type
- Coverage type
- Core pillars and sub-core pillars
- Regional distribution
- Campaign analysis
- Push PR content
- Special coverage
- Competitor benchmarking

### Excel Features Used

| Feature | Application |
|---|---|
| Power Query | Data integration, cleaning, standardization and derived fields |
| PivotTables | Reusable analytical summaries |
| Slicers | Interactive filtering |
| Excel Formulas | Formula-driven information cards and content retrieval |
| PivotCharts | Chart-based analytical reporting |
| Excel Charts | Presentation-supporting visualization |

Formula-based information retrieval includes `INDEX/MATCH`, `CLEAN` and `TRIM`.

## Reporting Output

The analytical workbook supports a structured 45-slide quarterly PowerPoint report covering:

- Quarterly recap
- PR coverage breakdown
- PR type analysis
- Monthly trends
- Coverage type
- Core and sub-core pillars
- Regional distribution
- Campaign analysis
- Push PR content
- Media ranking
- Competitive landscape

## Business Impact

The automation was tested using three datasets.

| Dataset Rows | Manual Time | Automated Time | Reduction |
|---:|---:|---:|---:|
| 4,215 | 3.12 hours | 1.72 minutes | 99.08% |
| 5,120 | 3.55 hours | 2.38 minutes | 98.88% |
| 4,577 | 3.23 hours | 1.95 minutes | 98.99% |

### Average Performance

| Metric | Result |
|---|---:|
| Average manual processing time | 198 minutes |
| Average automated processing time | 2.02 minutes |
| Combined time reduction | 98.98% |

The documented workflow significantly reduced repeated data preparation and report-supporting tasks, making quarterly analysis more efficient and repeatable.

## How the Automated Workflow Runs

The reporting workflow follows six operating steps:

1. Paste the Print/Online source data into the designated worksheet.
2. Paste the TV source data into the designated worksheet.
3. Paste competitor Print/Online data into the first competitor data area.
4. Paste competitor TV data into the adjacent competitor data area, leaving the specified spacer column.
5. Refresh the workbook to update the PivotTables.
6. Refresh again to update the charts and complete the report-supporting outputs.

## Repository Structure

```text
Evergreen_PR_Coverage_Analysis_Automation/
│
├── documentation/
│   └── Evergreen_PR_Coverage_Analysis_Formula_Reference.docx
│
├── power-query/
│   ├── combined.m
│   ├── competitors-combined.m
│   ├── competitors-print-online-trans.m
│   ├── competitors-tv-trans.m
│   ├── print-online-transformed.m
│   └── tv-transformed.m
│
├── screenshots/
│   ├── Evergreen_Competitors_Print_Online_Input.png
│   ├── Evergreen_Competitors_TV_Input.png
│   ├── Evergreen_Data_Summary.png
│   ├── Evergreen_Graphs_Sheet.png
│   ├── Evergreen_Print_Online_Input.png
│   └── Evergreen_TV_Input.png
│
└── Evergreen Automated (Quarterly).xlsx
