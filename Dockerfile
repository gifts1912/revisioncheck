FROM node:24-slim
RUN npm install -g --ignore-scripts revisioncheck-mcp@0.1.3
CMD ["revisioncheck-mcp", "mcp"]
