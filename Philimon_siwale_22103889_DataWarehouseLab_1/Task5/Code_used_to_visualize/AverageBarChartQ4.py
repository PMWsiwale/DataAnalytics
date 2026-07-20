import DatabaseConnection
import pandas as pd
import seaborn as sns
import matplotlib.pyplot as plt

sql=DatabaseConnection.Database()


query="""select participation_label,AVG(quizescore) as average_quizeScore
from  engagement E, results R
where E.engagement_id=R.result_id
group by participation_label"""
data=sql.getQuery(query)

# --d) Create a bar chart showing the average quiz_score for each
# --participation_label (Low, Medium, High, Very High).



df = pd.DataFrame(data, columns=['participation_label', 'average_quizeScore'])

# Create a bar chart using seaborn
plt.figure(figsize=(8,6))
sns.barplot(x='participation_label', y='average_quizeScore', data=df)

# Set title and labels
plt.title('average quize score For a given participation Label')
plt.xlabel('participation_label')
plt.ylabel('average_quizeScore')

# Show the plot
plt.show()