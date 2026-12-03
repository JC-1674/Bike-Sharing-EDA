Bike Sharing Exploratory Data Analysis

Overview

This project explores daily bike-sharing rental data from Washington, D.C., covering 2011 and 2012. Using Python, Pandas, Matplotlib, and Seaborn, I performed exploratory data analysis (EDA) to investigate trends in bike rental demand and examine how factors such as seasonality, weather, and working days relate to rental activity.

The goal was to identify patterns in bike-sharing usage, practice data analysis and visualization, and communicate findings through a reproducible Jupyter Notebook.

Dataset

The project uses the Bike Sharing Dataset from the UCI Machine Learning Repository.

Source: Capital Bikeshare, Washington, D.C.

Time period: January 2011 – December 2012

Data used: Daily rental records (day.csv)

Observations: 731 daily records

Target variable: cnt, the total number of daily bike rentals

The dataset includes rental counts, date information, seasonal categories, weather conditions, and normalized weather measurements.

Tools and Technologies

Python

Pandas

NumPy

Matplotlib

Seaborn

Jupyter Notebook

Project Structure

Bike-Sharing-EDA/
│
├── data/
│   └── raw/
│       └── day.csv
│
├── 01_bike_sharing_eda.ipynb
├── README.md
├── requirements.txt
└── .gitignore

Analysis

The notebook covers the following areas:

Data Inspection and Preparation

Examined dataset dimensions, data types, and summary statistics.

Checked for missing values and duplicate records.

Converted the date column and extracted year, month, day, and day-of-week features.

Rental Demand Trends

Compared daily rental demand between 2011 and 2012.

Examined monthly and seasonal rental patterns.

Compared demand on working and non-working days.

User Behavior

Compared casual and registered users.

Investigated differences in user activity between working and non-working days.

Weather and Rental Demand

Examined rental activity across weather conditions.

Explored relationships between temperature, humidity, wind speed, and rental counts.

Correlation and Distribution

Created a correlation matrix to examine relationships between numerical variables.

Visualized the distribution of daily rental counts using a histogram and boxplot.

Key Findings

Growth in demand: Average daily rentals increased from approximately 3,406 in 2011 to 5,600 in 2012, an increase of about 64.4%.

Seasonality: Summer had the highest average daily rental count (approximately 5,644), while winter had the lowest (approximately 2,604).

Working days: Average rentals were slightly higher on working days (approximately 4,585) than on non-working days (approximately 4,330).

User behavior: Registered users accounted for a larger share of rentals on working days, while casual rentals were substantially higher on non-working days.

Weather: Average rentals were higher under clear or partly cloudy conditions than under misty or cloudy conditions. Days with light rain or snow had considerably lower average rentals.

Temperature: Temperature had a moderate positive correlation with total rentals (approximately 0.63).

Other weather variables: Humidity and wind speed had relatively weak negative correlations with total rentals.

These findings describe associations and patterns in the dataset; they do not establish that any individual factor caused changes in rental demand.

This project also ran a regression analysis on the data in R and found that the variables that best predicted the number of bike rentals per day were temperature, humidity, wind speed, season, weather, whether it was a working day or weekend/holiday, and the year.

How to Run

Clone or download this repository.

Make sure day.csv is located in data.

Create and activate a virtual environment:

python -m venv .venv
.\.venv\Scripts\Activate.ps1

Install the required packages:

python -m pip install -r requirements.txt

Launch Jupyter Notebook:

jupyter notebook

Open bike_sharing_eda.ipynb and run the cells from top to bottom.

Data Source and Acknowledgment

Fanaee-T, H. (2013). Bike Sharing [Dataset]. UCI Machine Learning Repository. https://doi.org/10.24432/C5W894.

The dataset is licensed under the Creative Commons Attribution 4.0 International (CC BY 4.0) license.
