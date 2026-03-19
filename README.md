Doctor Appointment Booking System (Servlet + JSP + JDBC + MySQL)

Setup
1. Create MySQL database and tables:

   CREATE DATABASE doctor_db;
   USE doctor_db;

   CREATE TABLE users (
     id INT AUTO_INCREMENT PRIMARY KEY,
     name VARCHAR(100),
     email VARCHAR(100) UNIQUE,
     password VARCHAR(100),
     role VARCHAR(20) DEFAULT 'patient'
   );

   CREATE TABLE doctors (
     id INT AUTO_INCREMENT PRIMARY KEY,
     name VARCHAR(100),
     specialization VARCHAR(100)
   );

   CREATE TABLE appointments (
     id INT AUTO_INCREMENT PRIMARY KEY,
     patient_id INT,
     doctor_id INT,
     date DATE,
     time TIME,
     FOREIGN KEY (patient_id) REFERENCES users(id),
     FOREIGN KEY (doctor_id) REFERENCES doctors(id)
   );

2. Update DB credentials in `DBConnection.java` (URL, USER, PASS).
3. Add an admin account and some sample doctors to `users` / `doctors` tables:

   INSERT INTO users (name, email, password, role) VALUES ('Admin', 'admin@example.com', 'adminpass', 'admin');

   INSERT INTO doctors (name, specialization) VALUES
     ('Dr. Alice', 'Cardiology'),
     ('Dr. Bob', 'Dermatology');
4. Build with `mvn package` and deploy the generated WAR to Tomcat 9 (or run with your IDE).
