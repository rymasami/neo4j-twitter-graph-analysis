//arquivos json
MERGE (ru:Identificador {ru: "5218086"})
WITH ["tweets_coletados_154.json", "tweets_coletados_155.json", "tweets_coletados_156.json", "tweets_coletados_157.json", "tweets_coletados_158.json"] AS arquivos
UNWIND arquivos AS arquivo
CALL apoc.load.json(arquivo) YIELD value
UNWIND value.data AS tweet
MERGE (u:User {id: tweet.author_id})

//começar a criar nós
FOREACH (x IN CASE WHEN tweet.referenced_tweets IS NULL THEN [1] ELSE [] END |
MERGE (t:Tweet {id: tweet.id})
SET t.text = tweet.text
MERGE (u)-[:TUITOU]->(t)
)
FOREACH (ref IN tweet.referenced_tweets |
FOREACH (x IN CASE WHEN ref.type="retweeted" THEN [1] ELSE [] END |
MERGE (t:Retweet {id: tweet.id})
MERGE (u)-[:RETUITOU]->(t)
)

FOREACH (x IN CASE WHEN ref.type="quoted" THEN [1] ELSE [] END |
MERGE (t:Quoted {id: tweet.id})
MERGE (u)-[:CITOU]->(t)
)

FOREACH (x IN CASE WHEN ref.type="replied_to" THEN [1] ELSE [] END |
MERGE (t:Replied_to {id: tweet.id})
MERGE (u)-[:RESPONDEU]->(t)
)
)

//processo hashtag com a limpeza
WITH tweet
UNWIND coalesce(tweet.entities.hashtags, []) AS tagItem

WITH tweet,
apoc.text.replace(
apoc.text.clean(tagItem.tag),
'[^a-zA-Z0-9]',
''
) AS cleanTag

MERGE (h:Hashtag {tag: cleanTag})

WITH tweet, h
MATCH (t:Tweet {id: tweet.id})
MERGE (t)-[:POSSUI_HASHTAG]->(h)