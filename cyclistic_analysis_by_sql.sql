use cyclistic_analysis;

set global local_infile = 1;

load data local infile
'D:/onedrive/Desktop/new pdf/DA/project work/Cyclistic_Bike_Share_Project/cyclistic_cleaned.csv'
into table cyclistic_cleaned
fields terminated by ','
enclosed by '"'
lines terminated by '\n'
ignore 1 rows;

select count(*)
from cyclistic_cleaned;

select * from cyclistic_cleaned limit 20;

select
    member_casual,
    count(*) as total_rides
from cyclistic_cleaned
group by member_casual;

select
    member_casual,
    round(count(*) * 100.0 / (
        select count(*) from cyclistic_cleaned
    ),2) as ride_percentage
from cyclistic_cleaned
group by member_casual;


select
    member_casual,
    round(avg(ride_length),2) as avg_ride_length
from cyclistic_cleaned
group by member_casual;


select
    member_casual,
    round(max(ride_length),2) as max_ride_length
from cyclistic_cleaned
group by member_casual;

select
    day_of_week,
    member_casual,
    count(*) as total_rides
from cyclistic_cleaned
group by day_of_week, member_casual
order by field(
    day_of_week,
    'Monday',
    'Tuesday',
    'Wednesday',
    'Thursday',
    'Friday',
    'Saturday',
    'Sunday'
);


select
    day_of_week,
    member_casual,
    round(avg(ride_length),2) as avg_ride_duration
from cyclistic_cleaned
group by day_of_week, member_casual
order by field(
    day_of_week,
    'Monday',
    'Tuesday',
    'Wednesday',
    'Thursday',
    'Friday',
    'Saturday',
    'Sunday'
);


set global net_read_timeout=600;
set global net_write_timeout=600;
set global wait_timeout=600;
set global interactive_timeout=600;


select
    rideable_type,
    member_casual,
    count(*) as total_rides
from cyclistic_cleaned
group by rideable_type, member_casual;


select
    hour,
    member_casual,
    count(*) as total_rides
from cyclistic_cleaned
group by hour, member_casual
order by hour;

select
    case
        when day_of_week in ('Saturday','Sunday')
        then 'Weekend'
        else 'Weekday'
    end as day_type,

    member_casual,

    count(*) as total_rides,

    round(avg(ride_length),2) as avg_ride_length

from cyclistic_cleaned

group by day_type, member_casual;




select
    rideable_type,
    member_casual,
    round(avg(ride_length),2) as avg_ride_length
from cyclistic_cleaned
group by rideable_type, member_casual;


select
    hour,
    count(*) as total_rides
from cyclistic_cleaned
group by hour
order by total_rides desc;

