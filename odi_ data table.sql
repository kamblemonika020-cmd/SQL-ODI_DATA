create database odi_cricket;
show databases;
use odi_cricket;

create table odi_cricket_data(
player_name varchar(100),
role varchar(50),
total_runs int,
strike_rate varchar(50),
total_balls_faced int,
total_wickets_taken int,
total_runs_conceded int,
total_over_bowled int,
total_matches_played int,
matches_played_as_batter int,
matches_played_as_bowler int, 
matches_won int,
matches_lost int,
player_of_match_awards int,
team varchar(100),
average varchar(50),
percentege varchar(255)
);
drop table odi_cricket_data;


select*from odi_cricket_data;

desc table odi_cricket_data;

show variables like'locakl_infile';

set global local_infile = 1;



load data infile "C:\\ProgramData\\MySQL\\MySQL Server 8.0\\Uploads\\ODI_data.csv"
into table odi_cricket_data
fields terminated by ','
lines terminated by '\n'
ignore 1 rows;

select player_name, role ,
case
when role = 'batter' then 'batsman'
when role ='bowler' then 'bowler'
else 'all- rounder'
end as player_category
from odi_cricket_data;

select player_name,total_runs_conceded,
case
when total_runs >=10000 then 'legend'
when total_runs between 5000 and 9999 then 'great player'
when total_runs between 1000 and 4999 then 'average player'
end as player_class
from odi_cricket_data;

select player_name,total_wickets_taken,
case
when total_wickets_taken>=300 then 'elite bowler'
when total_wickets_taken between 100 and 299 then   'experiecedbowler'
when total_wickets_taken between 50 and 99 then 'developing bowler'
else 'part_time bowler'
end as bowling_category 
from odi_cricket_data;

select player_name,matches_won,
case
when matches_won>=300 then 'match winner'
when matches_won between 200 and 299 then'consistent performer'
when matches_won between 100 and 199 then'contributor'
else 'less impactful'
end as match_impact
from odi_cricket_data;

select player_name,player_of_match_awards,
case
when player_of_match_awards >=30 then 'superstar'
when player_of_match_awards between 15 and 29 then 'key player'
when player_of_match_awards between 5 and 14 then 'occasional star'
else
'rare winner'
end as award_cateagory
from odi_cricket_data;

select player_name,team,total_runs,strike_rate 
from odi_cricket_data where role='batter'
order by total_runs desc limit 10;

select player_name,team,total_wickets_taken,total_runs_conceded,total_over_bowled 
from odi_cricket_data where total_wickets_taken > 0 order by total_wickets_taken desc limit 10;

insert into odi_cricket_data(
 player_name,role,total_runs,strike_rate,total_balls_faced,
total_wickets_taken,total_runs_conceded,total_over_bowled,
total_matches_played,matches_played_as_batter,matches_played_as_bowler,
matches_won,matches_lost,player_of_match_awards,team,average,percentege) 
values('new player','batter',5000,85.50,6000,0,0,0,200,200,0,120,80,15,'india',45.5,50.75);

update odi_cricket_data set strike_rate=90.25 where player_name ='V kohli';

delete from odi_cricket_data where total_matches_played < 50;

update odi_cricket_data set total_runs=total_runs+75,total_balls_faced=total_balls_faced+80
where player_name='RG sharma';

update odi_cricket_data set role='all rounder'where total_runs > 1000 and total_wickets_taken> 50 ;

update odi_cricket_data set strike_rate =  null, average=null where strike_rate < 0 or average <0; 

delete from odi_cricket_data where matches_won=0;

update odi_cricket_data set average = 0 where total_matches_played =0;

update odi_cricket_data set total_wickets_taken=total_wickets_taken +5 where role ='bowler' and team ='Australia';

update odi_cricket_data set strike_rate = substring_index(strike_rate,".",2);

update odi_cricket_data set average= substring_index(average,".",2);

select * from odi_cricket_data;













 
  
























 











 

 
















