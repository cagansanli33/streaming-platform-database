
# Streaming Platform Database

A database project developed during my Computer Science studies at the Polish-Japanese Academy of Information Technology (PJAIT) in Warsaw.

I chose Twitch as the inspiration for this project because I was interested in how streaming platforms organise their users, channels, content and subscriptions.

I designed the database for both Oracle and Microsoft SQL Server to explore the differences between the two database systems.

## Database Structure

The database consists of 14 tables connected through 18 foreign key constraints.

It covers user accounts, channels, live streams, videos, games, categories, followers, subscriptions, donations, likes and comments.

## Oracle Database

![Oracle Database Schema](oracle-schema.png)

The Oracle version includes the database structure, sample data, stored procedures and triggers written in PL/SQL.

The procedures handle user registration and display usernames using a cursor. The triggers validate donation amounts and password length.

## Microsoft SQL Server

![Microsoft SQL Server Schema](mssql-schema.png)

The SQL Server version follows the same database structure with adjustments for T-SQL.

It includes procedures for retrieving user information and updating video titles, as well as triggers for subscription notifications and logging newly added videos.

## Technologies

Oracle SQL, PL/SQL, Microsoft SQL Server, T-SQL and Vertabelo.

## Project Files

| File | Description |
| --- | --- |
| oracle.sql | Oracle database script |
| mssql.sql | Microsoft SQL Server database script |
| oracle-schema.png | Oracle entity relationship diagram |
| mssql-schema.png | SQL Server entity relationship diagram |

## About the Project

This project helped me understand relational database design, table relationships, data validation and procedural SQL.

Working with two different database systems also allowed me to explore their differences in syntax, data types and database operations.

The data and passwords included in the scripts are examples for educational purposes. The project is not intended for production use and is not affiliated with Twitch.

## Author

Ali Cagan Sanli

Computer Science student at PJAIT, Warsaw, Poland.

GitHub: https://github.com/cagansanli33
