import seaborn as sns
import matplotlib.pyplot as plt


# Load a Sample Dataset
# Seaborn comes with several sample datasets. Let's load the famous "tips" dataset:

tips = sns.load_dataset("tips")


# Visualize the Data
# Now, let's create a simple bar plot to visualize the average tip by sex:


sns.barplot(x="sex", y="tip", data=tips)
plt.title("Average Tip by Sex")
plt.show()
#
# This code generates a beautiful bar plot with a title.
#
# Explore Different Plot Types
# Seaborn offers a wide range of plot types. Here are a few examples:
#
# - Scatterplot: sns.scatterplot(x="total_bill", y="tip", data=tips)
# - Boxplot: sns.boxplot(x="day", y="total_bill", data=tips)
# - Violinplot: sns.violinplot(x="day", y="total_bill", data=tips)
# - Heatmap: sns.heatmap(tips.corr(), annot=True, cmap="coolwarm")
#
# Customize Your Plots
# Seaborn allows you to customize your plots using various options, such as:
#
# - Colors: sns.set_palette("coolwarm")
# - Fonts: sns.set_font_scale(1.5)
# - Titles: plt.title("Custom Title")
# - Labels: plt.xlabel("Custom X-Label")
#
# Example Use Case
# Suppose you want to visualize the relationship between the total bill and tip amount. You can create a scatterplot with a regression line:
#
#
# sns.regplot(x="total_bill", y="tip", data=tips)
# plt.title("Relationship between Total Bill and Tip Amount")
# plt.show()
