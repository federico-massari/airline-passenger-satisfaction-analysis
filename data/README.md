# Dataset

## Source

**Airline Passenger Satisfaction**, published on Kaggle by TJ Klein.

[Dataset on Kaggle](https://www.kaggle.com/datasets/teejmahal20/airline-passenger-satisfaction)

The dataset contains passenger characteristics, travel information, service ratings, flight delays, and overall satisfaction.

## License

Listed on Kaggle as **"Other (specified in description)"**. Explicit reuse terms are not clearly stated on the dataset page.

The original CSV files are not redistributed in this repository. They can be downloaded directly from the source linked above.

## Size

The dataset contains two files:

- `train.csv`: 103,904 records, used for the analysis.
- `test.csv`: 25,976 records, not used in the main analysis.

## Relevant Columns

| Column | Description |
|---|---|
| `Column1` | Sequential row index. Not used in the analysis. |
| `id` | Passenger record identifier. |
| `Customer Type` | Customer loyalty category (Loyal Customer or Disloyal Customer). |
| `Type of Travel` | Purpose of travel (Business Travel or Personal Travel). |
| `Class` | Travel class (Business, Eco or Eco Plus). |
| `Inflight wifi service` | Passenger rating of inflight Wi-Fi. |
| `Ease of Online booking` | Passenger rating of the online booking experience. |
| `Online boarding` | Passenger rating of online boarding. |
| `Seat comfort` | Passenger rating of seat comfort. |
| `Inflight entertainment` | Passenger rating of inflight entertainment. |
| `Departure Delay in Minutes` | Departure delay duration in minutes. |
| `Arrival Delay in Minutes` | Arrival delay duration in minutes. |
| `satisfaction` | Overall satisfaction category (`satisfied` or `neutral or dissatisfied`). |

The dataset also includes additional service ratings covering food and drink, gate location, time convenience, baggage handling, check-in, cleanliness, and onboard services.

## Data Processing

- The original `train.csv` file was imported into SQLite using DBeaver.
- `Column1` was excluded from the analysis because it is a sequential index.
- Service ratings of `0` were treated as *Not Applicable* and excluded from average rating calculations.
- The `Arrival Delay in Minutes` column contains 310 missing values in the training dataset. These were excluded only from calculations requiring arrival delay information.
- Missing arrival delays were not replaced with zero.
- No predictive modeling or imputation was performed.

The analysis is descriptive and exploratory. Observed differences between passenger groups do not establish causal relationships.
