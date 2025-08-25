# Imagen base
FROM python:3.11-slim

# Crear carpeta de la app
WORKDIR /app

# Copiar dependencias e instalarlas
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copiar la app
COPY . .

# Exponer el puerto
EXPOSE 5000

# Comando de arranque
CMD ["python", "app.py"]