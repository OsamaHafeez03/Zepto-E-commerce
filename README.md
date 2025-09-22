# Zepto-E-commerce
This project involves the exploration, cleaning, and analysis of a fictional Zepto inventory dataset using MySQL. The SQL script provided performs several operations to derive insights from the inventory data, such as identifying top products, calculating revenue, and categorizing items.

## Project Overview
The primary goal of this analysis is to practice SQL skills on an inventory dataset. The script examines product details, pricing, stock levels, and categories to answer specific business questions. It serves as a good example of a data analysis workflow within a database.

## Getting Started
Follow these instructions to set up the database and run the analysis script.

## Prerequisites
A running MySQL server instance.

A MySQL client (like MySQL Workbench, DBeaver, or the command-line client) to interact with the database.

## Script Breakdown
The script is organized into three main sections:

### 1. Data Exploration
This section is for understanding the basic structure and content of the dataset.

Row Count: Counts the total number of records.

Sample Data: Fetches the first 10 rows to get a feel for the data.

NULL Value Checks: Identifies rows with missing data in key columns.

Distinct Categories: Lists all unique product categories.

Stock Status: Counts the number of products that are in stock vs. out of stock.

Duplicate Product Names: Finds products that appear more than once.

### 2. Data Cleaning
This section handles inconsistencies and prepares the data for analysis.

Zero Price Products: Finds and deletes products with an MRP of 0.

Unit Conversion: Converts pricing columns from paise to rupees for better readability.

### 3. Data Analysis
This is the core section where insights are extracted by answering specific questions.

## Analytical Questions Answered
The script answers the following questions about the inventory:

What are the top 10 best-value products based on discount percentage?

Which products with a high MRP are currently out of stock?

What is the estimated total revenue for each product category?

Which products have an MRP greater than ₹500 and a discount of less than 10%?

What are the top 5 categories with the highest average discount percentage?

What is the price per gram for products heavier than 100g, sorted by best value?

How can products be grouped into weight categories like 'Low', 'Medium', and 'Bulk'?

What is the total inventory weight for each category?
