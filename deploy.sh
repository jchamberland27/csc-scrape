#!/bin/bash

# Deploy script for CSC Scrape Docker container
# This script builds and runs the Docker container with a single command

set -e  # Exit on any error

echo "🚀 Starting CSC Scrape deployment..."

# Check if Docker is installed and running
if ! command -v docker &> /dev/null; then
    echo "❌ Docker is not installed. Please install Docker first."
    exit 1
fi

if ! docker info &> /dev/null; then
    echo "❌ Docker is not running. Please start Docker first."
    exit 1
fi

# Check if Docker Compose is available
if ! command -v docker-compose &> /dev/null && ! docker compose version &> /dev/null; then
    echo "❌ Docker Compose is not available. Please install Docker Compose."
    exit 1
fi

# Function to use docker-compose or docker compose
docker_compose_cmd() {
    if command -v docker-compose &> /dev/null; then
        docker-compose "$@"
    else
        docker compose "$@"
    fi
}

# Parse command line arguments
COMMAND=${1:-"up"}

case $COMMAND in
    "up"|"start")
        echo "📦 Building and starting the container..."
        docker_compose_cmd up --build -d
        echo "✅ Container started successfully!"
        echo "📋 To view logs, run: ./deploy.sh logs"
        echo "🛑 To stop the container, run: ./deploy.sh stop"
        ;;
    "down"|"stop")
        echo "🛑 Stopping the container..."
        docker_compose_cmd down
        echo "✅ Container stopped successfully!"
        ;;
    "restart")
        echo "🔄 Restarting the container..."
        docker_compose_cmd down
        docker_compose_cmd up --build -d
        echo "✅ Container restarted successfully!"
        ;;
    "logs")
        echo "📋 Showing container logs (press Ctrl+C to exit)..."
        docker_compose_cmd logs -f
        ;;
    "status")
        echo "📊 Container status:"
        docker_compose_cmd ps
        ;;
    "shell")
        echo "🐚 Opening shell in container..."
        docker_compose_cmd exec csc-scrape /bin/bash
        ;;
    "test")
        echo "🧪 Testing the hello world script immediately..."
        docker_compose_cmd exec csc-scrape python main.py
        ;;
    "build")
        echo "🔨 Building the container..."
        docker_compose_cmd build
        echo "✅ Container built successfully!"
        ;;
    "clean")
        echo "🧹 Cleaning up containers and images..."
        docker_compose_cmd down --rmi all --volumes --remove-orphans
        echo "✅ Cleanup completed!"
        ;;
    "help"|"-h"|"--help")
        echo "CSC Scrape Deployment Script"
        echo ""
        echo "Usage: ./deploy.sh [COMMAND]"
        echo ""
        echo "Commands:"
        echo "  up, start    Build and start the container (default)"
        echo "  down, stop   Stop and remove the container"
        echo "  restart      Restart the container"
        echo "  logs         Show container logs"
        echo "  status       Show container status"
        echo "  shell        Open shell in running container"
        echo "  test         Run the hello world script immediately"
        echo "  build        Build the container without starting"
        echo "  clean        Remove containers, images, and volumes"
        echo "  help         Show this help message"
        ;;
    *)
        echo "❌ Unknown command: $COMMAND"
        echo "Run './deploy.sh help' for usage information."
        exit 1
        ;;
esac