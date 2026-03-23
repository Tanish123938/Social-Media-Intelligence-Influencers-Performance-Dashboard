CREATE DATABASE social_media_analysis;
USE social_media_analysis;
select * from social_media;
-- Q1. Filter Instagram Data
select * from social_media
where Platform="Instagram";

-- Q2. Total Engagement per Post
select Post_ID,(Likes+Comments+Shares) as Total_Engagement
from social_media;

-- Q3.Top 10 Performing Hashtags
select Hashtag,sum(Likes+Comments+Shares) as Total_Engagement
from social_media
where Platform="Instagram"
group by Hashtag
order by Total_Engagement desc
limit 10;

-- Q4. Best Content Type (Reels vs Posts)
select Content_Type,avg(Likes+Comments+Shares) as Avg_Engagement
from social_media
where Platform="Instagram"
group by Content_Type
order by Avg_Engagement desc;

-- Q5.Region-wise Performance
select Region,SUM(Views) AS Total_Views,
       SUM(Likes + Comments + Shares) AS Total_Engagement
FROM social_media
WHERE Platform = 'Instagram'
GROUP BY Region
ORDER BY Total_Engagement DESC;

-- Q6. Monthly Growth Trend
SELECT DATE_FORMAT(Post_Date, '%Y-%m') AS Month,
       SUM(Views) AS Total_Views,
       SUM(Likes + Comments + Shares) AS Engagement
FROM social_media
WHERE Platform = 'Instagram'
GROUP BY Month
ORDER BY Month;

-- Q7. High vs Low Engagement Posts
SELECT Engagement_Level,
       COUNT(*) AS Total_Posts
FROM social_media
WHERE Platform = 'Instagram'
GROUP BY Engagement_Level;

-- Q8. Engagement Rate
SELECT Post_ID,
       Views,
       (Likes + Comments + Shares) AS Engagement,
       ROUND((Likes + Comments + Shares) / Views * 100, 2) AS Engagement_Rate
FROM social_media
WHERE Platform = 'Instagram';

-- Q9. Top 5 Posts by Engagement Rate
SELECT Post_ID,
       ROUND((Likes + Comments + Shares) / Views * 100, 2) AS Engagement_Rate
FROM social_media
WHERE Platform = 'Instagram'
ORDER BY Engagement_Rate DESC
LIMIT 5;