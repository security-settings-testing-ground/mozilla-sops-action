# Checked the vulnerabilities in the image. The following ones affect this repository:
# CVE-2024-6119 7.5 HIGH apk / alpine/openssl / 3.1.4-r5
# npm / cross-spawn / 7.0.3
# It is a false positive; as
# the chain is: cross-spawn -> gts, eslint
# eslint used just for linting - no need for openssl
# gts used just as a dev dependency for sops setup
# node:22 statically links to their own shipped openssl.
# Approved, false positive.
FROM node:22-alpine

# Create app directory
WORKDIR /usr/src/app

# Install app dependencies
COPY package*.json ./

RUN npm install

# Bundle app source
COPY . .

# Build artifacts
RUN npm run build

EXPOSE 3000

# Run application
CMD [ "npm", "run", "start" ]
