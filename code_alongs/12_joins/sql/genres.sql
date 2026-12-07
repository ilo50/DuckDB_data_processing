-- which cities like which movies
SELECT 
    ci.city, 
    ca.name,
    COUNT(ca.name) as count_genre

FROM 
    src.city ci
    JOIN src.address ad ON ad.city_id = ci.city_id
    JOIN src.store st ON st.address_id = ad.address_id
    JOIN src.customer cu ON cu.store_id = st.store_id
    JOIN src.payment pa ON pa.customer_id = cu.customer_id
    JOIN src.rental re ON re.rental_id = pa.rental_id
    JOIN src.inventory inv ON inv.inventory_id = re.inventory_id
    JOIN src.film fi ON fi.film_id = inv.film_id
    JOIN src.film_category fi_c ON fi_c.film_id = fi.film_id
    JOIN src.category ca ON ca.category_id = fi_c.category_id

GROUP BY 
    ci.city, ca.name

ORDER BY 
    ci.city, 
    count_genre DESC;


