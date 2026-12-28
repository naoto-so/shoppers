FROM --platform=linux/arm64 node:14.19.3 AS node

FROM --platform=linux/arm64 ruby:2.6.5

# Copy Node.js and npm
COPY --from=node /usr/local/bin/node /usr/local/bin/node
COPY --from=node /usr/local/lib/node_modules/npm /usr/local/lib/node_modules/npm

# Copy Yarn
COPY --from=node /opt/yarn-v1.22.19 /opt/yarn-v1.22.19

# Recreate npm and Yarn commands
RUN ln -sf ../lib/node_modules/npm/bin/npm-cli.js /usr/local/bin/npm \
    && ln -sf ../lib/node_modules/npm/bin/npx-cli.js /usr/local/bin/npx \
    && ln -sf /opt/yarn-v1.22.19/bin/yarn /usr/local/bin/yarn

# Install the Bundler version required by this project
RUN gem install bundler -v 2.1.4

WORKDIR /app
