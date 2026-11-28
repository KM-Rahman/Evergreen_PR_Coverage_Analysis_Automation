# Evergreen PR Coverage Analysis & Automation

An Excel-based reporting automation system designed to streamline a quarterly PR coverage analysis and 45-slide management reporting workflow using Microsoft Excel, Power Query, PivotTables and PivotCharts.

## Project Overview

This project transforms a repetitive quarterly PR coverage reporting process into a structured, refresh-driven Excel workflow.

The original process involved 116 manual steps across data preparation, filtering, summaries, tables, charts and report-supporting activities. The redesigned solution consolidates source data processing, analytical summaries and reporting-supporting outputs into a single Excel workbook.

The system integrates Print/Online and TV coverage data, maintains separate competitor data processing workflows, standardizes data through Power Query and supports reusable analytical structures for a quarterly management presentation.

## Project Objectives

- Reduce repetitive manual work in quarterly PR coverage analysis.
- Consolidate Print/Online and TV coverage into a standardized analytical dataset.
- Automate recurring data preparation and transformation tasks using Power Query.
- Maintain separate processing workflows for competitor coverage data.
- Develop reusable PivotTable and chart-supporting analytical structures.
- Simplify the preparation of report-supporting outputs for a 45-slide presentation.
- Measure the efficiency improvement achieved through automation.

## Solution Architecture

The solution consists of three principal layers:

### 1. Source Layer

Four source inputs are maintained within designated workbook areas:

- Print/Online coverage data.
- TV coverage data.
- Competitor Print/Online data.
- Competitor TV data.

The portfolio demonstration uses dummy/synthetic source records.

### 2. Transformation Layer

Power Query handles data integration, cleaning, standardization, mapping and derived-field preparation.

Print/Online and TV records are appended into a combined dataset, while competitor Print/Online and TV inputs are processed through separate queries.

### 3. Reporting Layer

The transformed datasets support PivotTables, PivotCharts, Excel charts, analytical summaries and formula-driven information cards used in the quarterly reporting workflow.

## Automation Workflow

The workbook provides a six-step operating workflow:

1. Place the Print/Online source data into the designated worksheet.
2. Place the TV source data into the designated worksheet.
3. Place competitor Print/Online data into the designated competitor data area.
4. Place competitor TV data into the adjacent competitor data area, leaving the specified spacer column.
5. Refresh the workbook to update the PivotTables.
6. Refresh again to update the charts and complete the report-supporting outputs.

The workbook incorporates standardized transformations, reusable PivotTable layouts, slicer-based filtering and formula-driven information retrieval to simplify the reporting process.

## Technology Stack

- **Microsoft Excel** — Integrated analytical workbook and reporting environment.
- **Power Query (M)** — Data integration, cleaning, standardization, mapping and derived-field preparation.
- **PivotTables** — Reusable analytical summaries across reporting dimensions.
- **Slicers** — Interactive filtering of analytical outputs.
- **Excel Formulas** — Formula-driven information cards and data retrieval using INDEX/MATCH, CLEAN and TRIM.
- **PivotCharts & Excel Charts** — Visualization and report-supporting analytical outputs.
- **Microsoft PowerPoint** — Quarterly management reporting presentation.

## Performance Results

The automation was evaluated across three documented file-processing tests.

| Test | Rows Processed | Manual Processing | Automated Processing | Time Reduction |
|---|---:|---:|---:|---:|
| Test 1 | 4,215 | 3.12 hours | 1.72 minutes | 99.08% |
| Test 2 | 5,120 | 3.55 hours | 2.38 minutes | 98.88% |
| Test 3 | 4,577 | 3.23 hours | 1.95 minutes | 98.99% |

### Combined Results

| Metric | Result |
|---|---:|
| Average manual processing time | 198 minutes |
| Average automated processing time | 2.02 minutes |
| Combined processing-time reduction | 98.98% |

The combined reduction compares the total recorded manual processing time against the total automated processing time across the three tests.

## Repository Structure

```text
Evergreen_PR_Coverage_Analysis_Automation/
│
├── Evergreen Automated (Quarterly).xlsx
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
└── README.md


```

### Repository Contents

- **Evergreen Automated (Quarterly).xlsx** — The integrated Excel reporting automation workbook.
- **documentation/** — Formula reference documentation for the workbook.
- **power-query/** — Power Query M scripts for data transformation and processing.
- **screenshots/** — Visual documentation of source inputs and analytical workbook sheets.
- **README.md** — Project documentation.

## Output Preview

The screenshots below demonstrate the workbook's source-data structure and analytical reporting sheets.

### 1. Print / Online Input

The source-data worksheet for print and online news coverage.

![Print Online Input](screenshots/Evergreen_Print_Online_Input.png)

### 2. TV Input

The source-data worksheet for television coverage and broadcast details.

![TV Input](screenshots/Evergreen_TV_Input.png)

### 3. Competitor Print / Online Input

The designated input area for competitor print and online coverage data.

![Competitor Print Online Input](screenshots/Evergreen_Competitors_Print_Online_Input.png)

### 4. Competitor TV Input

The designated input area for competitor television coverage data.

![Competitor TV Input](screenshots/Evergreen_Competitors_TV_Input.png)

### 5. Graphs Sheet

The workbook's chart-supporting analytical sheet containing PivotTable-backed analysis and chart source structures.

![Graphs Sheet](screenshots/Evergreen_Graphs_Sheet.png)

### 6. Data Summary

The workbook's structured summary sheet containing reporting tables, recap metrics and supporting analytical blocks.

![Data Summary](screenshots/Evergreen_Data_Summary.png)

## Confidentiality Note

This repository is intended for portfolio demonstration purposes.

The case study uses dummy/synthetic source records and report examples. The documented timing observations are reproduced from the project note.

The project demonstrates the workflow design, transformation approach, analytical reporting structure and measured performance improvements without exposing confidential source material.

---

**Project by Kazi Mahfujur Rahman**  
Data Analyst | Reporting & BI | Workflow Automation
