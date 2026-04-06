# Luxora Executable Project Guide

This project is fully configured for dynamic runtime execution with MySQL database integration. The tables and mock data load everything perfectly into the React dashboard via the Spring Boot backend.

## 1. Database Setup (MySQL Workbench)
Before running the application, you **must** configure the database.

1. Open **MySQL Workbench**.
2. Connect to your local MySQL server (typically `localhost:3306`, user `root`).
3. Ensure your local password matches `application.properties` (It's currently set as `password` in `backend/luxora-backend/src/main/resources/application.properties`). If yours is different, update the application.properties file!
4. Open the `schema.sql` file provided in this folder and execute it in Workbench. This will create `luxora_db` and all required tables.
5. Open the `sample-data.sql` file and execute it to populate the database with real-looking data that the charts will display.

## 2. Running on macOS (Apple Silicon)
We've provided a shell script `mac-setup.sh` to easily launch the application.

1. Open a terminal in the root of the project (`Luxora-main`).
2. Make the script executable: 
   ```bash
   chmod +x mac-setup.sh
   ```
3. Run the script:
   ```bash
   ./mac-setup.sh
   ```

### What does it do?
- **Backend:** It uses the Maven wrapper (`./mvnw spring-boot:run`) to launch the Spring Boot API on `localhost:8080`.
- **Frontend:** It automatically runs `npm install` and then `npm run dev` to launch the React frontend on `localhost:5175`.

> **Note**: Both servers run concurrently in the terminal. To stop them, simply press `Command + C` or `Ctrl + C`.

## 3. Architecture & Calculation Logic
- **Connections:** `AnalyticsController.java` utilizes Spring Data JPA Repositories (`OrderRepository.java`, `ProductRepository.java`) to pull aggregated information dynamically via `@Query(nativeQuery=true)`. 
- **Dynamic Values:** Calculations like "Total Revenue" are executed at runtime (`SELECT SUM(o.totalPrice) FROM Order o`), so any new insertions directly into MySQL are instantly reflected on a page refresh! No values are hardcoded.
