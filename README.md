# Airline Management System (AirwayPro)

A web-based Airline Management System prototype for exploring passenger registration, flight search, booking, payment simulation, and administrative airline operations.

> **Project status:** Academic/demo project. The repository contains a Java Servlet/JSP backend, a Bootstrap-based HTML frontend, and a MySQL schema. A complete local deployment has not yet been verified, so the setup below is a starting point rather than a production deployment guide.

## Features represented in the project

- Passenger registration and login pages
- Flight search by origin, destination, and departure date
- Flight and aircraft data management
- Passenger booking creation and booking reference generation
- Passenger dashboard and profile-related servlet endpoints
- Admin dashboard pages and admin servlet endpoint
- Payment flow represented as a simulation, not a real payment gateway
- MySQL schema for passengers, airports, aircraft, crew, flights, bookings, payments, and administrators

The actual availability of each workflow depends on completing the local Java web-app configuration and checking the frontend-to-servlet mappings.

## Technology stack

| Area | Technologies |
|---|---|
| Frontend | HTML5, CSS3, JavaScript, Bootstrap 5 |
| Backend | Java, Java Servlets, JSP |
| Database access | JDBC, MySQL Connector/J |
| Database | MySQL |
| Web application configuration | Java EE Servlet 4.0 descriptor (web.xml) |

## Repository structure

The application files are kept inside the AMS/ directory. The structure is intentionally preserved because the frontend refers to sibling asset folders using relative paths.

    Airline-management-system/
    ├── README.md
    └── AMS/
        ├── assets/
        │   └── images/
        ├── backend/
        │   ├── WEB-INF/
        │   │   ├── classes/       # Compiled .class files currently present
        │   │   └── web.xml
        │   ├── src/
        │   │   └── com/airline/
        │   │       ├── dao/
        │   │       ├── models/
        │   │       ├── servlets/
        │   │       └── utils/
        │   └── *.jsp
        ├── css/
        ├── database/
        │   └── airline_schema.sql
        ├── frontend/
        │   └── *.html
        └── js/

## Prerequisites

- JDK compatible with your chosen Tomcat version
- Apache Tomcat 9 or another container compatible with the project's javax.servlet imports
- MySQL Server and MySQL Workbench (optional)
- MySQL Connector/J driver
- An IDE such as Eclipse or IntelliJ IDEA, or a configured command-line Java build environment

**Important:** This repository does not currently include a Maven/Gradle build file or a complete deployment configuration. The Java source, compiled classes, JSP files, frontend files, and web descriptor need to be aligned into a valid Tomcat web application before the project can be run reliably.

## Database setup

1. Start your local MySQL server.
2. Open MySQL Workbench or the MySQL command-line client.
3. Run the schema script:

       SOURCE /absolute/path/to/Airline-management-system/AMS/database/airline_schema.sql;

4. Confirm that the AMS_Airline database and its tables have been created.
5. Configure the Java database connection to use your own local MySQL username and password.

The schema includes sample airport, aircraft, crew, passenger, flight, booking, payment, and admin records. These are demonstration records only.

## Running locally

The intended runtime is a Java web application deployed to a Servlet-compatible container such as Tomcat. A complete, verified one-command setup is not available in the repository yet.

At a high level:

1. Configure MySQL using the schema above.
2. Add the matching MySQL Connector/J JAR to the application's runtime classpath.
3. Resolve the database connection configuration so all DAO and servlet classes use one consistent connection utility.
4. Compile the Java source files with the Servlet API available on the compile classpath.
5. Arrange the JSP pages, WEB-INF/web.xml, compiled classes, frontend pages, CSS, JavaScript, and image assets under one valid Tomcat web application context.
6. Deploy the application to Tomcat and start the server.
7. Open the deployed application's context URL in a browser and test each workflow.

Opening AMS/frontend/index.html directly from the file system will not make the Java backend work; servlet requests require a running servlet container.

## Important implementation and security notes

This repository should be treated as a learning prototype, not as a production airline booking system.

- The source currently contains more than one database connection helper with different local credentials/configuration. These need to be consolidated and externalized before reliable deployment.
- The SQL seed data and authentication code currently use plain-text demonstration passwords. Replace this with a secure password-hashing approach before using real accounts.
- Do not use sample credentials or sample passenger data for real users.
- The payment servlet validates sample form values and redirects to success/failure pages; it does not contact a payment provider or process real card payments. Never submit real card details.
- Review authorization checks, session handling, input validation, error handling, and booking/seat availability logic before exposing the application beyond a local demo.
- Never commit database passwords, API keys, real passenger information, or other secrets.

## Current limitations

- No Maven or Gradle build configuration is included.
- A complete Tomcat deployment has not been verified.
- Frontend-to-backend URL mappings and the different database connection helpers require integration review.
- Payment processing is simulated only.
- The project has not been security-audited or load-tested.

## Future improvements

- Add a Maven build and a reproducible Tomcat deployment structure.
- Centralize database configuration using environment variables or an external configuration file.
- Use BCrypt or Argon2 password hashing and remove plaintext sample credentials.
- Add role-based authorization and stronger session/CSRF protections.
- Make booking and seat allocation transactional to prevent duplicate seat assignments.
- Integrate a sandbox payment provider only after the core booking workflow is tested.
- Add automated unit and integration tests for DAO, servlet, and booking workflows.
- Add screenshots and a short demo after the application has been run successfully.

## Author

**Vaishnavi Bramhankar**

This project is maintained as an academic software development project. Contributions and suggestions for improvement are welcome.
