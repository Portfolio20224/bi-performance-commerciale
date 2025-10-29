import sqlite3
import pandas as pd

# Charger les CSV
produits = pd.read_csv("produits.csv")
clients = pd.read_csv("clients.csv")
commerciaux = pd.read_csv("commerciaux.csv")
ventes = pd.read_csv("ventes.csv")

# Connexion à la base SQLite (elle sera créée automatiquement)
conn = sqlite3.connect("commercial.db")

# Importer les DataFrames comme tables SQL
produits.to_sql("produits", conn, if_exists="replace", index=False)
clients.to_sql("clients", conn, if_exists="replace", index=False)
commerciaux.to_sql("commerciaux", conn, if_exists="replace", index=False)
ventes.to_sql("ventes", conn, if_exists="replace", index=False)

# Vérifier les tables créées
tables = conn.execute("SELECT name FROM sqlite_master WHERE type='table';").fetchall()
print("Tables dans la base :", tables)

conn.close()
