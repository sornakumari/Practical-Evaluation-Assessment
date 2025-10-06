from flask import Flask, render_template, request
import pickle
import numpy as np
import pandas as pd

app = Flask(__name__)

# Load model and scaler
model = pickle.load(open('diabetes_model.pkl', 'rb'))
scaler = pickle.load(open('scaler.pkl', 'rb'))

@app.route('/')
def home():
    return render_template('index.html')

@app.route('/predict', methods=['POST'])
def predict():
    # Get user inputs
    features = ['Pregnancies','Glucose','BloodPressure','SkinThickness','Insulin','BMI','DiabetesPedigreeFunction','Age']
    input_data = [float(request.form[f]) for f in features]
    
    # Scale input
    input_scaled = scaler.transform([input_data])
    
    # Predict
    prediction = model.predict(input_scaled)[0]
    result = 'Diabetic' if prediction == 1 else 'Not Diabetic'
    
    return render_template('result.html', prediction=result)

if __name__ == "__main__":
    app.run(debug=True)
