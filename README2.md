# Vehicle Management System

A Spring Boot REST API for a vehicle dealership. Staff can add vehicles, browse inventory, look up a vehicle by ID, update its details and remove a record. MySQL stores the inventory and assigns each vehicle a numeric ID.

**Stack** · Java 21 · Spring Web · Spring Data JPA · Hibernate · MySQL · Maven

## Run locally on Windows

Install a JDK compatible with the Java version in `pom.xml` (the assignment uses Java 21), MySQL Server and Git. Use MySQL Workbench for the SQL script and Postman for API testing.

### 1. Open the project

If you already have the project, open the folder containing `pom.xml`. Otherwise, run these commands in PowerShell.

```powershell
git clone https://github.com/RupnarOm/Vehicle-Management-System.git
Set-Location Vehicle-Management-System
```

### 2. Prepare MySQL

Open [vehicle_management.sql](./vehicle_management.sql) in MySQL Workbench and execute the full script. It creates the database and table if missing, adds five sample vehicles only when the table is empty, then lists the records. Existing rows are preserved.

### 3. Configure the connection

Check `src/main/resources/application.properties`. Adjust the username and port to match your MySQL installation. The JDBC URL ends at `_db` with no trailing semicolon.

```properties
spring.application.name=demo
spring.datasource.url=jdbc:mysql://localhost:3306/vehicle_management_db
spring.datasource.username=root
spring.datasource.password=${DB_PASSWORD}
spring.jpa.hibernate.ddl-auto=update
spring.jpa.show-sql=true
```

Keep the password placeholder in the file. Enter the actual password at the PowerShell prompt below.

### 4. Start the server

Run these commands in the same PowerShell window from the project folder.

```powershell
$env:DB_PASSWORD = [System.Net.NetworkCredential]::new('', (Read-Host 'MySQL password' -AsSecureString)).Password
.\mvnw.cmd spring-boot:run
```

If you use a system installation of Maven, run `mvn spring-boot:run` instead of the wrapper command. After `Started DemoApplication` appears, open [the inventory](http://localhost:8080/api/vehicles). Keep the terminal open while testing. Press Ctrl+C to stop the server and close the terminal to clear the session variable.

## REST endpoints

Use `http://localhost:8080` as the base URL. Replace `{id}` with the vehicle ID returned by the API.

| Method | Path | Action | Request body |
| --- | --- | --- | --- |
| GET | `/api/vehicles` | List all vehicles | None |
| POST | `/api/vehicles` | Add a vehicle | Vehicle JSON |
| GET | `/api/vehicles/{id}` | Find one vehicle | None |
| PUT | `/api/vehicles/{id}` | Replace vehicle details | Full vehicle JSON |
| DELETE | `/api/vehicles/{id}` | Remove one vehicle | None |

## Test a full CRUD cycle in Postman

1. Send **GET** to `http://localhost:8080/api/vehicles` and check the inventory.
2. Send **POST** to the same URL. Select **Body → raw → JSON** and paste the example below. Use a different registration number if this one already exists.

```json
{
  "brand": "Toyota",
  "model": "Innova Hycross",
  "vehicleType": "SUV",
  "fuelType": "Hybrid",
  "manufacturingYear": 2026,
  "price": 2500000,
  "registrationNumber": "MH12XY1234"
}
```

3. Copy the returned `vehicleId`. Append it to the URL, for example `/api/vehicles/7` if the ID is 7. Use **GET** with **Body → none** to confirm the registration number.
4. Use **PUT** on that ID with the full JSON above. Change `price` to `2800000`. Repeat **GET** to verify the saved price.
5. To clean up, send **DELETE** with no body to the ID of the test vehicle you just created. Repeat **GET** on the inventory URL to confirm its removal.

## How a request reaches MySQL

Under `src/main/java/com/example/demo/`, `DemoApplication.java` starts the server. The four classes below handle inventory requests.

| Class | Responsibility |
| --- | --- |
| `controller/VehicleController.java` | Maps HTTP requests to service methods |
| `service/VehicleService.java` | Coordinates lookups and changes |
| `repository/VehicleRepository.java` | Provides database operations through JpaRepository |
| `entity/Vehicle.java` | Maps Java fields to columns in the vehicles table |

## Troubleshooting

| Symptom | What to check |
| --- | --- |
| Unknown database | Confirm the schema is `vehicle_management_db`. Remove any extra path or trailing semicolon from the JDBC URL. |
| Access denied | Check the MySQL username and set `DB_PASSWORD` again in the terminal running Maven. |
| Fields return as `null` | Match JSON spelling and capitalization exactly, especially `fuelType`, `price` and `registrationNumber`. |
| Connection refused in Postman | Confirm Spring Boot is running and use the port shown in its startup log. |
