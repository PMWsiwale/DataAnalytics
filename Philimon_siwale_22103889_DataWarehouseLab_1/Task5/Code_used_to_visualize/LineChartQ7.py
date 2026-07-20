import DatabaseConnection
import pandas as pd
import seaborn as sns
import matplotlib.pyplot as plt

sql=DatabaseConnection.Database()

# ) Create a line chart showing the total total_interactions for each age group (18
# 20, 21-23, 24+).
query="""select age ,SUM( total_interactions) as Total_interactions
from student_inf, interactions
group by age"""
data=sql.getQuery(query)





df = pd.DataFrame(data, columns=['age','Total_interactions'])

# Create a line chart
plt.figure(figsize=(10,6))
plt.plot(df['Total_interactions'], df['age'], marker='o')

# Set title and labels
plt.title('Line Chart of Total_interactions per age group')
plt.xlabel('Total_interaction')
plt.ylabel('Age')

# Show the plot
plt.show()

