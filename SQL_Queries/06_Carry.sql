-- A nonzero exception count indicates a broken stock or order carry-forward.
WITH prior AS (
 SELECT *,lag(closing) OVER w AS previous_closing, lag(ordered) OVER w AS previous_order
 FROM operating_events WINDOW w AS (PARTITION BY warehouse,sku ORDER BY month)
)
SELECT count(*) AS sku_months, count(previous_closing) AS transitions,
 count(*) FILTER (WHERE previous_closing <> opening) AS stock_exceptions,
 count(*) FILTER (WHERE previous_order <> received) AS order_exceptions,
 sum(shortage) AS unmet_packs, round(sum(shipped)::numeric/nullif(sum(demand),0),6) AS fill_rate
FROM prior;
