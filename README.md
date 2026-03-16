# Twitter Graph Analysis with Neo4j

Projeto desenvolvido para a disciplina de Banco de Dados NoSQL utilizando o banco de dados orientado a grafos Neo4j.

## 📊 Objetivo

Construir e analisar um banco de dados em grafo a partir de um conjunto de dados de tweets coletados da plataforma Twitter (X), utilizando consultas Cypher para explorar relacionamentos entre usuários, mensagens e hashtags.

## 🧠 Tecnologias utilizadas

* Neo4j
* Cypher Query Language
* APOC Library
* JSON Dataset

## 🗂 Estrutura do projeto

```
neo4j-analysis
│
├── data
│   ├── tweets_coletados_154.json
│   ├── tweets_coletados_155.json
│   ├── tweets_coletados_156.json
│   ├── tweets_coletados_157.json
│   ├── tweets_coletados_158.json
│
├── queries
│   ├── questao1.cypher
│   ├── questao2.cypher
│   └── questao3.cypher
│
└── README.md
```

## 🔎 Modelagem do Grafo

O banco de dados foi modelado com os seguintes nós:

* User
* Tweet
* Retweet
* Quoted
* Replied_to
* Hashtag

Relacionamentos principais:

* (User)-[:TUITOU]->(Tweet)
* (User)-[:RETUITOU]->(Retweet)
* (Tweet)-[:POSSUI_HASHTAG]->(Hashtag)

## 📌 Análises realizadas

### Questão 1

Importação dos dados JSON e criação do grafo contendo usuários, mensagens e hashtags.

### Questão 2

Identificação da hashtag presente em todas as mensagens originais da base de dados.

### Questão 3

Análise dos usuários mais ativos considerando tweets e retweets.

## 👨‍💻 Autor

Ryan
RU: 5218086
