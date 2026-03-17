import pandas as pd
from sklearn.ensemble import RandomForestRegressor
import joblib
import numpy as np

# Generate synthetic health dataset
np.random.seed(42)

data_size = 500

steps = np.random.randint(1000, 15000, data_size)
sleep = np.random.uniform(4, 9, data_size)
heart_rate = np.random.randint(55, 100, data_size)

fatigue = (
    (15000 - steps) * 0.002 +
    (8 - sleep) * 8 +
    (heart_rate - 60) * 0.5
)

fatigue = np.clip(fatigue, 0, 100)

df = pd.DataFrame({
    "steps": steps,
    "sleep": sleep,
    "heart_rate": heart_rate,
    "fatigue": fatigue
})

X = df[["steps", "sleep", "heart_rate"]]
y = df["fatigue"]

model = RandomForestRegressor()

model.fit(X, y)

# Save trained model
joblib.dump(model, "ml_models/fatigue_model.pkl")

print("Model trained and saved successfully.")