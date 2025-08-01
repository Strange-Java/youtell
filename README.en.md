# Youtell Open Source Project Documentation

## Project Introduction

Youtell is a management information system based on Spring Boot, primarily used for managing information of teachers, students, administrative staff, and others within an institution. The system includes functional modules such as user login, information management, attendance tracking, salary management, and calendar features. This project utilizes technologies such as MyBatis Plus, MySQL, Redis, HTML, CSS, and JS.

## Functional Modules

### User Management
- User registration and role allocation
- Login and permission verification
- User status changes (e.g., resignation, re-registration)

### Teacher Management
- Add, delete, modify, and query teacher information
- Teacher attendance records
- Teacher salary calculation

### Student Management
- Add, delete, modify, and query student information
- Student fee management
- Student attendance records

### Attendance System
- Attendance check-in for teachers and students
- Attendance record correction

### Salary Management
- Add, delete, modify, and query teacher salaries
- Salary calculation logic

### Calendar and Data Statistics
- Calendar-based date management
- Statistics for teachers, students, and fee data

## Project Structure

- `com.youtellv1`
  - `controller`: Handles RESTful API requests
  - `entity`: Data models
  - `mapper`: MyBatis database mappings
  - `service`: Business logic interfaces
  - `service/impl`: Business logic implementations
  - `config`: Configuration classes
  - `utils`: General utility classes
  - `dto`: Data Transfer Objects

## Technology Stack

- **Backend**
  - Spring Boot
  - MyBatis Plus
  - Redis
  - MySQL
- **Frontend**
  - Bootstrap
  - Semantic UI
  - jQuery
  - Calendar UI (FullCalendar and Pignose Calendar)
- **Others**
  - HTML
  - CSS
  - JS

## Installation and Deployment

### System Requirements

- JDK 1.8 or higher
- Maven 3.x
- MySQL 5.x or higher
- Redis
- Node.js (for frontend build)

### Installation Steps

1. **Clone the Project**

   ```bash
   git clone https://gitee.com/Strange_Java/youtell.git
   ```

2. **Configure the Database**

   Modify the database connection information in the `application.properties` or `application.yml` file to ensure it connects to your MySQL database.

3. **Initialize the Database**

   Run the SQL script or use MyBatis Plus to automatically create database tables.

4. **Build and Run the Backend**

   ```bash
   cd youtellv1
   mvn clean install
   mvn spring-boot:run
   ```

5. **Build the Frontend**

   ```bash
   npm install
   npm run build
   ```

6. **Run the Project**

   After starting the Spring Boot project, the default access port is `8080`.

## Usage Examples

### Logging into the System

Access the `/admin/` endpoint and log in using an administrator account.

### Retrieving the Teacher List

Send a GET request to the `/api/v1/manager/teacher/list` endpoint with parameters `page` and `size`.

### Retrieving Student Payment Information

Send a GET request to the `/api/v1/manager/childPay/list` endpoint with parameters `cid`, `month`, `page`, and `size`.

### Calculating Teacher Salaries

Send a POST request to the `/api/v1/manager/ysal/add` endpoint with parameters including base salary, allowances, attendance, and other details.

### Attendance Check-in

Send a POST request to the `/api/v1/manager/child/sign_in` endpoint with the parameter being the student ID.

## Contribution Guidelines

We welcome Pull Requests and Issue submissions. Please follow these steps to contribute code:
1. Fork the project
2. Create a new branch (`git checkout -b feature/your-feature`)
3. Commit your changes (`git commit -am 'Add some feature'`)
4. Push the branch (`git push origin feature/your-feature`)
5. Create a new Pull Request

## Open Source License

This project uses the MIT open source license. Please ensure the license statement is retained when using or redistributing the code.

## Project Contact

To contact the author, please submit Issues or send a private message via Gitee.