#Most sold Titles of all time
select title, console, publisher, total_sales
from vg1
order by total_sales desc
limit 10;

#Highest Sales Year
select release_year, sum(total_sales) as Total_Sales, count(title) as Total_games
from vg1
group by release_year order by Total_Sales desc;

#Consoles specialization in genres
with ConsoleGenreCounts as(
select console, genre, count(*) as game_counts, sum(total_sales) as genre_sales
from vg1
group by console, genre
),

RankedConsoleGenres as(
select console, genre, game_counts, genre_sales,
row_number() over(partition by console order by genre_sales desc) as Ranking
from ConsoleGenreCounts
)

select *
from RankedConsoleGenres
where Ranking =1
order by genre_sales desc;

#Games with success in one region but underperforming in another
select title, console, na_sales, jp_sales, pal_sales, total_sales
from vg1
where na_sales> 5.0 and jp_sales < 0.5
   OR jp_sales>3.0 and na_sales<1.0
order by total_sales desc
limit 20;

#Critic score vs Commercial Success

select 
case
    when critic_score>= 9.0 then "Masterpiece"
    when critic_score>= 8.0 then "Great"
    when critic_score>= 7.0 then "Good"
    when critic_score is null then "Unrated"
else "Mixed/Poor"
end as critic_tier,
count(title) as total_titles,
round(sum(total_sales), 2) as total_sales,
round(avg(total_sales), 2) as avg_sales_per_title
from vg1
group by critic_tier
order by avg_sales_per_title desc;

#Public Market share and efficiency

select
publisher,
count(title) as titles_published,
round(sum(total_sales), 2) as total_publisher_sales,
round(avg(total_sales), 2) as avg_sales_per_game,
round(sum(total_sales) * 100 / sum(sum(total_sales)) over(), 2) as global_market_share_percentage
from vg1
where publisher is not null
group by publisher
having count(title)>= 10
limit 15;

#Top multi-Platform Titles
select title,
round(sum(total_sales), 2) as Total_sales,
count(distinct console) as Num_Platforms
from vg1
group by title
having count(distinct console) > 1
order by Total_sales desc;

#Regional Market Share Breakdown by Genre

select genre,
round(sum(total_sales),2) as Total_Genre_sales,
round(sum(na_sales) * 100 / sum(total_sales), 1) as na_market_share_percentage,
round(sum(jp_sales) * 100 / sum(total_sales), 1) as jp_market_share_percentage,
round(sum(pal_sales) * 100 / sum(total_sales), 1) as pal_market_share_percentage
from vg1
group by genre
order by Total_Genre_sales desc;

