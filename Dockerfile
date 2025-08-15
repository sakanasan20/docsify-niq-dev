FROM node:18-alpine

WORKDIR /app

RUN npm install -g docsify-cli

EXPOSE 3000

# 啟動時檢查 docs/index.html 是否存在，沒有就建立，且直接覆蓋詢問為 y
CMD [ "sh", "-c", "if [ ! -f docs/index.html ]; then mkdir -p docs && yes | docsify init docs; fi && docsify serve docs --port 3000" ]