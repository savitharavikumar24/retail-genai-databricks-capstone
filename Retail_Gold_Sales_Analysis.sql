select * from retail_genai_capstone_ws.retail_gold.daily_sales_performance;
select DATE_TRUNC('MONTH', order_date),sum(total_orders) as total_orders ,
sum(units_sold) as total_units_sold,round(sum(Net_sales),2) as total_net_sales,
round(sum(Gross_sales),2) as total_gross_sales,
ROUND(SUM(net_sales) / SUM(total_orders), 2)  AS average_order_value from retail_genai_capstone_ws.retail_gold.daily_sales_performance GROUP BY 1 ORDER BY 1;