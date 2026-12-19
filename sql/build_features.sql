WITH bureau AS (
    SELECT SK_ID_CURR,
    SUM(AMT_CREDIT_SUM_DEBT) /  NULLIF(SUM(AMT_CREDIT_SUM_LIMIT), 0) AS credit_ratio,
    SUM(AMT_CREDIT_SUM_OVERDUE) AS tot_credit_overdue,
    MAX(AMT_CREDIT_MAX_OVERDUE) AS max_credit_overdue,
    SUM(CNT_CREDIT_PROLONG) AS count_prolong
    FROM read_csv_auto('data/raw/home-credit-default-risk/bureau.csv')
    GROUP BY SK_ID_CURR
)

SELECT 
    application.*,
    bureau.* EXCLUDE (SK_ID_CURR)
FROM read_csv_auto('data/raw/home-credit-default-risk/application_train.csv') AS application
LEFT JOIN bureau
ON bureau.SK_ID_CURR = application.SK_ID_CURR