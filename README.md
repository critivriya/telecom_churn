# Telecom Customer Churn Analysis | SQL & Power BI

## 📌 Project Overview

This project focuses on analyzing telecom customer data to understand customer churn patterns, identify high-risk customer segments, and discover opportunities to improve customer retention.

Using SQL Server and Power BI, I analyzed customer behavior based on contract type, tenure, payment method, internet service, gender, and other customer attributes.

## 🎯 Project Objectives

- Analyze overall customer churn rate.
- Identify customer segments with the highest churn.
- Understand how contract type and tenure influence customer churn.
- Analyze churn patterns across different payment methods.
- Identify customer retention opportunities.
- Provide business recommendations to reduce customer churn.

## 🛠️ Tools & Technologies

- SQL Server
- Power BI
- DAX
- Excel / CSV

## 📊 SQL Analysis

Performed SQL analysis to answer the following business questions:

1. What is the total number of customers, churned customers, retained customers, and overall churn rate?
2. Which contract type has the highest churn rate?
3. How does customer tenure influence churn?
4. How do monthly charges affect customer churn?
5. Which internet service category has the highest churn rate?
6. Which payment method has the highest churn rate?
7. How do additional services such as Online Security, Tech Support, and Device Protection relate to customer churn?

**SQL Concepts Used:**
- SELECT, WHERE
- GROUP BY, ORDER BY
- CASE WHEN
- Aggregate Functions (COUNT, SUM)
- UNION ALL

## 📈 Power BI Dashboard

Created an interactive dashboard to visualize customer churn patterns and key performance indicators.

### Dashboard Preview

![Telecom Customer Churn Dashboard](Images/dashboard.png)

### Key Performance Indicators (KPIs)

- Total Customers: 7,043
- Churned Customers: 1,869
- Retained Customers: 5,174
- Churn Rate: 26.54%
- Monthly Revenue at Risk: 139.13K

### Dashboard Visualizations

- Churn by Contract Type
- Churn by Tenure Group
- Churn by Payment Method
- Churn by Customer Type
- Churn by Gender
- Churn by Dependents

### Interactive Filters

- Contract
- Gender
- Risk Type
- Internet Service

## 🔍 Key Business Insights

1. **Contract Type:** Month-to-month customers have the highest churn rate at 42.71%.

2. **Customer Tenure:** Customers with 0–6 months of tenure show the highest churn rate at 52.94%.

3. **Customer Type:** New customers have a higher churn rate (52.94%) compared to existing customers (19.51%).

4. **Payment Method:** Electronic Check users have the highest churn rate at 45.29%.

5. **Gender:** Female customers account for 50.7% of churned customers, while male customers account for 49.3%.

## 💡 Business Recommendations

- Encourage month-to-month customers to choose long-term contracts through special offers and discounts.
- Improve onboarding and customer support during the first six months.
- Investigate payment-related issues among Electronic Check users.
- Develop targeted retention strategies for high-risk customer segments.
- Monitor customer behavior to identify potential churn risks early.

## 📁 Project Structure

```text
Telecom-Customer-Churn-Analysis/
│
├── Dataset/
│   └── customer_churn.csv
│
├── SQL/
│   └── churn_analysis.sql
│
├── PowerBI/
│   └── Telecom_Churn_Dashboard.pbix
│
├── Images/
│   └── dashboard.png
│
└── README.md
```

## 📝 Conclusion

This project helped me understand how SQL and Power BI can be used together to analyze customer behavior, identify churn patterns, and generate meaningful business insights.

The analysis highlights the importance of customer tenure, contract type, and payment methods in understanding customer churn and developing effective retention strategies.

---

**Author:** Riya Das

**Skills:** SQL | Power BI | DAX | Data Analysis | Data Visualization
