SELECT 
    train_id, actual_arrival, scheduled_arrival
FROM 
    staging.train_schedule
WHERE 
    actual_arrival < scheduled_arrival;
    