package com.techwish.mvc;

import org.springframework.ai.tool.ToolCallbackProvider;
import org.springframework.ai.tool.method.MethodToolCallbackProvider;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.context.annotation.Bean;

import com.techwish.mvc.service.WeatherService;

@SpringBootApplication
public class MvcApplication {

	public static void main(String[] args) throws InterruptedException {
		SpringApplication.run(MvcApplication.class, "--spring.ai.mcp.server.mode=stdio");
		try {
			Thread.currentThread().join(); // Keep the main thread alive
		} catch (InterruptedException e) {
			Thread.currentThread().interrupt();
		}
	}

	@Bean
	public ToolCallbackProvider weatherTools(WeatherService weatherService) {
		return  MethodToolCallbackProvider.builder().toolObjects(weatherService).build();
	}

}
