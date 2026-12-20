# E-commerce Sales Analytics

## Project Overview
An end-to-end E-commerce Sales Analytics project
using Python, SQL and Power BI.

The objective is to analyze retail sales data,
identify business trends and communicate
insights through an interactive dashboard.

## Technologies Used
- Python
- Pandas
- NumPy
- Matplotlib
- Seaborn
- MySql
- Microsoft Power BI
- Git & GitHub

## Dataset
Source: Superstore Sales Dataset ([Kaggle](https://www.kaggle.com/datasets/vivek468/superstore-dataset-final))

## Project Workflow

1. Data collection
2. Data cleaning using Pandas
3. Exploratory Data Analysis
4. SQL-based business analysis
5. Power BI dashboard development
6. Business insights and recommendations

## Key Business Questions

- Which category generates the highest revenue?

        Ans: Technology category generates the highest revenue.    
     ![Sales by Category](./screenshots/Sales%20by%20category.png)

- Which region performs best?
       
      Ans:  West region has highest Sales and Profit
    ![Sales and Profit by region](./screenshots/Sales%20and%20Profit%20by%20Region.png)
- What are the monthly sales trends?

      Ans:  Monthly sales fluctuate significantly but show an overall upward trend from 2014 to 2017, reaching their highest peak in late 2017.
    ![Monthly Sales over time](./screenshots/Monthly%20Sales%20over%20time.png)
- Which products generate losses?

      Ans:  The products shown with negative total profit generate losses. The product with the lowest profit contributes the largest loss.
    ![Bottom 10 products by Profit](./screenshots/Bottom%2010%20products%20by%20Profit.png)
- How do discounts relate to profitability?

      Ans:  Less discounted products are much profitable and profitibility decreases as discount increases.
    ![Discount vs Profit](./screenshots/Discount%20vs%20Profit.png)

## Dashboard

[Dashboard View](https://app.powerbi.com/groups/me/reports/9780e65e-03d1-4af2-942f-50f3ad195756/39385722d279320ae5a0)

## Key Findings

- Total Sales: **2.30M**
- Total Profit: **286.40K**
- Total Orders: **4931**
- Total Unit Sold: **36.7K**
- Average Profit Margin: **12.03%**
- Most used shipping mode: **Standard Class**
- Least used shipping mode: **Same Day**

- Sales trend — Monthly sales is significantly fluctuated but generally increased from 2014 to 2017 with highest peak in November 2017 with 117.4K.
- Profit trend — Monthly profit fluctuated significantly from 2014 to 2017, with an overall upward trend with highest peak in December 2016 with 17.5K.
- Regional performance — West generated the highest sales and profit with 713.4K sales and 106K profit, while South generated the lowest sales with 389K sales and Central generated the lowest profit with 40.1K profit.
- Category performance — Technology generated the highest sales among the three categories with 835.9K sales.
- Customer segment — Consumer contributed the largest share of sales with 1.15M.
- Discount impact — Higher discounts were associated with lower profits and more frequent losses.

- **Top 10 products by Sales**
  1. Canon imageCLASS 2200 Advanced Copier
  2. Fellowes PB500 Electric Punch Plastic Comb Binding Machine with Manual Bind
  3. Cisco TelePresence System EX90 Videoconferencing Unit
  4. HON 5400 Series Task Chairs for Big and Tall
  5. GBC DocuBind TL300 Electric Binding System
  6. GBC Ibimaster 500 Manual ProClick Binding System
  7. Hewlett Packard LaserJet 3310 Copier
  8. HP Designjet T520 Inkjet Large Format Printer - 24" Color"
  9. GBC DocuBind P400 Electric Binding System
  10. High Speed Automatic Electric Letter Opener
  
- **Bottom 10 products by Profit**
  1. Cubify CubeX 3D Printer Double Head Print
  2. Lexmark MX611dhe Monochrome Laser Printer
  3. Cubify CubeX 3D Printer Triple Head Print
  4. Chromcraft Bull-Nose Wood Oval Conference Tables & Bases
  5. Bush Advantage Collection Racetrack Conference Table
  6. GBC DocuBind P400 Electric Binding System
  7. Cisco TelePresence System EX90 Videoconferencing Unit
  8. Martin Yale Chadless Opener Electric Letter Opener
  9. Balt Solid Wood Round Tables
  10. BoxOffice By Design Rectangular and Half-Moon Meeting Room Tables

## Recommendations

- Regional strategy — Investigate why Central generates lower profits.

- Product strategy — Review the bottom 10 products by profit and identify reasons for their losses.
- Discount strategy — Review large discounts on products with low profitability.
- Sales strategy — Prioritize successful technology products and plan promotions around periods of high sales.

## Repository Structure

- data/
  - processed/
  - raw/
- notebooks/
- powerbi/  
- screenshots/
- sql/

## Project Setup

For installation instructions and environment
configuration, check the [SETUP Guide](SETUP.md).

## Analyst
Prithwish Pal

## Disclaimer
This project uses sample educational retail data and does not represent actual company financial performance.