# 使用官方 Playwright 镜像，内置了 Node.js 和浏览器依赖
FROM mcr.microsoft.com/playwright:v1.45.0-jammy

# 设置工作目录
WORKDIR /app

# 复制 package.json 和 lock 文件
COPY package*.json ./

# 安装项目依赖
RUN npm install

# 安装 Playwright 的 Chromium 浏览器
RUN npx playwright install chromium

# 复制项目所有源代码
COPY . .

# 暴露后端端口
EXPOSE 3000

# 启动命令
CMD ["node", "server.js"]
