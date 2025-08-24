# Spring AI MCP Weather Service

A Spring Boot application that provides weather-related services through the Model Context Protocol (MCP). This service exposes weather forecasting and alert functionality that can be consumed by MCP-compatible clients.

## Features

- Get weather forecast by latitude/longitude coordinates
- Get weather alerts for US states
- Exposed through MCP (Model Context Protocol)
- SSE (Server-Sent Events) transport support

## Prerequisites

- Java 21 or later
- Maven 3.9.6 or later
- Docker (optional, for containerized deployment)

## Getting Started

### Building the Application

```bash
mvn clean package
```

### Running Locally

1. Start the application:
   ```bash
   java -jar target/mvc-0.0.1-SNAPSHOT.jar
   ```

2. The server will start on port 8080

### Docker Deployment

1. Build the Docker image:
   ```bash
   docker build -t mvc-app .
   ```

2. Run the container:
   ```bash
   docker run -p 8080:8080 mvc-app
   ```

## API Endpoints

- **SSE Endpoint**: `http://localhost:8080/sse`
- **Health Check**: `http://localhost:8080/actuator/health`

## Available Tools

1. **getWeatherForecastByLocation**
   - Description: Get weather forecast for specific coordinates
   - Parameters:
     - latitude (double): Latitude coordinate
     - longitude (double): Longitude coordinate

2. **getAlerts**
   - Description: Get weather alerts for a US state
   - Parameters:
     - state (String): Two-letter US state code (e.g., CA, NY)

## Client Configuration

Add the following to your MCP client configuration (`mcp.json`):

```json
{
  "my-mcp-server-e414872a": {
    "url": "http://localhost:8080/sse",
    "type": "http"
  }
}
```

## Configuration

Configuration is managed through `application.properties`:

```properties
# Server Configuration
server.port=8080

# MCP Server Configuration
spring.ai.mcp.server.transport=SSE
spring.ai.mcp.server.enabled=true
spring.ai.mcp.server.name=my-weather-server
spring.ai.mcp.server.version=0.0.1
spring.ai.mcp.server.type=SYNC

# Logging Configuration
logging.level.root=INFO
logging.level.org.springframework.ai=DEBUG
logging.level.com.techwish=DEBUG
```

## Logs

Application logs are written to `./temp/mcp-weather-stdio-server.log` by default.

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.
