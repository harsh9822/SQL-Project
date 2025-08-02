select *,
	round((gross_price_total-gross_price_total*pre_invoice_discount_pct),2) as pre_invoice_sales
 from sales_preinv_discount