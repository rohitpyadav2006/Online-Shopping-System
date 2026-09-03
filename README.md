Online Shopping App — NetBeans 23 (Java Web / JSP + Servlet + JDBC)

What this is


Front-end: JSP pages (register.jsp, login.jsp, products.jsp, cart.jsp, orders.jsp)

Back-end logic: Servlets (Java) calling Oracle PL/SQL procedures/functions via JDBC

Database: same database-scripts/ PL/SQL files as before (tables, procedures, functions, trigger, cursors, transactions, exception handling) — run these in SQL*Plus FIRST, nothing changed there.


STEP 1 — Set up the database (SQL*Plus) — do this first


Open SQL*Plus, connect: sqlplus system/your_password@localhost/XE

Run in order:
@01_schema.sql
@02_sample_data.sql
@03_procedures.sql
@04_trigger.sql
@05_test_run.sql
(files are in database-scripts/ folder)

Handwrite these queries as your assignment requires — this is the "back-end" part.


STEP 2 — Install requirements for NetBeans


Install NetBeans 23 (with Java EE / Web support — pick the "Java" or "All" bundle at download).

Install JDK 17 or 11 (NetBeans 23 needs a JDK to run).

Install Apache Tomcat 9 (or GlassFish 5) — this is the server NetBeans deploys to.
Download Tomcat 9: https://tomcat.apache.org/download-90.cgi

Install Oracle Database / XE (should already be done from Step 1).


STEP 3 — Open this project in NetBeans


Open NetBeans 23.

File → Open Project

Browse to the OnlineShoppingApp folder (the one with pom.xml) and open it.
NetBeans will recognize it as a Maven Web Application automatically because of pom.xml.

Right-click the project → Properties → Run → set Server to your installed Tomcat 9 (or GlassFish).
If no server is listed: Tools → Servers → Add Server → choose Tomcat/GlassFish → point to its install folder.


STEP 4 — Edit your database credentials

Open src/main/java/com/shopping/db/DBConnection.java and edit:


private static final String URL = "jdbc:oracle:thin:@localhost:1521:XE";
private static final String USER = "system";
private static final String PASSWORD = "YOUR_PASSWORD";

Match these to what you used in Step 1.


STEP 5 — Run the project


Right-click the project → Clean and Build (downloads Maven dependencies incl. the Oracle JDBC driver — needs internet the first time).

Right-click the project → Run.

NetBeans deploys to Tomcat and opens your browser automatically at something like http://localhost:8080/OnlineShoppingApp/

Flow to test: Register → Login → Products (add to cart) → Cart (place order) → Track Order.


Folder map

OnlineShoppingApp/
├── pom.xml                                <- Maven project file (NetBeans reads this)
├── database-scripts/                      <- run these in SQL*Plus (Step 1)
└── src/main/
    ├── java/com/shopping/
    │   ├── db/DBConnection.java           <- EDIT credentials here
    │   └── servlets/
    │       ├── RegisterServlet.java       <- calls register_customer()
    │       ├── LoginServlet.java          <- calls validate_login()
    │       ├── ProductServlet.java        <- lists products
    │       ├── CartServlet.java           <- calls add_to_cart(), get_cart_total()
    │       └── OrderServlet.java          <- calls place_order() [transaction]
    └── webapp/
        ├── register.jsp / login.jsp / products.jsp / cart.jsp / orders.jsp / orderResult.jsp
        ├── css/style.css
        └── WEB-INF/web.xml

If NetBeans complains about "javax.servlet" not found

Your Tomcat/GlassFish version might use the newer jakarta.servlet namespace
(Tomcat 10+, GlassFish 6+/Payara 6). If so, in every servlet file replace:


import javax.servlet.*   ->   import jakarta.servlet.*

and in pom.xml change the servlet-api dependency to:


<dependency>
    <groupId>jakarta.servlet</groupId>
    <artifactId>jakarta.servlet-api</artifactId>
    <version>6.0.0</version>
    <scope>provided</scope>
</dependency>

Easiest fix: just install Tomcat 9 (uses javax.servlet, matches this project as-is).


Print/submit checklist


Back-end: handwrite database-scripts/*.sql queries as required.

Front-end: print the .jsp and .java files from src/main/.

Outputs: screenshot each page (register success, login, product list, cart with total, order placed, order tracking) and the SQL*Plus output from 05_test_run.sql.

