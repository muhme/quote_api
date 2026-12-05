# same major version as production (CentOS Stream 10, dnf nodejs/npm: Node.js 22, npm 10)
FROM node:22-slim

# like to have some utilities for working
RUN apt-get update && apt-get install -y htop net-tools vim

# use non-root user
USER node

# create app directory
RUN mkdir -p /home/node/app
WORKDIR /home/node/app

# bind to all network interfaces so that it can be mapped to the host OS
# other useful ENV variables are:
#   DEBUG=loopback:connector:*
#   NODE_ENV=production
ENV HOST=0.0.0.0 PORT=3000 NODE_ENV=development
EXPOSE ${PORT}

# Install node_modules inside the container for its own platform (linux),
#   as e.g. TypeScript 7 ships platform-specific native binaries and the
#   host's (e.g. macOS) node_modules cannot be used. docker-compose.yml
#   keeps this directory in an anonymous volume, hidden from the bind mount.
COPY --chown=node:node package.json package-lock.json ./
RUN npm ci

# CMD [ "node", "--trace-warnings", "." ]
CMD [ "node", "." ]

# CMD [ "sleep", "1000000" ]
