MATCH (ru:Identificador {ru:"5218086"})
MATCH (u:User)-[r:TUITOU|RETUITOU]->(t)
WITH ru, u, count(t) AS totalTweets, collect({rel: r, msg: t}) AS atividades
ORDER BY totalTweets DESC
LIMIT 10
UNWIND atividades AS act
RETURN u, act.rel, act.msg, ru