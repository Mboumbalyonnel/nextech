import psycopg

conn = psycopg.connect(
    host="127.0.0.1",
    port=5432,
    dbname="nextech",
    user="postgres",
    password="nextech2024"
)
print("Connexion reussie !")
conn.close()