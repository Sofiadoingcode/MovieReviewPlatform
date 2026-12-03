package com.example.moviereviewplatform.service;

import com.example.moviereviewplatform.database.DataAccess.AverageRating;
import com.example.moviereviewplatform.database.DataAccess.Genre;
import com.example.moviereviewplatform.database.DataAccess.MovieDetails;
import com.example.moviereviewplatform.database.DataAccess.MovieReview;
import com.example.moviereviewplatform.database.DataAccess.Person;
import java.math.RoundingMode;
import java.time.Duration;
import java.util.List;
import java.util.Optional;
import java.util.UUID;
import java.util.stream.Collectors;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.MediaType;
import org.springframework.http.client.SimpleClientHttpRequestFactory;
import org.springframework.stereotype.Service;
import org.springframework.web.client.RestClient;
import org.springframework.web.client.RestClientException;

@Service
public class AiSummaryService {
    private static final Logger log = LoggerFactory.getLogger(AiSummaryService.class);
    private static final int MAX_SUMMARY_LENGTH = 1000;

    private final RestClient client;
    private final String model;

    @Value("${app.ai.api-key:}")
    private String apiKey;

    public AiSummaryService(@Value("${app.ai.base-url:https://opencode.ai/zen/go/v1}") String baseUrl,
                            @Value("${app.ai.model:deepseek-v4.1-flash}") String model) {
        this.model = model;
        SimpleClientHttpRequestFactory requestFactory = new SimpleClientHttpRequestFactory();
        requestFactory.setConnectTimeout(Duration.ofSeconds(5));
        requestFactory.setReadTimeout(Duration.ofSeconds(90));
        this.client = RestClient.builder()
                .baseUrl(baseUrl)
                .requestFactory(requestFactory)
                .build();
    }

    public Optional<GeneratedSummary> generate(MovieDetails movie, AverageRating rating, List<MovieReview> reviews) {
        try {
            ChatResponse response = client.post()
                    .uri("/chat/completions")
                    .contentType(MediaType.APPLICATION_JSON)
                    .headers(headers -> {
                        headers.set("x-opencode-session", UUID.randomUUID().toString());
                        if (!apiKey.isBlank()) {
                            headers.setBearerAuth(apiKey);
                        }
                    })
                    .body(new ChatRequest(model, List.of(new ChatMessage("user", promptFor(movie, rating, reviews))), false))
                    .retrieve()
                    .body(ChatResponse.class);
            return clean(response == null || response.choices() == null || response.choices().isEmpty()
                    ? null : response.choices().get(0).message().content())
                    .map(summary -> new GeneratedSummary(summary, model));
        } catch (RestClientException ex) {
            log.warn("Could not generate an AI summary with model {} ({}); serving the movie without one",
                    model, ex.getMessage());
            return Optional.empty();
        }
    }

    private static String promptFor(MovieDetails movie, AverageRating rating, List<MovieReview> reviews) {
        StringBuilder prompt = new StringBuilder("""
                You write short, spoiler-free summaries for a movie review platform.
                Summarize the movie below in two or three plain sentences.
                Use only the details given; do not invent plot points.
                Where user ratings or reviews are given, reflect how audiences received the movie.
                Reply with the summary text only, without quotes or preamble.

                """);
        prompt.append("Title: ").append(movie.title());
        if (movie.releaseYear() != null) {
            prompt.append(" (").append(movie.releaseYear()).append(')');
        }
        prompt.append('\n');
        if (movie.description() != null && !movie.description().isBlank()) {
            prompt.append("Description: ").append(movie.description()).append('\n');
        }
        if (!movie.genres().isEmpty()) {
            prompt.append("Genres: ")
                    .append(movie.genres().stream().map(Genre::name).collect(Collectors.joining(", ")))
                    .append('\n');
        }
        if (!movie.actors().isEmpty()) {
            prompt.append("Starring: ")
                    .append(movie.actors().stream().limit(5).map(Person::name)
                            .collect(Collectors.joining(", ")))
                    .append('\n');
        }
        if (rating != null && rating.averageRating() != null) {
            prompt.append("Average user rating: ")
                    .append(rating.averageRating().setScale(1, RoundingMode.HALF_UP)).append("/10\n");
        }
        if (!reviews.isEmpty()) {
            prompt.append("User reviews:\n");
            for (MovieReview review : reviews) {
                String text = review.text() == null ? "" : review.text();
                prompt.append("- ").append(review.rating()).append("/10: ")
                        .append(text.length() > 300 ? text.substring(0, 300) : text).append('\n');
            }
        }
        return prompt.toString();
    }

    private static Optional<String> clean(String text) {
        if (text == null || text.isBlank()) {
            return Optional.empty();
        }
        String cleaned = text.strip().replaceAll("\\s+", " ");
        if (cleaned.length() > 1 && cleaned.startsWith("\"") && cleaned.endsWith("\"")) {
            cleaned = cleaned.substring(1, cleaned.length() - 1).strip();
        }
        if (cleaned.length() > MAX_SUMMARY_LENGTH) {
            cleaned = cleaned.substring(0, MAX_SUMMARY_LENGTH);
        }
        return cleaned.isBlank() ? Optional.empty() : Optional.of(cleaned);
    }

    public record GeneratedSummary(String summary, String model) {
    }

    private record ChatRequest(String model, List<ChatMessage> messages, boolean stream) {
    }

    private record ChatMessage(String role, String content) {
    }

    private record ChatResponse(List<Choice> choices) {
    }

    private record Choice(ChatMessage message) {
    }
}
