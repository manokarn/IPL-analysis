import duckdb

duckdb.sql("""
create table matches as 
select * 
from read_csv_auto('matches.csv')""")

duckdb.sql("""
create table batting as 
select * 
from read_csv_auto('batting.csv')""")

duckdb.sql("""
create table dependency as
select a.Match_ID, a.Season, b.Team,
       b.Player, b.Runs, a.Winner
from matches as a
inner join batting as b
on a.Match_ID = b.Match_ID
""")

duckdb.sql("""
select *
from dependency
where Player = 'Abhishek Sharma'
and Winner is not null
order by Season
""").show()

duckdb.sql("""
create table ASHARMA as
select *,
    case
        when Team = Winner then 'Win'
        else 'Loss'
    end as Result
from dependency
where Player = 'Abhishek Sharma'
and Winner is not null
""")

duckdb.sql("""
select *
from ASHARMA
limit 10
""").show()

duckdb.sql("""
select distinct Team
from ASHARMA
""").show()

duckdb.sql("""
select count(*) as Total_Matches,
       min(Runs) as Minimum_Runs,
       max(Runs) as Maximum_Runs,
       avg(Runs) as Average_Runs
from ASHARMA
""").show()

duckdb.sql("""
create table performance as
select *,
    case
        when Runs < 20 then 'Low'
        when Runs < 50 then 'Moderate'
        else 'High'
    end as Performance
from ASHARMA
where Team in ('Sunrisers Hyderabad',
               'Sunrisers Hyderabad')
""")

duckdb.sql("""
select *
from performance
limit 10
""").show()

duckdb.sql("""
select Performance, Result,
       count(*) as Frequency
from performance
group by Performance, Result
order by Performance, Result
""").show()

duckdb.sql("""
select Performance,
       count(*) as Total_Matches,
       sum(case when Result = 'Win'
           then 1 else 0 end) as Wins,
       avg(case when Result = 'Win'
           then 1.0 else 0.0 end) as Win_Probability
from performance
group by Performance
""").show()

