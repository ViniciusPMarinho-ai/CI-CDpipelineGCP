# Define a base (ex: Node.js, Python, Java)
FROM node:18-alpine

# Define onde os arquivos ficarão dentro do servidor
WORKDIR /usr/src/app

# Instala as dependências da aplicação
COPY package*.json ./
RUN npm install

# Copia o código fonte
COPY . .

# Expõe a porta de acesso
EXPOSE 8080

# Inicia a aplicação
CMD [ "node", "app.js" ]