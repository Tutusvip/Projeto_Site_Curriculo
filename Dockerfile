# Usa a imagem oficial do Nginx como base
FROM nginx:latest

# Define o diretório de trabalho dentro do contêiner
WORKDIR /usr/share/nginx/html

# Remove a página de boas-vindas padrão do Nginx
RUN rm -rf ./*

# Copia todo o conteúdo do seu projeto (o contexto atual, '.') 
# para o diretório de publicação do Nginx dentro do contêiner
# Isso inclui: index.html, script.js, style.css, assets/, .dockerignore, etc.
COPY . .

# Expõe a porta 80, que é a porta padrão do Nginx
EXPOSE 80

# O comando padrão para iniciar o Nginx já está na imagem base, 
# então não precisamos de um CMD aqui.