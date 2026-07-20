# Data Warehouse Analytics Project

This project focuses on implementing a data warehouse for student performance analysis, including ETL processes, dimensional modeling, and data visualization.

## Project Overview

This repository contains SQL scripts, ERD diagrams, and Python visualization code for a comprehensive student performance data warehouse. The project demonstrates key data warehousing concepts including dimensional table loading, fact table operations, temporal database implementation, and analytical visualizations.

## Project Structure

```
├── DatawarehouseERD.drawio                    # Main ERD diagram for the data warehouse
├── Philimon_siwale_22103889_DataWarehouseLab_1/
│   ├── Task2/                                 # Data schema and dimensional table loading
│   │   ├── DataSchema.jpg
│   │   ├── DatawarehouseERD.png
│   │   ├── LoadingInto_DimensionalTables.sql
│   │   ├── StudentDW_Query.sql
│   │   └── factTableDataLoading.sql
│   ├── Task4/                                 # Additional SQL operations
│   │   └── Task4.sql
│   └── Task5/                                 # Data visualization code and outputs
│       ├── Code_used_to_visualize/            # Python scripts for visualization
│       │   ├── AverageBarChartQ4.py
│       │   ├── DatabaseConnection.py
│       │   ├── Histologram_Visual.py
│       │   ├── LineChartQ7.py
│       │   ├── Question2_Visual.py
│       │   ├── ScartarPlotQ3.py
│       │   └── Student_visualExample.py
│       ├── Visualization.sql
│       └── Visualization/                     # Generated charts and graphs
│           ├── GradeDistributionQ1.jpeg
│           ├── LineChart.jpeg
│           ├── Q2StudentLearning.jpeg
│           ├── Question4average.jpeg
│           ├── Question6_Feedback.jpeg
│           ├── ScatterplotQ3.png
│           └── TASK 5 Data Visualization.pdf
├── SQLQuery2.sql                              # Student performance fact table queries
├── SQLQuery3.sql                              # Additional queries
├── SQLQuery4.sql                              # Additional queries
├── SQLQuery5.sql                              # Additional queries
├── SQLQuery7.sql                              # Additional queries
├── TemploralDB.sql                            # Temporal database implementation
└── Visualization/                             # Additional visualization outputs
    ├── GradeDistributionQ1.jpeg
    ├── LineChart.jpeg
    ├── Q2StudentLearning.jpeg
    ├── Question4average.jpeg
    ├── Question6_Feedback.jpeg
    ├── ScatterplotQ3.png
    └── TASK 4 Data Visualization.docx
```

## Key Features

### 1. Data Warehouse Design
- Entity Relationship Diagrams (ERD) for the student performance data warehouse
- Dimensional table schema design
- Fact table structure for student performance metrics

### 2. ETL Processes
- SQL scripts for loading dimensional tables
- Fact table data loading operations
- Data transformation and integration queries

### 3. Data Analysis Queries
- Student performance fact table creation and population
- Cross-table joins for comprehensive analysis
- Temporal database implementation for time-based analysis

### 4. Data Visualization
- Python scripts for generating various analytical charts
- Grade distribution analysis
- Student learning progress tracking
- Performance scatter plots
- Feedback analysis visualizations
- Line charts for trend analysis

## Database Components

### Tables
- **student_inf**: Student demographic and information table
- **interactions**: Student interaction tracking
- **results**: Academic results and performance data
- **engagement**: Student engagement metrics
- **student_performance**: Fact table combining all metrics

### Visualizations
- Grade Distribution (Q1)
- Student Learning Analysis (Q2)
- Performance Scatter Plots (Q3)
- Average Performance Bar Charts (Q4)
- Feedback Analysis (Q6)
- Trend Line Charts (Q7)

## Technologies Used

- **SQL**: Database queries and ETL operations
- **Python**: Data visualization scripts
- **Draw.io**: ERD diagram creation
- **Microsoft SQL Server**: Database platform

## Usage

### Running SQL Queries
Execute the SQL scripts in order:
1. Set up dimensional tables using `LoadingInto_DimensionalTables.sql`
2. Load fact table using `factTableDataLoading.sql`
3. Run analytical queries from `StudentDW_Query.sql`
4. Implement temporal database using `TemploralDB.sql`

### Generating Visualizations
1. Configure database connection in `DatabaseConnection.py`
2. Run individual visualization scripts based on analysis needs:
   - `AverageBarChartQ4.py` for average performance
   - `Question2_Visual.py` for learning analysis
   - `ScartarPlotQ3.py` for performance correlations
   - `LineChartQ7.py` for trend analysis

## Project Purpose

This data warehouse project was developed to:
- Demonstrate practical implementation of data warehousing concepts
- Provide analytical insights into student performance
- Showcase ETL processes and dimensional modeling
- Enable data-driven decision making through visualization
- Implement temporal database features for historical analysis

## Author
Philimon Siwale - Student ID: 22103889

## Course
IS 320 - Data Warehouse Assignment
