# describing the version of the environment I want. This specifically is a lightweight version of NodeJS, which I used to create a custom server
FROM node:22-alpine

# Add a healthcheck to monitor the process
HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
  CMD node -e "require('http').get('http://localhost:3000', (r) => {if (r.statusCode !== 200) throw new Error(r.statusCode)})"

# commands specifically for nodejs. Know how to set up your own 'server' and modify this as neccessary
# prob could also do COPY package*.json
COPY package.json package-lock.json ./
RUN npm ci --only=production

# copy all files to docker image
# workdir is optional, and if one wanted to change where CMD starts i think. is optional
# WORKDIR /folder
COPY . .

# environment is production, and localhost port is 3000
ENV NODE_ENV=production
# ENV PATH="/home/software/bin:${PATH}" // add env path
EXPOSE 3000

# turn on server and leave until someone turns this thing off / is forced to be turned off / smth weird happens
CMD ["node", "server.js"]