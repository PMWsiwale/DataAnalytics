import DatabaseConnection
import pandas as pd
import seaborn as sns
import matplotlib.pyplot as plt

sql=DatabaseConnection.Database()


query="""select feedback 
from engagement"""
data=sql.getQuery(query)

# --d) Create a bar chart showing the average quiz_score for each
# --participation_label (Low, Medium, High, Very High).



df = pd.DataFrame(data, columns=['feedback'])

# Create a bar chart using seaborn
plt.hist(df['feedback'], bins=30, density=True)

# Set title and labels
plt.title('Histogram of Students FeedBack')
plt.xlabel('Feedback')
plt.ylabel('Frequency')

# Show the plot
plt.show()
