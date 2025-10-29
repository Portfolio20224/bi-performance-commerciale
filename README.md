# 📊 Projet : Analyse de performance commerciale d’une entreprise fictive

## 🧩 Objectif du projet

Ce projet a pour but de démontrer la capacité à **analyser des données commerciales**, à **structurer un flux ETL**, et à **communiquer les résultats de manière claire et exploitable**.

L’entreprise fictive étudiée cherche à :

* Identifier ses **produits les plus rentables** 🏆
* Suivre la **performance individuelle des commerciaux** 👨‍💼👩‍💼
* Déterminer les **forces et faiblesses par catégorie de produits** 📈
* Mettre en évidence des **tendances mensuelles** dans le chiffre d’affaires 💶

---

## 🖼️ Aperçu du rapport Power BI

### Page 1 — Vue globale
![Vue globale du tableau de bord](powerbi/screenshots/vue_globale.PNG) 

### Page 2 — Produits
![Analyse produits](powerbi/screenshots/page_produits.PNG)

### Page 3 — Commerciaux
![Performance des commerciaux](powerbi/screenshots/page_commerciaux.PNG)



---

## 🗂️ Structure du projet

```
projet_performance_commerciale/
│
├── data/                → jeux de données bruts
│   ├── clients.csv
│   ├── produits.csv
│   ├── commerciaux.csv
│   └── ventes.csv
│
├── sql/                 → requête SQL pour analyses
│
├── powerbi/             → rapport Power BI interactif
│   └── performance_company.pbix
│
└── README.md
```
---

## 🧰 Outils et technologies

| Outil                                | Usage                                               |
| ------------------------------------ | --------------------------------------------------- |
| **Power BI Desktop**                 | Création du modèle de données et du tableau de bord |
| **Python (pandas, matplotlib)**      | Analyses complémentaires et visualisations radar    |
| **SQL (SQLite)**                     | Pré-calculs analytiques                |

---

## 🚀 Comment exécuter le projet

### 1. Cloner le dépôt

```bash
 git clone git@github.com:Portfolio20224/bi-performance-commerciale.git
 cd projet_performance_commerciale
```

### 2. Générer la base à partir des CSV

```bash
python sql/create_db_from_csv.py
```

### 3. Ouvrir le rapport Power BI

* Ouvre `powerbi/performance_commerciale.pbix`
* Rafraîchis les connexions aux fichiers `data/*.csv`
