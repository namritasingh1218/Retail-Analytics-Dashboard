# =========================================
# IMPORT LIBRARY
# =========================================

import pandas as pd


# =========================================
# TRANSFORM DATA FUNCTION
# =========================================

def transform_data(
    orders,
    customers,
    payments,
    order_items,
    products,
    sellers,
    category_translation
):

    print("Cleaning data...")


    # =========================================
    # REMOVE DUPLICATES
    # =========================================

    orders.drop_duplicates(inplace=True)
    customers.drop_duplicates(inplace=True)
    payments.drop_duplicates(inplace=True)
    order_items.drop_duplicates(inplace=True)
    products.drop_duplicates(inplace=True)
    sellers.drop_duplicates(inplace=True)


    # =========================================
    # CONVERT DATE COLUMN
    # =========================================

    orders['order_purchase_timestamp'] = pd.to_datetime(
        orders['order_purchase_timestamp']
    )


    # =========================================
    # MERGE ORDERS + CUSTOMERS
    # =========================================

    merged_df = pd.merge(
        orders,
        customers,
        on='customer_id',
        how='left'
    )


    # =========================================
    # MERGE PAYMENTS
    # =========================================

    merged_df = pd.merge(
        merged_df,
        payments,
        on='order_id',
        how='left'
    )


    # =========================================
    # MERGE ORDER ITEMS
    # =========================================

    merged_df = pd.merge(
        merged_df,
        order_items,
        on='order_id',
        how='left'
    )


    # =========================================
    # MERGE PRODUCTS
    # =========================================

    merged_df = pd.merge(
        merged_df,
        products,
        on='product_id',
        how='left'
    )


    # =========================================
    # MERGE CATEGORY TRANSLATION
    # =========================================

    merged_df = pd.merge(
        merged_df,
        category_translation,
        on='product_category_name',
        how='left'
    )


    # =========================================
    # MERGE SELLERS
    # =========================================

    merged_df = pd.merge(
        merged_df,
        sellers,
        on='seller_id',
        how='left'
    )


    # =========================================
    # HANDLE MISSING VALUES
    # =========================================

    merged_df.fillna("Unknown", inplace=True)


    print("Transformation completed")

    return merged_df
