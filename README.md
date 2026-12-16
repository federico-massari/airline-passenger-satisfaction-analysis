# Airline Passenger Satisfaction Analysis

An exploratory SQL analysis of 103,904 airline passenger records, identifying patterns associated with passenger satisfaction across service ratings, travel characteristics, and flight delays.

## Overview

This project investigates which aspects of the airline experience are associated with passenger satisfaction and how satisfaction differs across passenger groups.

Rather than building a predictive model, the analysis follows a business-question-driven approach. SQL is used to explore the data, compare satisfaction rates, and investigate additional patterns. Tableau Public is used to visualize the main findings.

## Dataset

- **Source:** [Airline Passenger Satisfaction](https://www.kaggle.com/datasets/teejmahal20/airline-passenger-satisfaction) (Kaggle)
- **Size:** 103,904 passenger records from the training dataset
- **Target variable:** `satisfaction` (`satisfied` or `neutral or dissatisfied`)
- **Overall satisfaction rate:** 43.33%

The separate test dataset was not used in the main analysis.

More information is available in [data/README.md](data/README.md).

## Tools

- SQL (SQLite / DBeaver) for data exploration and analysis
- Tableau Public for visualization

## Dashboard

[View the interactive dashboard on Tableau Public](https://public.tableau.com/views/AirlinePassengerSatisfactionAnalysis_17951096136420/Dashboard1)

The dashboard presents overall satisfaction, average service ratings, satisfaction by passenger segment, and comparisons between delayed and non-delayed flights.

## Approach

- The analysis uses 103,904 records from the `train` table.
- Service ratings of 0 were treated as Not Applicable and excluded from average rating calculations.
- The 310 missing arrival delay values were excluded only from analyses requiring arrival delay information.
- Satisfaction rates were compared across travel class, customer loyalty, and travel purpose.
- Follow-up analyses examined service ratings by travel class and satisfaction by travel purpose within each class.
- The analysis is descriptive and observational. It does not establish causality or predict passenger satisfaction.

## Key Insights

**1. Online boarding shows the largest rating difference between satisfaction groups**

Satisfied passengers rated online boarding approximately 1.45 points higher than neutral or dissatisfied passengers. Inflight entertainment (+1.07) and inflight Wi-Fi (+0.99) also showed substantial differences.

These differences indicate associations rather than causal effects.

**2. Inflight Wi-Fi receives the lowest average service rating**

Inflight Wi-Fi had the lowest average rating (2.81/5), followed by ease of online booking (2.88/5) and gate location (2.98/5).

Wi-Fi ratings were relatively low across all three travel classes.

**3. Business Class passengers report substantially higher satisfaction**

Business Class passengers had a satisfaction rate of 69.43%, compared with 24.61% for Eco Plus and 18.61% for Eco.

Business Class also received higher average ratings in 12 of the 14 service attributes analyzed.

**4. Loyal customers report higher satisfaction**

Loyal customers had a satisfaction rate of 47.73%, compared with 23.67% among disloyal customers.

This association does not establish whether loyalty influences satisfaction or vice versa.

**5. Satisfaction differs substantially by travel purpose**

Business Travel passengers had a satisfaction rate of 58.26%, compared with 10.17% for Personal Travel passengers.

Business travelers were more frequently represented in Business Class. However, the satisfaction gap between travel purposes persisted within each travel class, indicating that class composition alone does not explain the observed difference.

**6. Flight delays are associated with lower satisfaction**

Passengers without arrival delays had a satisfaction rate of 47.28%, compared with 38.30% among passengers with arrival delays.

A smaller difference was observed for departure delays: 45.75% for passengers without delays versus 40.20% for delayed passengers.

These comparisons classify any delay above zero minutes as delayed, regardless of its duration.

## Business Recommendations

- Investigate inflight Wi-Fi and online boarding experiences, given their rating patterns and differences between satisfaction groups.
- Examine the lower satisfaction rates among Economy and Personal Travel passengers to identify possible service-related explanations.
- Monitor satisfaction differences across travel classes and customer loyalty segments.
- Review arrival delay patterns alongside passenger feedback to better understand their relationship with satisfaction.

These recommendations identify areas for further investigation rather than established causal drivers of satisfaction.

## Repository Structure

```text
airline-passenger-satisfaction-analysis/
├── README.md
├── LICENSE
├── .gitignore
├── sql/
│   └── airline_satisfaction_analysis.sql
├── dashboard/
│   ├── README.md
│   └── screenshots/
│       └── airline_satisfaction_dashboard.png
└── data/
    └── README.md
```
