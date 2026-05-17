import pandas as pd
import pyodbc

df = pd.read_csv(r"D:\healthcare-diabetes-eda\data\diabetes_cleaned.csv")

conn = pyodbc.connect(
    'DRIVER={SQL Server};'
    'SERVER=LAPTOP-AVNISHA\\SQLEXPRESS01;'
    'DATABASE=HealthcareEDA;'
    'Trusted_Connection=yes;'
)

cursor = conn.cursor()

cursor.execute("DROP TABLE IF EXISTS diabetes_cleaned")
cursor.execute("""
    CREATE TABLE diabetes_cleaned (
        Pregnancies INT,
        Glucose FLOAT,
        BloodPressure FLOAT,
        SkinThickness FLOAT,
        Insulin FLOAT,
        BMI FLOAT,
        DiabetesPedigreeFunction FLOAT,
        Age INT,
        Outcome INT
    )
""")

for index, row in df.iterrows():
    cursor.execute("""
        INSERT INTO diabetes_cleaned VALUES (?,?,?,?,?,?,?,?,?)
    """, tuple(row))

conn.commit()
cursor.close()
conn.close()

print(f"Successfully imported {len(df)} rows into SQL Server!")