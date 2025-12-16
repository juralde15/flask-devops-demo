# Image de base Python
FROM python:3.10-slim

# Dossier de travail dans le conteneur
WORKDIR /app

# Copier les dépendances
COPY requirements.txt .

# Installer les dépendances
RUN python -m pip install --upgrade pip
RUN python -m pip install -r requirements.txt

# Copier le reste du code
COPY . .

# Exposer le port 5000
EXPOSE 5000

# Commande pour lancer l'application
CMD ["python", "app.py"]
