package com.example.moviereviewplatform.service;

import com.example.moviereviewplatform.repository.MovieSearchRepository.MovieSummary;
import com.fasterxml.jackson.annotation.JsonProperty;
import java.time.Duration;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.HttpStatus;
import org.springframework.http.client.SimpleClientHttpRequestFactory;
import org.springframework.stereotype.Service;
import org.springframework.web.client.RestClient;
import org.springframework.web.client.RestClientException;
import org.springframework.web.server.ResponseStatusException;

@Service
public class MovieRatingService {
    private final RestClient client;
    private final String apiKey;

    // Load the key from configuration and set timeouts for OMDb requests.
    public MovieRatingService(@Value("${OMDB_API_KEY:}") String apiKey) {
        this.apiKey = apiKey;
        SimpleClientHttpRequestFactory requestFactory = new SimpleClientHttpRequestFactory();
        requestFactory.setConnectTimeout(Duration.ofSeconds(5));
        requestFactory.setReadTimeout(Duration.ofSeconds(10));
        this.client = RestClient.builder()
                .baseUrl("https://www.omdbapi.com")
                .requestFactory(requestFactory)
                .build();
    }

    // Look up the selected movie's IMDb rating through OMDb.
    public ImdbRating getImdbRating(MovieSummary movie) {
        if (apiKey.isBlank()) {
            throw new ResponseStatusException(HttpStatus.SERVICE_UNAVAILABLE, "OMDb API key is not configured");
        }

        OmdbResponse response;
        try {
            // Match by title and, when available, release year.
            response = client.get()
                    .uri(builder -> {
                        builder.path("/").queryParam("apikey", "{key}")
                                .queryParam("t", "{title}").queryParam("type", "movie");
                        if (movie.releaseYear() != null) {
                            builder.queryParam("y", "{year}");
                            return builder.build(apiKey, movie.title(), movie.releaseYear());
                        }
                        return builder.build(apiKey, movie.title());
                    })
                    .retrieve()
                    .body(OmdbResponse.class);
        } catch (RestClientException ex) {
            throw new ResponseStatusException(HttpStatus.BAD_GATEWAY, "Unable to retrieve rating from OMDb");
        }

        // Distinguish a missing movie from provider errors and malformed responses.
        if (response == null || response.response() == null) {
            throw new ResponseStatusException(HttpStatus.BAD_GATEWAY, "Invalid response from OMDb");
        }
        if ("False".equalsIgnoreCase(response.response())) {
            if ("Movie not found!".equalsIgnoreCase(response.error())) {
                throw new ResponseStatusException(HttpStatus.NOT_FOUND, "Movie not found on OMDb");
            }
            throw new ResponseStatusException(HttpStatus.BAD_GATEWAY, "OMDb could not complete the request");
        }
        if (!"True".equalsIgnoreCase(response.response()) || response.imdbId() == null
                || response.title() == null || response.year() == null
                || response.imdbRating() == null || response.imdbVotes() == null) {
            throw new ResponseStatusException(HttpStatus.BAD_GATEWAY, "Invalid response from OMDb");
        }
        return new ImdbRating("IMDb via OMDb", response.imdbId(), response.title(), response.year(),
                availableValue(response.imdbRating()), availableValue(response.imdbVotes()));
    }

    // OMDb uses "N/A" when a rating or vote count is unavailable.
    private static String availableValue(String value) {
        return "N/A".equalsIgnoreCase(value) ? null : value;
    }

    // Response returned to our API clients.
    public record ImdbRating(String source, String imdbId, String title, String year,
                             String rating, String votes) {
    }

    // Fields read from OMDb's JSON response.
    public record OmdbResponse(@JsonProperty("Response") String response,
                               @JsonProperty("Error") String error,
                               @JsonProperty("Title") String title,
                               @JsonProperty("Year") String year,
                               @JsonProperty("imdbID") String imdbId,
                               @JsonProperty("imdbRating") String imdbRating,
                               @JsonProperty("imdbVotes") String imdbVotes) {
    }
}
