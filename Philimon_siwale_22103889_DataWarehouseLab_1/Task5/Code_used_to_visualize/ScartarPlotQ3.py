from operator import truediv

import DatabaseConnection
import pandas as pd
import seaborn as sns
import matplotlib.pyplot as plt

sql=DatabaseConnection.Database()


# -b) Create a pie chart showing the percentage of students by learning_style (Visual,
# --Auditory, Kinesthetic).

query="""select engagement_score , quizescore
from engagement, results
where engagement_id=result_id
order by  engagement_score,quizescore """
data=sql.getQuery(query)

# - Scatterplot: sns.scatterplot(x="total_bill", y="tip", data=tips)

df = pd.DataFrame(data, columns=['engagement_score', 'quizescore'])

# Create a bar chart using seaborn
plt.figure(figsize=(8,6))

sns.scatterplot(x="quizescore", y="engagement_score", data=df)

# Set title and labels
plt.title('Scaterplot betweeen quize score and engagement_scores')
plt.xlabel('quizeScore%')
plt.ylabel('Engagement_score')
plt.grid()

# Show the plot
plt.show()