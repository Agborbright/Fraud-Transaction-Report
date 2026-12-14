# Fraud Transaction Report
## This project provide an analysis into fraudulent transaction in banking sector


## Table of Content
- [Objective](#objective)
- [Problem solved](#problem-solved)
- [Key Findings](#key-findings)
- [Recommendations](#recommendations)
- [Approach](#approach)
- [Data Limitation](#data-limitation)
- [Data Source](#data-source)
- [Tools](#tools)


## Objective
The objective of this report was to visualize fraudulent transaction in the banking sector. The analysis focus on identifying which means such as transaction type (channel) and card type are mostly associated with fraudulent transactions, helping banks prevent unauthorized transactions and to know the transactions rate that occur each time and day and if IP addresses were flagged or not

## Problem solved
- A total of $1,601,617.65 was lost to fraudulent transactions
- OTP is mostly used to authenticate transactions and online banking is the most used channels for fraudulent transactions.
## Key Findings
- fraudsters leveraged on night hours before striking. This could be a deliberate and strategic move knowing that their victims are at sleep.
- Fraudsters leveraged on online banking to make purchases knowing it might not necessarily require authentication or they are in possession of the victim's card. Some unauthorized transactions are done in the bank at the end of working hours. This shows that some banks staff might be engaging in fraudulent activities.
- OTP is the most used authentication method. This is due to the facts that fraudsters have access to their victims email and mobile phone.
- 95% of IP addresses were not flagged as suspicious.

## Recommendations
- Implement time based risk rules that automatically trigger additional authentication method during late night hours.
- Adopt stronger multi-factor authentication methods by combining OTP, biometric and security questions to reduce fraud rates.
- A rule base system should be adopted to automatically flag IP addresses with more than 3 transactions above a certain threshold.
- Adopt automated system to tighten online transaction limit and set up mandatory authentication for unusual online transactions

## Approach
- The dataset was imported into MySQL for cleaning.  Extra tables were created in Excel to make the analysis more insightful.
- An ETL was performed. loaded the data directly into Power BI using the ODBC in the get data tool. In Power BI, data transformation was carried out to ensure data is in it right format.
- Data modeling was created to create a relationship between the facts and dimensions table.
- I used the bar/column charts to compare categories. I wrote DAX to highlight the bar/column with the highest values. The aim was to draw the user to the most important information.
- To compare transactions across different countries, I used each country's map.
- To compare transaction rate by day and time, I opted for heatmap.
- I used the waffle chart in place of a pie or donut charts to display the distribution of fraud that got flagged by IP address.
- For the metrics, I display total users, total transactions, total amount transferred, and fraud rate.


## Data Limitation
- The dataset had no data dictionary, making analysis a bit challenging 
- The dataset had no claim amount, making it difficult to identify how much the company had lost to fraud.

## Data Source:
- The data was downloaded from Kaggle

## Tools
![Excel](https://img.shields.io/badge/Excel-217346?style=for-the-badge&logo=microsoft-excel&logoColor=white)
![MySQL](https://img.shields.io/badge/MySQL-005C84?style=for-the-badge&logo=mysql&logoColor=white)
![Power BI](https://img.shields.io/badge/PowerBI-F2C811?style=for-the-badge&logo=power-bi&logoColor=black)
