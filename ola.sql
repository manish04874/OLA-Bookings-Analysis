/* create view successful_bookings as
select * from bookings
where booking_status = "success"; */
select * from successful_bookings;

/*create view avg_ride_dis_for_each_v as
select round(avg(ride_distance),2), vehicle_type from bookings
group by vehicle_type*/

/*create view no_of_canceled_rides_by_c as
select count(canceled_rides_by_customer) from bookings*/

/*create view top5_cous as
select customer_id, count(booking_id) as boocount from bookings
group by Customer_ID
order by boocount desc
limit 5*/

select min(driver_ratings), max(driver_ratings) from bookings
where Vehicle_Type = "Prime Sedan";

select sum(booking_value) from bookings 
where Booking_Status = "success" ;

select Booking_Status, Canceled_Rides_by_Customer, Canceled_Rides_by_Driver from bookings 
where Booking_Status != "success" ;

select round(avg(customer_rating),0), vehicle_type from bookings
group by vehicle_type;

select customer_id, payment_method from bookings
where Payment_Method = 'UPI';

select count(*) from bookings
where Booking_Status = 'Canceled by Customer'