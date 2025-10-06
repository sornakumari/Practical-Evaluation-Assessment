from flask import Flask, render_template, request
import pandas as pd
import pickle
import numpy as np

# Load trained model
model = pickle.load(open('model.pkl', 'rb'))

app = Flask(__name__)

@app.route('/')
def home():
    return render_template('index.html')

@app.route('/predict', methods=['POST'])
def predict():
    # Get user input from form
    area = float(request.form['area'])
    bedrooms = int(request.form['bedrooms'])
    age = int(request.form['age'])
    location = request.form['location']  # assume location columns are one-hot encoded

    # Create input array (adjust according to your dataset columns)
    input_df = pd.DataFrame([[area, bedrooms, age] + [1 if location==col else 0 for col in model.feature_names_in_[3:]]],
                            columns=model.feature_names_in_)

    # Predict price
    price = model.predict(input_df)[0]
    price = round(price, 2)

    return render_template('result.html', price=price)

if __name__ == "__main__":
    app.run(debug=True)
