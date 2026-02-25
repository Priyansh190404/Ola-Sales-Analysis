Create Database Ola;
Use Ola;

#Retrieve all Successful Bookings:
Create view Successful_Bookings as
Select  * from bookings where Booking_Status='Success';
Select  * from Successful_Bookings;

#Find the average ride distance for each vehicle type:
Create view Ride_distance as
select Vehicle_Type ,avg(Ride_Distance) as Avg_Vehicle_Distance from bookings
group by Vehicle_Type;
Select * from Ride_distance;

#Get the total number of canceled rides by customers:
create view canceled_rides_by_customer_bookings as
select count(*) from bookings where Booking_Status='Canceled by Customer';
select * from canceled_rides_by_customer_bookings;

# List the top 5 customers who booked the highest number of rides:
Create view top5_customers as
select Customer_ID,COUNT(Booking_ID) as total_rides
From bookings group by Customer_ID order by total_rides DESC Limit 5;
select * from top5_customers;

#Find the number of rides canceled by drivers due to personal and car realted issues:
create view Rides_Canceled_by_Drivers_PS as
select count(*) from bookings where Canceled_Rides_by_Driver='Personal & Car related issue';
select * from Rides_Canceled_by_Drivers_PS;

#Find the maximum & minimum driver ratings for Prime Sedan Bookings
create view max_min_driver_ratings as
select max(Driver_Ratings) as max,min(Driver_Ratings) as min from bookings where Vehicle_Type='Prime Sedan' AND Driver_Ratings IS NOT NULL;
select * from  max_min_driver_ratings;

#Retrieve all rides where payment was made using UPI
create view UPI as
select * from bookings where Payment_Method='UPI';
select * from UPI;

#Find the average customer ratings per vehicle type
create view successful_rides as
select sum(Booking_Value) as total_successful_value
from bookings where Booking_Status='Success';
select * from successful_rides;

#List all incomplete rides alongwith their reasons
create view incomplete_ride as 
select Booking_ID,Incomplete_Rides_Reason from bookings where Incomplete_Rides='Yes';
select * from incomplete_ride;

