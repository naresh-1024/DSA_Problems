# Write your MySQL query statement below
with s as (select driver_id , trip_date , (case when month(trip_date) >6 then 1 else 0 end )as half, (distance_km/fuel_consumed) as cons from trips),


s1 as (select driver_id , half , avg(cons) as half_avg from s group by driver_id,half),

first_half as (select driver_id,half_avg from s1 where half =0),

second_half as (select driver_id,half_avg from s1 where half =1),

better_half as (select f.driver_id,f.half_avg as first_half_avg , s.half_avg as second_half_avg from first_half as f join second_half as s on f.driver_id=s.driver_id where f.half_avg<s.half_avg)

select b.driver_id,d.driver_name ,round(b.first_half_avg,2)as first_half_avg,round(b.second_half_avg,2)as second_half_avg ,round((b.second_half_avg-b.first_half_avg),2) as efficiency_improvement from better_half as b join drivers as d on b.driver_id=d.driver_id order by efficiency_improvement desc,driver_name