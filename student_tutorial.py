import sqlite3

# 1. Connect to our Project Database
conn = sqlite3.connect('project.db')

# 2. Ask for the Hospital Branches
print("🏥 Hospital Branches:")
for row in conn.execute("SELECT BranchName FROM Branches"):
    # Print the first column (BranchName)
    print("-", row[0])

# 3. Close the connection when done
conn.close()
