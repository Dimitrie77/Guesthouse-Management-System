# Guesthouse Management System

A comprehensive system designed for managing tourist guesthouse operations, developed as part of university coursework at **ETTI UPB**. This project demonstrates the implementation of **CRUD** operations and relational database management across two different backend architectures.

## 🌟 Key Features
- **Guest Management:** Administration of personal data for tourists.
- **Room Management:** Inventory tracking and pricing control.
- **Booking System:** Correlating guests with specific rooms and dates.
- **Modern Interface:** Responsive web design built with **Bootstrap 5**.

## 🛠️ Technologies Used

### Centralized Database
- **MySQL:** Optimized relational schema with integrity constraints (Foreign Keys) and complex SQL queries (JOINs).

### Backend Option A: Python
- **Framework:** Flask
- **Language:** Python 3.x
- **Template Engine:** Jinja2
- **Connectivity:** MySQL Connector

### Backend Option B: Java
- **Technology:** JSP (JavaServer Pages) & Servlets
- **Language:** Java (JDK)
- **Server:** Apache Tomcat
- **Connectivity:** JDBC (Java Database Connectivity)

## 📂 Project Structure
- `/database`: Contains the `Guesthouse.sql` script for initializing tables and test data.
- `/backend-flask`: Logic implementation using Python and Flask.
- `/backend-jsp`: Logic implementation using Java and JSP.

## 🚀 How to Run
1. **Database:** Import the `.sql` file into MySQL Workbench or your preferred SQL terminal.
2. **Flask Version:**
   - Install dependencies: `pip install flask mysql-connector-python`
   - Run `python app.py`
3. **JSP Version:**
   - Import the project into Eclipse/IntelliJ.
   - Run on an Apache Tomcat server (v9.0+).

---
**Author:** Goran Dimitrie  
**Student @ ETTI UPB**