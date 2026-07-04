# =========================================
# IMPORT FUNCTIONS
# =========================================

from extract import extract_data
from transform import transform_data
from load import load_data

# =========================================
# MAIN ETL PIPELINE
# =========================================

def main():

    print("ETL Pipeline Started")

    # Extract data
    (
    orders,
    customers,
    payments,
    products,
    order_items,
    sellers,
    category_translation
) = extract_data()
    
    # Transform data
    merged_df = transform_data(
     orders,
     customers,
     payments,
     order_items,
     products,
     sellers,
     category_translation
    )

    # Load data
    load_data(merged_df)

    print("ETL Pipeline Completed")

# =========================================
# RUN PIPELINE
# =========================================

if __name__ == "__main__":
    main()