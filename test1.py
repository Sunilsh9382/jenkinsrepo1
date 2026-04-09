import pandas as pd

# Load the Excel file into a pandas DataFrame
excel_file = "C:/Users/HP/Documents/test.xlsx"
df = pd.read_excel(excel_file)

# Define the specific columns you want to print
columns_to_print = ['Test Table']  # Replace 'Column1', 'Column2', etc. with your actual column names

# Print the specified columns
print(df[columns_to_print])
