import DatabaseConnection
import pandas as pd
import seaborn as sns
import matplotlib.pyplot as plt

sql=DatabaseConnection.Database()


# -b) Create a pie chart showing the percentage of students by learning_style (Visual,
# --Auditory, Kinesthetic).

query="""select ( (count(engagement_id)+0.0) /(select count(engagement_id) from engagement)  * 100) as percentage,  learning_style
from engagement
group by learning_style"""
data=sql.getQuery(query)

df = pd.DataFrame(data, columns=['percentage', 'learning_style'])

# df = pd.DataFrame(cursor.fetchall(), columns=['category', 'count'])


# Step 5: Create Pie Chart
# Use the matplotlib library to create a pie chart:




# Create a pie chart
plt.figure(figsize=(10,8))
plt.pie(df['percentage'], labels=df['learning_style'], autopct='%1.1f%%')
plt.title('Students learning Style')
plt.show()

