import pandas as pd
x = pd.read_csv("data/patients.csv")
print("Mean age:", round(x["age"].mean(), 1))
