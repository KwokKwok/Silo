# 使用官方 Node.js 镜像作为基础镜像
FROM node:18-alpine

# 设置工作目录
WORKDIR /app

# 复制 package.json 和 pnpm-lock.yaml
COPY package.json pnpm-lock.yaml ./

# 使用 package.json 中指定的 pnpm 版本安装依赖
RUN npm install -g "$(node -p 'require("./package.json").packageManager')" \
    && pnpm install --frozen-lockfile

# 复制所有源代码
COPY . .

# 安装 serve 用于服务静态文件
RUN pnpm add serve

# 复制启动脚本
COPY start.sh /usr/local/bin/start.sh
RUN chmod +x /usr/local/bin/start.sh

# 暴露端口（根据您的前端应用实际使用的端口）
EXPOSE 3000

# 定义容器启动时执行的命令
CMD ["sh", "start.sh"]
