import '../../models/question.dart';

class SqlQuestions {
  static final Map<int, List<Question>> data = {
    // ================= TOPIC 0 – SQL BASICS =================
    0: [
      Question(
        question: "SQL stands for?",
        options: [
          "Structured Query Language",
          "Simple Query Language",
          "System Query Language",
          "Sequential Query Language"
        ],
        correctIndex: 0,
      ),
      Question(
        question: "Command to retrieve data?",
        options: ["GET", "SELECT", "FETCH", "SHOW"],
        correctIndex: 1,
      ),
      Question(
        question: "Which command creates table?",
        options: ["CREATE", "INSERT", "UPDATE", "SELECT"],
        correctIndex: 0,
      ),
      Question(
        question: "Which clause filters rows?",
        options: ["WHERE", "ORDER BY", "GROUP BY", "HAVING"],
        correctIndex: 0,
      ),
      Question(
        question: "Which command inserts data?",
        options: ["ADD", "INSERT", "PUT", "CREATE"],
        correctIndex: 1,
      ),
      Question(
        question: "Which command updates data?",
        options: ["UPDATE", "MODIFY", "SET", "CHANGE"],
        correctIndex: 0,
      ),
      Question(
        question: "Which command deletes rows?",
        options: ["REMOVE", "DROP", "DELETE", "CLEAR"],
        correctIndex: 2,
      ),
      Question(
        question: "Which symbol is used for all columns?",
        options: ["*", "%", "#", "@"],
        correctIndex: 0,
      ),
      Question(
        question: "Which keyword sorts results?",
        options: ["ORDER BY", "SORT", "GROUP", "FILTER"],
        correctIndex: 0,
      ),
      Question(
        question: "Which clause groups rows?",
        options: ["GROUP BY", "ORDER BY", "WHERE", "JOIN"],
        correctIndex: 0,
      ),
    ],

    // ================= TOPIC 1 – DDL =================
    1: [
      Question(
        question: "Which is a DDL command?",
        options: ["INSERT", "DELETE", "CREATE", "SELECT"],
        correctIndex: 2,
      ),
      Question(
        question: "Command to remove table?",
        options: ["DROP", "DELETE", "REMOVE", "CLEAR"],
        correctIndex: 0,
      ),
      Question(
        question: "Which command modifies table structure?",
        options: ["ALTER", "UPDATE", "MODIFY", "CHANGE"],
        correctIndex: 0,
      ),
      Question(
        question: "Which command removes all rows?",
        options: ["TRUNCATE", "DELETE", "DROP", "CLEAR"],
        correctIndex: 0,
      ),
      Question(
        question: "Which command creates database?",
        options: ["CREATE DATABASE", "NEW DB", "ADD DB", "MAKE DB"],
        correctIndex: 0,
      ),
      Question(
        question: "Which command renames table?",
        options: ["ALTER", "RENAME", "UPDATE", "MODIFY"],
        correctIndex: 1,
      ),
      Question(
        question: "Which command adds column?",
        options: ["ALTER TABLE ADD", "INSERT", "CREATE", "APPEND"],
        correctIndex: 0,
      ),
      Question(
        question: "Which command deletes database?",
        options: ["DROP DATABASE", "DELETE DB", "REMOVE DB", "CLEAR DB"],
        correctIndex: 0,
      ),
      Question(
        question: "Which command changes column type?",
        options: ["ALTER", "UPDATE", "SET", "MODIFY"],
        correctIndex: 0,
      ),
      Question(
        question: "Which is not DDL?",
        options: ["CREATE", "ALTER", "DROP", "SELECT"],
        correctIndex: 3,
      ),
    ],

    // ================= TOPIC 10 – INTERVIEW =================
    10: [
      Question(
        question: "What is a primary key? (Infosys)",
        options: ["Unique identifier", "Foreign key", "Index", "Constraint"],
        correctIndex: 0,
      ),
      Question(
        question: "What is a foreign key? (TCS)",
        options: ["Links two tables", "Primary column", "Index", "Constraint"],
        correctIndex: 0,
      ),
      Question(
        question: "Difference between WHERE and HAVING? (Wipro)",
        options: [
          "WHERE filters rows, HAVING filters groups",
          "Both same",
          "HAVING filters rows",
          "WHERE filters groups"
        ],
        correctIndex: 0,
      ),
      Question(
        question: "What is normalization? (Cognizant)",
        options: [
          "Removing redundancy",
          "Adding duplicate data",
          "Sorting table",
          "Deleting rows"
        ],
        correctIndex: 0,
      ),
      Question(
        question: "What is a JOIN? (Accenture)",
        options: [
          "Combine tables",
          "Delete tables",
          "Create tables",
          "Sort tables"
        ],
        correctIndex: 0,
      ),
      Question(
        question: "Which join returns all rows? (Infosys)",
        options: ["FULL JOIN", "INNER JOIN", "LEFT JOIN", "RIGHT JOIN"],
        correctIndex: 0,
      ),
      Question(
        question: "What is an index? (TCS)",
        options: [
          "Speeds up search",
          "Deletes data",
          "Creates tables",
          "Joins tables"
        ],
        correctIndex: 0,
      ),
      Question(
        question: "What is a view? (Wipro)",
        options: ["Virtual table", "Real table", "Index", "Procedure"],
        correctIndex: 0,
      ),
      Question(
        question: "What is a transaction? (Capgemini)",
        options: ["Set of SQL operations", "Table", "Index", "View"],
        correctIndex: 0,
      ),
      Question(
        question: "What is ACID? (Infosys)",
        options: [
          "Transaction properties",
          "Database name",
          "Table type",
          "Index type"
        ],
        correctIndex: 0,
      ),
    ],
  };
}
