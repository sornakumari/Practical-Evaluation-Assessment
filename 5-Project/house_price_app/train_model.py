import pandas as pd
import numpy as np
from sklearn.model_selection import train_test_split
from sklearn.ensemble import RandomForestRegressor
import pickle

# Load dataset
df = pd.read_csv('housing_data_100.csv')

# One-hot encode 'Location'
df = pd.get_dummies(df, columns=['Location'], drop_first=True)

# Features and target
X = df.drop('Price', axis=1)
y = df['Price']

# Train/test split
X_train, X_test, y_train, y_test = train_test_split(X, y, test_size=0.2, random_state=42)

# Train Random Forest
rf = RandomForestRegressor(n_estimators=100, random_state=42)
rf.fit(X_train, y_train)

# Save the trained model
with open('model.pkl', 'wb') as f:
    pickle.dump(rf, f)

print("Model trained and saved successfully.")
