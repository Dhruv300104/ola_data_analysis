

-- Q1 Retrieve all successful booking

create view successful_booking as 
select * from booking 
where Booking_Status = 'Success'

select * from successful_booking

-- Q2 Find the average ride distance for each vehicle type
create view ride_distance_for_each_vehicle as
select Vehicle_Type, AVG(Ride_Distance) as Avg_Ride_Distance
from booking
group by Vehicle_Type

select * from ride_distance_for_each_vehicle

-- Q3 get the total number of cancelled rides by customers

create view canceled_rides_by_customers as
select count(*) as total_cancelled_rides from booking
where Booking_Status='Canceled by Customer'

select * from canceled_rides_by_customers

-- Q4 list the top 5 customers who booked the highest number of rides 
create view top_5_customers as
select top 5 customer_id , count(booking_id) as total_rides
from booking
group by customer_id
order by total_rides desc 

select * from top_5_customers

-- Q5 get the number of rides canceled by drivers due to personal and car-related issues

create view rides_canceled_by_drivers_p_c_issue as
select count(*) as rides_cancelled from booking
where Canceled_Rides_by_Driver = 'personal & car related issue'

select * from rides_canceled_by_drivers_p_c_issue

-- Q6 find the maximum and minimum driver ratings for prime sedan booking
create view max_min_driver_rating as 
select max(customer_rating) as Max_rating,
min(customer_rating) as Min_rating
from booking
where vehicle_type = 'prime sedan'

select * from max_min_driver_rating


-- Q7 retrieve all rides where payment was made using upi

create view ride_payment_upi as 
select * from booking 
where Payment_Method = 'upi'

select * from ride_payment_upi

-- Q8 find the average customer rating per vehicle type

create view avg_cust_rating as 
select vehicle_type, AVG(customer_rating) as avg_customer_rating
from booking 
group by vehicle_type 

select * from avg_cust_rating

-- Q9 calculate the total booking value of rides completed successfully 

create view total_successful_booking_value as
select sum(booking_value) as total_successful_value
from booking
where Booking_Status = 'success'

select * from total_successful_booking_value

-- Q10 list all incomplete rides along with the reason

create view incomplete_ride as
select booking_id , incomplete_rides_reason
from booking
where Incomplete_Rides = '1'-- datatype for this column is bit not varchar , so '1' = 'yes' and '0' = 'no'

select * from incomplete_ride