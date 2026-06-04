#etapa 1 build
FROM node:20-alpine AS builder

#definir el directorio de trabajo

WORKDIR /app

COPY package*.json ./

#instalar dependencias 
RUN npm ci 

#copiar el resto de los archivos
COPY . .

RUN npm run build

#etapa 2 run(imagen final)
FROM node:20-alpine

#definir el directorio de trabajo
WORKDIR /app

#activar optimizaciones de rendimiento 
ENV NODE_ENV=production

COPY package*.json ./

#instalar solo dependencias de producción
RUN npm ci --omit=dev

COPY --from=builder /app/dist ./dist

CMD ["node", "dist/main.js"]