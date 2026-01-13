# =============================================================================
# Stage 1: base - 基础依赖
# =============================================================================
FROM node:22-alpine AS base

WORKDIR /app

# 只复制 package 文件用于依赖安装
COPY package*.json ./

# =============================================================================
# Stage 2: builder - 构建阶段（安装所有依赖）
# =============================================================================
FROM base AS builder

# 安装所有依赖（包括 devDependencies）
RUN npm install

# 复制源代码
COPY src ./src
COPY tests ./tests

# =============================================================================
# Stage 3: development - 开发环境
# =============================================================================
FROM builder AS development

ENV NODE_ENV=development
ENV BUILD_STAGE=development

EXPOSE 8080

# 开发模式使用 --watch
CMD ["npm", "run", "dev"]

# =============================================================================
# Stage 4: test - 测试环境
# =============================================================================
FROM builder AS test

ENV NODE_ENV=test
ENV BUILD_STAGE=test

# 运行测试
CMD ["npm", "test"]

# =============================================================================
# Stage 5: production - 生产环境（精简版）
# =============================================================================
FROM base AS production

ENV NODE_ENV=production
ENV BUILD_STAGE=production

# 只安装生产依赖
RUN npm install --production

# 只复制必要的源代码
COPY src ./src

EXPOSE 8080

CMD ["npm", "start"]
