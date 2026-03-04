FROM python:3.11-slim

# Define o diretório de trabalho
WORKDIR /app

# Copia os arquivos de dependências
COPY requirements.txt .

# Instala as dependências
RUN pip install --no-cache-dir -r requirements.txt

# Copia todo o código do projeto
COPY . .

# Define variáveis de ambiente
ENV PYTHONUNBUFFERED=1

# Expõe a porta do servidor
EXPOSE 8000

# Comando para iniciar o servidor
CMD ["python", "server/server.py"]
