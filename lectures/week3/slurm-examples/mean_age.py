import pandas as pd
x = pd.read_csv("patients.csv")
print("Mean age:", round(x["age"].mean(), 1))
