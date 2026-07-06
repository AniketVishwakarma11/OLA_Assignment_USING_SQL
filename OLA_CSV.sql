create database OLA;
Use ola;
select * from Bookings;

--- 1. Retrive all successful bookings.

create view Successful_Bookings as 
select * from  bookings where booking_status = 'Success';
select * from Successful_Bookings;

--- 2. Find the Average ride distance for each vechile type.

create view Average_Ride_Distance as 
select vehicle_type, Avg(Ride_distance) as Average_Ride_Distance from Bookings 
group by vehicle_type;
select * from Average_Ride_Distance;

--- 3.  Get the total number of cenceled rides by customer.

create view canceled_rides as 
select count(*) as canceled_Ride from Bookings 
where Booking_status='Canceled by Customer';
select * from canceled_rides;

--- 4. List the top 5 customers who booked the highest number of rides.

create view Booked_highest_rides as 
select customer_ID , count(Booking_ID) as Total_rides from bookings group by customer_ID  order by count(Booking_ID) desc
limit 5;
select * from Booked_highest_rides;

--- 5. Get the number of rides canceled by drivers due to persornal and car-related issue.

create view Rides_canceled as 
select count(*) as Driver_canceled from bookings where Canceled_Rides_by_Driver='Personal & Car related issue';
select * from Rides_canceled;

--- 6. Find the maximum and minimum driver ratings prime sedan bookings.

create view min_max_rating as 
select max(Driver_ratings) as maximum_rating ,min(Driver_ratings) as minimum_rating from bookings where vehicle_type='Prime Sedan';
select * from min_max_rating;

--- 7. Retrive all rides where payment was mode using UPI.

create view UPI_mode as 
select * from bookings where Payment_Method='UPI';
select * from UPI_mode;

--- 8. find the average customer rating per vehicle type.

create view Customer_ratings as
select avg(customer_rating) as Average_rating, vehicle_type from bookings group by vehicle_type;
select * from Customer_ratings;

--- 9. calculate the booking value of rides completed successfully.

create view Total_booking as 
select sum(Booking_value) as Total from bookings where booking_status='Success';
select * from Total_booking;

--- 10.  List all incomplete rules the reason.

create view incomplete_rule as 
select Booking_ID , Incomplete_Rides_Reason  from bookings where Incomplete_Rides='yes';
select * from incomplete_rule;



