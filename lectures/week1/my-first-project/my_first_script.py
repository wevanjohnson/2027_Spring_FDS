# My first script in Python
import pandas as pd
import matplotlib.pyplot as plt

tip = 0.15 * 19.71
print(tip)

# Tooth growth in guinea pigs, by vitamin C dose
growth = pd.read_csv("toothgrowth.csv")
print(growth.head())
print(growth["len"].mean())

growth.boxplot(column="len", by="dose")
plt.show()
