-- create database Ola;
use Ola;

-- #1. Retrieve all successful bookings:
-- create view Successful_Status as 
-- select * from bookings
-- where Booking_Status = "Success";

-- #1. Retrieve all successful bookings:
-- select * from Successful_Status;


-- #2. Find the average ride distance for each vehicle type:
-- create view avg_ride_dist as
-- select Vehicle_Type, avg(Ride_Distance) from bookings
-- group by Vehicle_Type;

-- #2. Find the average ride distance for each vehicle type:
-- select * from avg_ride_dist;


-- #3. Get the total number of cancelled rides by customers:
-- create view canceled_by_customer as
-- select count(*) from bookings 
-- where Booking_Status = "Canceled by Customer";

-- #3. Get the total number of cancelled rides by customers:
-- select * from canceled_by_customer;


-- #4. List the top 5 customers who booked the highest number of rides:
-- create view top_5customer as
-- select Customer_ID , count(Booking_ID) as total_rides
-- from bookings
-- group by Customer_ID
-- order by total_rides desc limit 5 ; 

-- #4. List the top 5 customers who booked the highest number of rides:
-- select * from top_5customer;


-- #5. Get the number of rides cancelled by drivers due to personal and car-related issues:
-- create view Ride_canceled_by_drivr_p_c_issues as
-- select count(*) from bookings where Canceled_Rides_by_Driver = 'Personal & Car related issue';

-- #5. Get the number of rides cancelled by drivers due to personal and car-related issues:
-- select * from Ride_canceled_by_drivr_p_c_issues;


-- #6. Find the maximum and minimum driver ratings for Prime Sedan bookings:
-- create view prime_max_min_rating as
-- select max(Driver_Ratings) as max_rating, min(Driver_Ratings) as min_rating from bookings
-- where Vehicle_Type = 'Prime Sedan';

-- #6. Find the maximum and minimum driver ratings for Prime Sedan bookings:
-- select * from prime_max_min_rating;



-- #7. Retrieve all rides where payment was made using UPI:
-- create view ride_payment_by_upi as
-- select * from bookings
-- where Payment_Method = 'UPI';

-- #7. Retrieve all rides where payment was made using UPI:
-- select * from ride_payment_by_upi;



-- #9. Calculate the total booking value of rides completed successfully:
-- create view booking_value_success as
-- select sum(Booking_Value) from bookings
-- where Booking_Status = 'Success';

-- #9. Calculate the total booking value of rides completed successfully:
-- select * from booking_value_success;



-- #10. List all incomplete rides along with the reason:
-- create view incomplete_ride_with_reason as
-- select Booking_ID , Incomplete_Rides_Reason from bookings
-- where Incomplete_Rides = 'Yes';

-- #10. List all incomplete rides along with the reason:
-- select * from incomplete_ride_with_reason;


#8. Find the average customer rating per vehicle type:
create view AVG_Customer_rating as
SELECT Vehicle_Type, AVG(Customer_Rating) as avg_customer_rating
from bookings
group by Vehicle_Type;

#8. Find the average customer rating per vehicle type:
select * from AVG_Customer_rating;

#End-of-project



