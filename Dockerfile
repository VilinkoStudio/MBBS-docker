FROM node:18
WORKDIR /app
RUN npm i -g mbbs --registry=https://registry.npmmirror.com

EXPOSE 884
ENV APP_DB=bbs
ENV APP_ADMIN_PASSWORD=Password

CMD mbbs serve --db $APP_DB --set-admin-password $APP_ADMIN_PASSWORD
