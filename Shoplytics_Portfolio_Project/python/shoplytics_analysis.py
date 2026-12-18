import pandas as pd
import matplotlib.pyplot as plt
from pathlib import Path

file = Path(__file__).resolve().parents[1] / 'data' / 'shoplytics_clean_data.csv'
df = pd.read_csv(file, parse_dates=['Order_Date'])
delivered = df[df['Order_Status'] == 'Delivered']

print('Total orders:', df['Order_ID'].nunique())
print('Unique customers:', df['Customer_ID'].nunique())
print('Recognized revenue (INR):', round(df['Recognized_Revenue_INR'].sum(), 2))
print('Profit (INR):', round(df['Profit_INR'].sum(), 2))
print('Average order value (INR):', round(delivered['Recognized_Revenue_INR'].mean(), 2))

monthly = df.assign(Month=df['Order_Date'].dt.to_period('M').astype(str)).groupby('Month')['Recognized_Revenue_INR'].sum()
monthly.plot(kind='line', marker='o', title='Monthly Recognized Revenue')
plt.ylabel('Revenue (INR)'); plt.tight_layout()
plt.savefig(Path(__file__).resolve().parents[1] / 'reports' / 'monthly_revenue.png')
plt.close()

category = df.groupby('Category')['Recognized_Revenue_INR'].sum().sort_values(ascending=False)
category.plot(kind='bar', title='Revenue by Category')
plt.ylabel('Revenue (INR)'); plt.tight_layout()
plt.savefig(Path(__file__).resolve().parents[1] / 'reports' / 'category_revenue.png')
plt.close()
