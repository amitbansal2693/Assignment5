# Project Instructions

## What this project is about

This is a beginner-friendly **Maven + SQLite** practice project.
It demonstrates how to:

- create database tables
- insert sample records
- run SQL queries
- update records
- delete records
- use primary keys and foreign keys
- work with a small Java program that runs SQL files automatically

The database file is created as `student.db` when the program runs.

---

## Project structure

```textgit config user.name "AmitBansal2693"
git config user.email "amitdayawatimodi@gmail.com"
DBDemo/
├── pom.xml
├── README.md
├── INSTRUCTIONS.md
├── student.db              (created when the program runs)
└── src/
    └── main/
        ├── java/
        │   └── db/
        │       └── demo/
        │           └── DatabaseDemo.java
        └── resources/
            ├── create.sql
            ├── insert.sql
            └── query.sql
```

### File overview

- `pom.xml`  
  Maven configuration and dependencies.

- `src/main/java/db/demo/DatabaseDemo.java`  
  Java entry point that loads and runs the SQL files.

- `src/main/resources/create.sql`  
  Drops and recreates the tables.

- `src/main/resources/insert.sql`  
  Inserts sample courses and students.

- `src/main/resources/query.sql`  
  Runs practice SQL queries, updates, and deletes.

---

## How the program works

When you run `DatabaseDemo.main()`, it executes the SQL files in this order:

1. `create.sql`
2. `insert.sql`
3. `query.sql`

The program prints query results and status messages in the terminal.

---

## How to test the project

### Option 1: Run from the IDE

1. Open `DatabaseDemo.java`
2. Right-click the file
3. Choose **Run DatabaseDemo.main()**
4. Check the terminal output

### What to look for

- tables are created successfully
- course and student data is inserted
- select queries print rows
- update and delete statements succeed
- the final query shows the expected remaining records

### Option 2: Quick build check

You can also verify that the Maven project compiles:

```bash
mvn -q -DskipTests compile
```

If the project compiles, the Java code and dependencies are set up correctly.

---

## Important notes

- Keep SQL resource files inside `src/main/resources`.
- Keep the file names exactly the same, because `DatabaseDemo.java` loads them by name.
- The package path is `db/demo`, not `com/example`.
- Re-running the program resets the tables because `create.sql` drops and recreates them.

---

## Expected outcome

After a successful run, you should have:

- a fresh `student.db` file
- 3 courses in the database
- 5 students inserted
- query output in the terminal
- one student updated, one student moved to another course, and one student deleted

