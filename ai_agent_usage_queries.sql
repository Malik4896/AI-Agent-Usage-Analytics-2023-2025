#select the total user ai agent
SELECT COUNT(*) AS total_users FROM ai_agent_data;

#select the duplicate values
SELECT DISTINCT ai_tool FROM ai_agent_data;

#Country-wise Usage
SELECT country, COUNT(*) AS users
FROM ai_agent_data
GROUP BY country
ORDER BY users DESC;

#Most Popular AI Tools
SELECT ai_tool, COUNT(*) AS usage_count
FROM ai_agent_data
GROUP BY ai_tool
ORDER BY usage_count DESC
LIMIT 5;

#Professional vs AI Usage
SELECT profession, COUNT(*) AS total_usage
FROM ai_agent_data
GROUP BY profession
ORDER BY total_usage DESC;

#Average Session Time by Tool
SELECT ai_tool, AVG(session_time) AS session_time
FROM ai_agent_data
GROUP BY ai_tool
ORDER BY session_time DESC;

#Satisfaction Analysis
SELECT ai_tool, AVG(satisfaction_score) AS avg_satisfaction
FROM ai_agent_data
GROUP BY ai_tool
ORDER BY avg_satisfaction DESC;

#Power Users
SELECT user_id, COUNT(*) AS usage_frequency
FROM ai_agent_data
GROUP BY user_id
HAVING usage_frequency > 10
ORDER BY usage_frequency DESC;

#High Satisfaction Users
SELECT *
FROM ai_agent_data
WHERE satisfaction_score > 4;

#Correlation Insight
SELECT 
    CASE 
        WHEN session_time < 30 THEN 'Low'
        WHEN session_time BETWEEN 30 AND 60 THEN 'Medium'
        ELSE 'High'
    END AS session_category,
    AVG(satisfaction_score) AS satisfaction_score
FROM ai_agent_data
GROUP BY session_category;

#Top 3 Countries Using Each AI Tool
SELECT ai_tool, country, COUNT(*) AS usage_count
FROM ai_agent_data
GROUP BY ai_tool, country
ORDER BY ai_tool, usage_count DESC;

#Daily Usage Trend
SELECT date, COUNT(*) AS daily_usage
FROM ai_agent_data
GROUP BY date
ORDER BY date;

#Usage Frequency Distribution
SELECT usage_frequency, COUNT(*) AS count
FROM ai_agent_data
GROUP BY usage_frequency;

#Age Group Analysis
SELECT 
    CASE 
        WHEN age < 25 THEN 'Young'
        WHEN age BETWEEN 25 AND 40 THEN 'Adult'
        ELSE 'Senior'
    END AS age_group,
    COUNT(*) AS users
FROM ai_agent_data
GROUP BY age_group;

#Most Engaged Users
SELECT user_id, AVG(session_time) AS avg_time
FROM ai_agent_data
GROUP BY user_id
ORDER BY avg_time DESC
LIMIT 10;

#Satisfaction vs Usage Type
SELECT usage_type, AVG(satisfaction_score) AS avg_score
FROM ai_agent_data
GROUP BY usage_type
ORDER BY avg_score DESC;