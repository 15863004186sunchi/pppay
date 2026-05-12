#!/bin/bash

# =================================================================
# plus-papay Docker 管理脚本
# =================================================================

# 颜色定义
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# 检查 docker-compose 命令
if ! command -v docker-compose &> /dev/null
then
    DOCKER_COMPOSE="docker compose"
else
    DOCKER_COMPOSE="docker-compose"
fi

usage() {
    echo "使用方法: $0 {start|stop|restart|status|logs|build|clean}"
    echo "  start   : 启动服务"
    echo "  stop    : 停止服务"
    echo "  restart : 重启服务"
    echo "  status  : 查看容器运行状态"
    echo "  logs    : 查看实时运行日志"
    echo "  build   : 重新构建并启动服务"
    echo "  clean   : 停止并删除容器、网络及镜像"
    exit 1
}

case "$1" in
    start)
        echo -e "${GREEN}正在启动服务...${NC}"
        $DOCKER_COMPOSE up -d
        ;;
    stop)
        echo -e "${YELLOW}正在停止服务...${NC}"
        $DOCKER_COMPOSE stop
        ;;
    restart)
        echo -e "${GREEN}正在重启服务...${NC}"
        $DOCKER_COMPOSE restart
        ;;
    status)
        $DOCKER_COMPOSE ps
        ;;
    logs)
        echo -e "${YELLOW}正在连接实时日志 (Ctrl+C 退出)...${NC}"
        $DOCKER_COMPOSE logs -f app
        ;;
    build)
        echo -e "${GREEN}正在重新构建镜像并启动...${NC}"
        $DOCKER_COMPOSE up -d --build
        ;;
    clean)
        echo -e "${RED}正在清理所有容器和相关网络...${NC}"
        $DOCKER_COMPOSE down --rmi all
        ;;
    *)
        usage
        ;;
esac
