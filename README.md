# Steam-Gaming-Analytics
An end-to-end Steam gaming analytics project using Python, PostgreSQL, SQL, and Power BI.

# 🎮 Steam Gaming Analytics

## Project Overview

This project analyzes 155,369 Steam game records to explore
gaming market trends, pricing strategies, player activity,
genre distribution, and player review sentiment.

The project demonstrates an end-to-end data analytics
workflow using Python, Pandas, PostgreSQL, SQL, and Power BI.

The goal is to identify meaningful patterns in Steam game
data and communicate findings through an interactive
business intelligence dashboard.

## 🛠️ Tools and Technologies

- Python
- Pandas
- Jupyter Notebook
- PostgreSQL
- pgAdmin 4
- SQL
- Power BI
- DAX
- GitHub

## 📊 Dataset

Source: Fronkon Games Steam dataset

The dataset contains 155,369 Steam game records.

Key variables include:

- Game name and Steam AppID
- Release date and release year
- Game price
- Free versus paid classification
- Gaming genres
- Estimated owners
- Peak concurrent players (Peak CCU)
- Positive and negative reviews
- Developers and publishers

The dataset was cleaned and prepared using Python before
being imported into PostgreSQL for additional analysis.

## 🔍 Business Questions

This project investigates:

1. How are free and paid games distributed on Steam?
2. Which gaming genres contain the most titles?
3. How does recorded player activity differ by genre?
4. Which games receive the most player reviews?
5. How does review sentiment vary across pricing categories?
6. How have recorded game releases changed over time?
7. How does pricing relate to recorded peak player activity?

## 🐍 Python Data Analysis

Python and Pandas were used to:

- Explore the original dataset
- Identify data quality issues
- Clean and prepare analytical variables
- Analyze game pricing
- Compare player activity
- Examine release trends
- Prepare datasets for PostgreSQL and Power BI

The cleaned dataset contains 155,369 records.

## 🗄️ PostgreSQL and SQL Analysis

A PostgreSQL database named `steam_analytics` was created
to store the cleaned Steam dataset.

SQL analysis included:

- Free versus paid game distribution
- Average peak concurrent players
- Genre distribution
- Player activity by genre
- Most-reviewed games
- Positive review percentages
- Pricing and review sentiment
- Annual game release trends
- Data quality validation

PostgreSQL views were also created to support reusable
review calculations and dashboard reporting.

SQL results were validated against Python calculations.

## 📈 Power BI Dashboard

An interactive three-page Power BI dashboard was developed.

### Page 1: Steam Market Overview


<img width="770" height="1200" alt="Steam_Market_Overview" src="https://github.com/user-attachments/assets/bf83b9fe-fd2e-4efe-8108-c320f5068ed1" />


Visualizations include:

- Total Steam games
- Average game price
- Free versus paid games
- Steam games released by year
- Top 10 Steam genres

### Page 2: Game Performance

<img width="1750" height="932" alt="Game_Performance" src="https://github.com/user-attachments/assets/c44788d1-09d7-4b1d-8de1-56e6a4a93b0d" />


Visualizations include:

- Top 10 most-reviewed Steam games
- Positive review percentages
- Average Peak CCU for free versus paid games
- Games with recorded player activity

### Page 3: Pricing & Business Insights

<img width="1776" height="974" alt="Pricing_Business_Insights" src="https://github.com/user-attachments/assets/bd50e3a0-4efe-4aee-9d28-9469dceeaffb" />


Visualizations include:

- Average positive review percentage by price range
- Number of games by price range
- Average Peak CCU by price range

DAX measures and calculated columns were created to
support interactive reporting.

## 📌 Key Findings

### 1. Steam Game Pricing

Of the 155,369 games analyzed:

- Paid games: 125,355 (80.68%)
- Free games: 30,014 (19.32%)

The average recorded game price was $5.37.

### 2. Genre Distribution

The most frequently assigned genres were:

| Genre | Number of Games |
|---|---:|
| Indie | 104,515 |
| Casual | 66,435 |
| Action | 56,737 |
| Adventure | 54,990 |
| Simulation | 33,358 |

Games can belong to multiple genres, so these counts
are not mutually exclusive.

### 3. Player Activity

Free games recorded an average Peak CCU of 148.49,
compared with 27.34 for paid games.

Free games therefore had approximately 5.43 times
the average recorded peak concurrency of paid games.

However, extreme values and zero-activity records
may influence these averages.

### 4. Most-Reviewed Games

Counter-Strike 2 recorded the highest review volume,
with 8,815,087 reviews.

Dota 2 and PUBG: BATTLEGROUNDS followed with
2,844,911 and 2,741,215 reviews, respectively.

### 5. Player Review Sentiment

Among the ten most-reviewed Steam applications:

- Terraria: 97.54% positive reviews
- Garry's Mod: 96.80%
- Black Myth: Wukong: 96.66%

These findings demonstrate that review volume and
positive review percentage measure different aspects
of game performance.

### 6. Pricing and Player Satisfaction

Among games with at least 20 reviews:

| Price Range | Average Positive Review % |
|---|---:|
| Free | 75.29% |
| Under $10 | 77.85% |
| $10-$29.99 | 79.85% |
| $30-$59.99 | 76.56% |
| $60+ | 52.65% |

Games priced between $10 and $29.99 recorded the highest
average positive review percentage.

Higher game prices did not consistently correspond
to stronger positive review sentiment.

### 7. Pricing and Player Activity

Games priced between $30 and $59.99 recorded the highest
average Peak CCU at 602.09.

Games priced below $10 averaged 12.29 Peak CCU.

These findings indicate substantial differences in
recorded player activity across pricing categories.

## 🧹 Data Quality and Validation

Several validation checks were performed:

- Confirmed 155,369 records in PostgreSQL
- Validated Python and SQL analytical results
- Identified 72,165 games without recorded reviews
- Assigned NULL review percentages to games with no reviews
- Investigated playtest listings
- Examined unusual release-year distributions
- Identified duplicate game names with different AppIDs

Game labels combining names and unique AppIDs were
created in Power BI to prevent incorrect aggregation
of records sharing the same title.

## ⚠️ Analytical Limitations

- Genre classifications overlap.
- Peak CCU represents recorded peak concurrency,
  not total lifetime players.
- Review percentages reflect recorded Steam reviews.
- Games without reviews cannot be assigned a meaningful
  positive review percentage.
- Pricing comparisons are observational and do not
  establish causation.
- Release-date trends may include nonstandard listings
  and should not be interpreted as official Steam-wide
  release statistics.

## 📁 Repository Structure

- `notebooks/` - Python analysis and data preparation
- `sql/` - PostgreSQL analytical queries
- `dashboard/` - Power BI dashboard file
- `README.md` - Project documentation

## 🎯 Project Conclusion

This project demonstrates how Python, SQL, and Power BI
can be combined to analyze a large gaming dataset.

The analysis identified patterns in game pricing,
genre distribution, recorded player activity,
and review sentiment.

It also highlighted the importance of data cleaning,
validation, appropriate aggregation, and communicating
analytical limitations.

The completed project demonstrates practical skills
relevant to data analyst, business intelligence,
and gaming analytics positions.
