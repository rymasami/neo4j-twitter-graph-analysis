MATCH (ru:Identificador {ru: "5218086"})
WITH ru
MATCH (t:Tweet)
WITH ru, count(t) AS totalDeTweets
MATCH (h:Hashtag)<-[r:POSSUI_HASHTAG]-(msg:Tweet)
WITH ru, h, totalDeTweets, count(msg) AS tweetsComEssaHashtag
WHERE tweetsComEssaHashtag = totalDeTweets
MATCH (h)<-[r:POSSUI_HASHTAG]-(msg:Tweet)
RETURN h, r, msg, ru
LIMIT 15