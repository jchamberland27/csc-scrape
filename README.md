# CSC Scrape

Automate CSC schedule notification to make Brandon's life easier and get Matt and Jon to stop complaining about Google Calendar integration

## Features

- 🐳 Containerized Python application with Docker
- ⏰ Cron-based scheduling (runs daily at 9:00 AM)
- 🚀 One-command deployment
- 📋 Easy log monitoring
- 🧪 Immediate testing capability
- 🔒 Security-focused with non-root user

## Quick Start

### Prerequisites

- Docker and Docker Compose installed on your system

### Deployment

Deploy the application with a single command:

```bash
./deploy.sh
```

This will build and start the Docker container in the background.

## Usage

### Available Commands

```bash
./deploy.sh [COMMAND]
```

| Command | Description |
|---------|-------------|
| `up` or `start` | Build and start the container (default) |
| `down` or `stop` | Stop and remove the container |
| `restart` | Restart the container |
| `logs` | Show container logs (real-time) |
| `status` | Show container status |
| `shell` | Open shell in running container |
| `test` | Run the hello world script immediately |
| `build` | Build the container without starting |
| `clean` | Remove containers, images, and volumes |
| `help` | Show help message |

### Examples

```bash
# Start the service
./deploy.sh up

# View logs in real-time
./deploy.sh logs

# Test the script immediately (without waiting for cron)
./deploy.sh test

# Stop the service
./deploy.sh stop

# Clean up everything
./deploy.sh clean
```

## Configuration

### Scheduling

The application is configured to run daily at 9:00 AM. To change the schedule, modify the cron expression in the `Dockerfile`:

```dockerfile
# Current: Run daily at 9:00 AM
RUN echo "0 9 * * * appuser cd /app && python main.py >> /var/log/cron.log 2>&1" > /etc/cron.d/hello-world-cron

# Examples:
# Every hour: "0 * * * * appuser cd /app && python main.py >> /var/log/cron.log 2>&1"
# Every 30 minutes: "*/30 * * * * appuser cd /app && python main.py >> /var/log/cron.log 2>&1"
# Weekly on Mondays at 9 AM: "0 9 * * 1 appuser cd /app && python main.py >> /var/log/cron.log 2>&1"
```

### Application Logic

The main application logic is in `app/main.py`. Currently, it's a simple "Hello World" script that outputs a message with a timestamp.

## Project Structure

```
.
├── app/
│   ├── main.py          # Main Python application
│   └── test.sh          # Test script for immediate execution
├── deploy.sh            # Deployment script
├── docker-compose.yml   # Docker Compose configuration
├── Dockerfile           # Docker image definition
├── requirements.txt     # Python dependencies
└── README.md           # This file
```

## Development

### Local Testing

To test the Python script locally without Docker:

```bash
cd app
python main.py
```

### Modifying the Application

1. Edit `app/main.py` with your application logic
2. Update `requirements.txt` if you add new dependencies
3. Rebuild and restart: `./deploy.sh restart`

### Logs

View application logs:
```bash
./deploy.sh logs
```

The logs include both cron execution logs and application output.

## Troubleshooting

### Container won't start
- Check if Docker is running: `docker info`
- Check for port conflicts: `./deploy.sh status`
- View build logs: `./deploy.sh build`

### Cron not running
- Check cron status in container: `./deploy.sh shell` then `service cron status`
- Verify cron logs: `./deploy.sh logs`

### Application errors
- Test script immediately: `./deploy.sh test`
- Check Python errors in logs: `./deploy.sh logs`

## License

See the [LICENSE](LICENSE) file for details.
