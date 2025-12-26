IntelliJ import instructions for CollegeEventWeb
------------------------------------------------
1. Open IntelliJ IDEA -> Import Project -> select the folder containing this project (pom.xml present).
2. Wait for Maven to download dependencies.
3. In IntelliJ, go to Run -> Edit Configurations -> add a new 'Tomcat Server' (Local). Point it to your local Tomcat 10 installation.
4. Add an artifact: 'CollegeEventWeb:war exploded' to deployment for the Tomcat configuration.
5. Run the Tomcat configuration. Visit http://localhost:8080/CollegeEventWeb
6. Import the SQL file (src/main/resources/database/college_event.sql) into your MySQL server.
Note: Database credentials in Database.java are set to user=root password=SHUBHAM. Change if necessary.
