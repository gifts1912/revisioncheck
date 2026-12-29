FROM node:24-slim
RUN npm install -g --ignore-scripts revisioncheck-mcp@0.1.1
CMD ["revisioncheck-mcp", "mcp"]
