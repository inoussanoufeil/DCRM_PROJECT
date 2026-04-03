import mysql.connector
dataBase = mysql.connector.connect(
  host ="localhost",
  user ="root",
  passwd ="password123"
)


CursorObject = dataBase.cursor()


CursorObject.execute("CREATE DATABASE dcrm")

print("Database dcrm created successfully!")
