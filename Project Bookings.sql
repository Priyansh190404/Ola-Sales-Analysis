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

#Find the total value of successful rides
create view successful_rides as
select sum(Booking_Value) as total_successful_value
from bookings where Booking_Status='Success';
select * from successful_rides;

#List all incomplete rides alongwith their reasons
create view incomplete_ride as 
select Booking_ID,Incomplete_Rides_Reason from bookings where Incomplete_Rides='Yes';
select * from incomplete_ride;



#Failure rate by vehicle type
SELECT Vehicle_Type,
       COUNT(*) AS total_bookings,
       ROUND(100.0 * SUM(Booking_Status <> 'Success') / COUNT(*), 1) AS failure_pct
FROM bookings
GROUP BY Vehicle_Type
ORDER BY failure_pct DESC;

#7-day rolling average of daily bookings
WITH daily AS (
  SELECT Booking_Date, COUNT(*) AS n
  FROM bookings
  GROUP BY Booking_Date
)
SELECT Booking_Date, n,
       ROUND(AVG(n) OVER (ORDER BY Booking_Date ROWS BETWEEN 6 PRECEDING AND CURRENT ROW), 1) AS avg_7day
FROM daily;

#Worst pickup areas for "Driver Not Found"
WITH loc AS (
  SELECT Pickup_Location, COUNT(*) AS n,
         SUM(Booking_Status = 'Driver Not Found') AS not_found
  FROM bookings
  GROUP BY Pickup_Location
  HAVING COUNT(*) >= 100
)
SELECT Pickup_Location, n,
       ROUND(100.0 * not_found / n, 1) AS not_found_pct,
       RANK() OVER (ORDER BY not_found / n DESC) AS rnk
FROM loc;

#Average customer rating by vehicle type
SELECT Vehicle_Type, ROUND(AVG(Customer_Rating), 2) AS avg_customer_rating
FROM bookings
WHERE Customer_Rating IS NOT NULL
GROUP BY Vehicle_Type;