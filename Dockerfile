FROM node:24-alpine

WORKDIR /app

RUN npm install -g gongwen-official-document-format-redmast-mcp@latest

ENTRYPOINT ["redmast", "mcp"]
