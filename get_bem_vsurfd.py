"""Download month-end put volatilities for Chapter 17 of Bali, Engle and Murray.

Use db2pq 0.5.0 or later with WRDS_ID and DATA_DIR set and a password in .pgpass.
The sample runs from January 1996 through November 2012.
"""

from db2pq import wrds_sql_to_pq


def annual_sql():
    """Refresh each year's file when WRDS updates its volatility surface."""
    for year in range(1996, 2013):
        source = f"optionm_all.vsurfd{year}"

        # OptionMetrics records a put delta of -0.20 as -20.
        # BEM use the last trading day of each month (Section 17.2.1, p. 445).
        sql = f"""
            SELECT secid::integer AS secid, date, impl_volatility
            FROM {source}
            WHERE days = 30 AND delta = -20 AND cp_flag = 'P'
              AND date IN (
                  SELECT date
                  FROM crsp.msi
                  WHERE EXTRACT(YEAR FROM date) = {year}
                    AND date <= '2012-11-30'
              )
        """
        wrds_sql_to_pq(
            sql,
            table_name=f"bem_vsurfd{year}",
            schema="eap",
            update_from=source,
            archive=True,
        )


if __name__ == "__main__":
    annual_sql()
