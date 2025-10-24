import streamlit as st
import joblib
import pandas as pd
import numpy as np

# Load the trained model
try:
    model = joblib.load('Risk_Model1.joblib')
except FileNotFoundError:
    st.error("Error: Model file 'Risk_Model1.joblib' not found. Ensure it is in the same directory.")
    st.stop()

st.title("Health Outcome Risk Prediction APP")
st.markdown("---")

# Input collection for the FOUR required features
age = st.number_input("Age", min_value=0, max_value=120, value=50)
length_of_stay = st.number_input("Length of Stay (days)", min_value=0, value=7)

# High Risk (Binary Feature: 0 or 1)
# This represents a patient flag (e.g., based on age > 65 or known high-risk condition)
high_risk_label = st.selectbox(
    "Is the patient classified as High Risk (e.g., Age > 65 or has severe comorbidities)?", 
    options=["No", "Yes"]
)
high_risk_flag = 1 if high_risk_label == "Yes" else 0

# AbnormalLabCount (Integer Feature)
# This represents the count of critical lab values that were abnormal upon testing
abnormal_lab_count = st.number_input(
    "Number of Abnormal Key Lab Results upon admission (e.g., high BP, high Cholesterol, low Hemoglobin)", 
    min_value=0, 
    step=1, 
    value=0
)

st.markdown("---")

if st.button("Predict Risk"):
    # 1. Create the input DataFrame
    # IMPORTANT: The column names and order must exactly match the training data:
    # ['Age', 'LengthOfStay', 'High Risk', 'AbnormalLabCount']
    input_data = pd.DataFrame(
        [[age, length_of_stay, high_risk_flag, abnormal_lab_count]], 
        columns=['Age', 'LengthOfStay', 'High Risk', 'AbnormalLabCount']
    )
    
    # 2. Make the prediction
    prediction = model.predict(input_data)[0]
    # Probability of adverse outcome (class 1)
    probability = model.predict_proba(input_data)[0][1]

    # 3. Display results
    st.subheader("Prediction Result")
    
    if prediction == 1:
        st.error(f"Predicted Risk Level: High Risk")
    else:
        st.success(f"Predicted Risk Level: Low Risk")
        
    st.info(f"Probability of Adverse Outcome: {probability:.2f}")