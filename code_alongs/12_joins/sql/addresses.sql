-- full address of staff
-- which store does staff work in

SELECT 
    s.first_name || ' ' || s.last_name as name,  
    a.address || ', ' || ci.city || ', ' || co.country as staff_adress,
    a_store.address || ', ' || ci_store.city || ', ' || ci_country.country as store_address,
FROM 
    -- joins for staff address
    src.staff s 
    LEFT JOIN src.address a ON s.address_id = a.address_id 
    LEFT JOIN src.city ci  ON a.city_id = ci.city_id
    LEFT JOIN src.country co ON ci.country_id = co.country_id

    -- joins for store address
    LEFT JOIN src.store st ON s.store_id = st.store_id
    LEFT JOIN src.address a_store ON st.address_id = a_store.address_id
    LEFT JOIN src.city ci_store ON a_store.city_id = ci_store.city_id
    LEFT JOIN src.country ci_country ON ci_store.country_id = ci_country.country_id;
    


