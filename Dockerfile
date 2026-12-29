FROM node:24-slim
RUN npm install -g --ignore-scripts revisioncheck-mcp@0.1.2
CMD ["revisioncheck-mcp", "mcp"]
