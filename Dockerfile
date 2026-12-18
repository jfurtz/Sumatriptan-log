FROM node:20-alpine AS libs
WORKDIR /build
RUN npm init -y >/dev/null && npm install jspdf@2.5.1 --omit=dev

FROM node:20-alpine
WORKDIR /app
ENV NODE_ENV=production PORT=3000 DATA_DIR=/data
COPY server.js ./
COPY public ./public
COPY --from=libs /build/node_modules/jspdf/dist/jspdf.umd.min.js ./public/jspdf.umd.min.js
VOLUME /data
EXPOSE 3000
CMD ["node", "server.js"]
