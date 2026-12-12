# The Diamond Exch API MCP server in a container, over stdio:
#   docker build -t diamondexchapi-mcp .
#   docker run -i --rm -e DIAMONDEXCHAPI_KEY=fg_test_... diamondexchapi-mcp
# Without DIAMONDEXCHAPI_KEY only the documentation tools work.
FROM node:22-alpine
WORKDIR /app
COPY package.json ./
RUN npm install --omit=dev --no-audit --no-fund
COPY src ./src
USER node
ENTRYPOINT ["node", "src/stdio.js"]
