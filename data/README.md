# Data

## Source

Airline Passenger Satisfaction dataset, published on Kaggle by TJ Klein.

[Dataset on Kaggle](https://www.kaggle.com/datasets/teejmahal20/airline-passenger-satisfaction)

The dataset contains passenger characteristics, travel information, service ratings, flight delays, and overall satisfaction.

## License

Listed on Kaggle as "Other (specified in description)". Clear reuse terms are not provided.

The original CSV files are not included in this repository. They can be downloaded from the source link above.

## Size

- train.csv: 103,904 rows, used for the analysis.
- test.csv: 25,976 rows, not used in the main analysis.

## Relevant Columns

| Column | Description |
|---|---|
| Column1 | Sequential row index. Not used in analysis. |
| id | Passenger record identifier. |
| Customer Type | Customer loyalty category. |
| Type of Travel | Business or personal travel. |
| Class | Travel class (Business, Eco, Eco Plus). |
| Inflight wifi service | Passenger rating of inflight Wi-Fi. |
| Ease of Online booking | Passenger rating of online booking. |
| Online boarding | Passenger rating of online boarding. |
| Seat comfort | Passenger rating of seat comfort. |
| Inflight entertainment | Passenger rating of inflight entertainment. |
| Departure Delay in Minutes | Departure delay duration in minutes. |
| Arrival Delay in Minutes | Arrival delay duration in minutes. |
| satisfaction | Overall passenger satisfaction category. |

Additional columns include other service ratings, passenger demographics, and flight information.

## Data Processing

- The train dataset was imported into SQLite using DBeaver.
- Column1 was excluded from the analysis because it is a sequential index.
- Service ratings of 0 were treated as Not Applicable and excluded from average rating calculations.
- The 310 missing arrival delay values were excluded only from analyses requiring arrival delay information.
- Missing arrival delays were not replaced with zero.
- No predictive modeling or imputation was performed.

The analysis is descriptive and does not establish causal relationships.
