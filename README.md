# Zomato-Food-Delivery-Analytics
A SQL-based Food Delivery Analytics Project using PostgreSQL (pgAdmin 4) to analyze Zomato data and generate meaningful business insights.

# What This Project Does
Using 10 SQL queries, this project explores:
- **Order Volume and Cities:** Total orders, active delivery partners, top cities, and popular order types (Snack, Meal, Drinks, Buffet).
- **Traffic and Weather Impact:** How road traffic (Low, Medium, High, Jam), weather conditions (Fog, Stormy, Sandstorm), and festival days affect deliveries.
- **Fleet and Rider Activity:** Comparing Motorcycle vs. Other vehicle deliveries and finding top delivery partners.

# SQL Skills Used
- **Filtering and Cleaning:** WHERE, AND / OR, LIKE, and removing missing values (NOT LIKE 'NaN%').
- **Grouping and Ranking:** GROUP BY, HAVING, ORDER BY, COUNT, and COUNT(DISTINCT).
- **Conditional Logic:** CASE WHEN to group vehicle types cleanly.

# Queries Overview (zomato_queries SQL.sql)
- **Q1:** How many total orders and unique delivery partners are there?
- **Q2:** Which city gets the highest number of orders?
- **Q3:** Which order type (Snack, Meal, Drinks, Buffet) is most popular?
- **Q4:** How are orders distributed across different traffic levels?
- **Q5:** Which weather conditions have more than 1,000 orders?
- **Q6:** How many festival-day orders happen in each city?
- **Q7:** Which vehicles mostly deliver Snack and Drinks orders?
- **Q8:** How many orders are delivered by Motorcycle vs. Other vehicle?
- **Q9:** How many high-risk orders (heavy traffic + bad weather) occur in each city?
- **Q10:** Who are the top delivery partners by total deliveries?
