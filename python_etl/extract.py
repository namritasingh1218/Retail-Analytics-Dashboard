# =========================================
# IMPORT REQUIRED LIBRARY
# =========================================

import pandas as pd


# =========================================
# EXTRACT DATA FUNCTION
# =========================================

def extract_data():

    print("Reading CSV files...")


    # =========================================
    # LOAD ORDERS DATA
    # =========================================

    orders = pd.read_csv(
        'raw_data/olist_orders_dataset.csv'
    )


    # =========================================
    # LOAD CUSTOMERS DATA
    # =========================================

    customers = pd.read_csv(
        'raw_data/olist_customers_dataset.csv'
    )


    # =========================================
    # LOAD PAYMENTS DATA
    # =========================================

    payments = pd.read_csv(
        'raw_data/olist_order_payments_dataset.csv'
    )


    # =========================================
    # LOAD PRODUCTS DATA
    # =========================================

    products = pd.read_csv(
        'raw_data/olist_products_dataset.csv'
    )


    # =========================================
    # LOAD ORDER ITEMS DATA
    # =========================================

    order_items = pd.read_csv(
        'raw_data/olist_order_items_dataset.csv'
    )


    # =========================================
    # LOAD SELLERS DATA
    # =========================================

    sellers = pd.read_csv(
        'raw_data/olist_sellers_dataset.csv'
    )


    # =========================================
    # LOAD CATEGORY TRANSLATION DATA
    # =========================================

    category_translation = pd.read_csv(
        'raw_data/product_category_name_translation.csv'
    )


    print("Datasets loaded successfully")


    # =========================================
    # RETURN ALL DATAFRAMES
    # =========================================

    return (
        orders,
        customers,
        payments,
        products,
        order_items,
        sellers,
        category_translation
    )