# SQL Caselets — Chinook (Retail Music DB) 
** Author:** Gurunandhan “Guru” Pillai

## **Project Overview**  
This project explores the **Chinook Database** using **12 analytical SQL queries** to generate insights about revenue, customers, artists, genres, and sales trends.  
It simulates real-world **data analytics case studies** and focuses on SQL joins, aggregations, filtering, and analytical functions.

## **Scope of Analysis (12 Queries)**  
- Top customers by total spend  
- Average Order Value (AOV) by country  
- Monthly revenue trends  
- Genre contribution (%)  
- Top-selling artists  
- Customers with > 10 orders  
- High-value orders (> $15)  
- Reorder candidates (above-average selling tracks)  
- Salesperson leaderboard  
- New vs returning customers by year  
- Countries with above-average revenue  
- Average lines per invoice  

## **Approach**  
- **Database:** Chinook (SQLite)  
- **Tools Used:** SQLite Online / DB Browser for SQLite  
- **Key Concepts:**  
  - **JOINs** → Combine data from multiple tables  
  - **GROUP BY** → Aggregate data for trends  
  - **HAVING** → Apply thresholds  
  - **CTEs** → Improve query readability  
- CSV outputs and screenshots are stored in `/outputs` and `/assets`.

## **Insights (examples).**
1) Revenue is concentrated in a handful of countries; there’s a long tail of small markets.
2) A few artists/genres contribute a disproportionate share of units.
3) New-customer acquisition varies by year; returning customers sustain recent growth.

## **Next Step ** 
- Create a **Tableau dashboard** using exported CSVs.  
- Visualize **top artists**, **genre contribution**, and **monthly sales trends**.



