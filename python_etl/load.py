# =========================================
# IMPORT REQUIRED LIBRARIES
# =========================================

from sqlalchemy import create_engine


# =========================================
# LOAD DATA FUNCTION
# =========================================

def load_data(merged_df):

    print("Loading data into MySQL...")


    # =========================================
    # CREATE MYSQL CONNECTION
    # =========================================

    # Using mysql-connector-python driver

    engine = create_engine(
        "mysql+mysqlconnector://root:workflow1234@localhost:3306/retail_analytics"
    )


    # =========================================
    # LOAD DATAFRAME INTO MYSQL
    # =========================================

    merged_df.to_sql(
        'fact_sales',
        con=engine,
        if_exists='replace',
        index=False
    )


    # =========================================
    # SUCCESS MESSAGE
    # =========================================

    print("Data loaded successfully")