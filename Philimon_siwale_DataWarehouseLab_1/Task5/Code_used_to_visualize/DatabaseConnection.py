
 # pip install pypyodbc
import pypyodbc as odbc
# Define the connection parameters
# Driver_NAME='SQL SERVER'
# server = 'DESKTOP-J475H48'
# database = 'StudentDW'
# username = r'DESKTOP-J475H48\PMW_SIWALE'
# password = ''
#
# # Create the connection string
# connection_string =f"""
# DRIVER={{{Driver_NAME}}};
# SERVER={server};
# DATABASE={database};
# Trust_Connection=yes;
#
# """
#
# # Connect to the database

# connection=odbc.connect(connection_string)
# print(connection)

# Create a cursor object
# cursor = connection.cursor()

# Execute a query
# cursor.execute('SELECT * FROM student_inf')

# Fetch the results
# results = cursor.fetchall()

# Print the results
# for row in results:
#     print(row)

# Close the cursor and connection
# cursor.close()
# connection.close()

class Database:
    def __init__(self):
        #database settings
       self.Driver_NAME = 'SQL SERVER'
       self.server = 'DESKTOP-J475H48'
       self.database = 'StudentDW'

      # self.connection=connection


    #set up the connection
    def connection(self):
        connection_string = f"""
        DRIVER={{{self.Driver_NAME}}};
        SERVER={self.server};
        DATABASE={self.database};
        Trust_Connection=yes;

        """
        connection = odbc.connect(connection_string)
        return connection
    def cursor(self):
        #create a cursor object
        cursor=self.connection().cursor()
        return cursor

    #Excuting query
    def getQuery(self,query):
        # Execute sql query
        # query = "SELECT * FROM Your_table"
        get=self.cursor().execute(query)

        # Fetch result from the executed query
        results = get.fetchall()
        return results
        # print results
        # for row in results:
        #     print(row)
        # return results
        # close cursor and  the connection
        self.cursor().close()
        self.connection().close()

    #inserting sogns into database

    def insertQuery(self,query,values):
        # insert query
        # query = "INSERT INTO your_table (column1, column2, colunm3)"
        # iNSERT VALUES
        # VALUES = ('value1,value2,value3')

        # Execute insert query
        self.cursor().excute(query, values)

        # commit changes
        self.connection().commit()

        # close cursor and connection
        self.cursor().close()
        self.connection().close()

