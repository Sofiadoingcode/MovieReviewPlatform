package com.example.moviereviewplatform.controller;

import com.example.moviereviewplatform.support.DatabaseIntegrationTest;
import com.example.moviereviewplatform.entity.User;
import com.example.moviereviewplatform.repository.UserRepository;
import com.jayway.jsonpath.JsonPath;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.ValueSource;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.boot.webmvc.test.autoconfigure.AutoConfigureMockMvc;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.mock.web.MockHttpServletResponse;
import org.springframework.security.oauth2.jose.jws.MacAlgorithm;
import org.springframework.security.oauth2.jwt.JwsHeader;
import org.springframework.security.oauth2.jwt.Jwt;
import org.springframework.security.oauth2.jwt.JwtClaimsSet;
import org.springframework.security.oauth2.jwt.JwtDecoder;
import org.springframework.security.oauth2.jwt.JwtEncoder;
import org.springframework.security.oauth2.jwt.JwtEncoderParameters;
import org.springframework.test.web.servlet.MockMvc;
import org.springframework.test.web.servlet.ResultActions;

import java.time.Duration;
import java.time.Instant;

import static org.assertj.core.api.Assertions.assertThat;
import static org.springframework.http.MediaType.APPLICATION_JSON;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

@SpringBootTest
@AutoConfigureMockMvc
class AuthControllerTest extends DatabaseIntegrationTest {

    @Autowired
    private MockMvc mockMvc;

    @Autowired
    private UserRepository userRepository;

    @Autowired
    private PasswordEncoder passwordEncoder;

    @Autowired
    private JwtDecoder jwtDecoder;

    @Autowired
    private JwtEncoder jwtEncoder;

    @BeforeEach
    void clearUsers() {
        userRepository.deleteAll();
    }

    @Test
    void registerReturnsCreatedWithTokenForThatUsername() throws Exception {
        // Act
        String body = register("{\"username\":\"alice\",\"password\":\"correct-horse\"}")
                .andExpect(status().isCreated())
                .andReturn().getResponse().getContentAsString();

        // Assert
        String token = JsonPath.read(body, "$.token");
        assertThat(jwtDecoder.decode(token).getSubject()).isEqualTo("alice");
    }

    @Test
    void registerStoresBcryptHashInsteadOfPlainPassword() throws Exception {
        // Act
        register("{\"username\":\"alice\",\"password\":\"correct-horse\"}")
                .andExpect(status().isCreated());

        // Assert
        User saved = userRepository.findByUsername("alice").orElseThrow();
        assertThat(saved.getPasswordHash()).isNotEqualTo("correct-horse").startsWith("$2");
        assertThat(passwordEncoder.matches("correct-horse", saved.getPasswordHash())).isTrue();
    }

    @Test
    void registerRejectsTakenUsernameWithConflict() throws Exception {
        // Arrange
        register("{\"username\":\"alice\",\"password\":\"correct-horse\"}")
                .andExpect(status().isCreated());

        // Act + Assert
        register("{\"username\":\"alice\",\"password\":\"other-password\"}")
                .andExpect(status().isConflict());
        assertThat(userRepository.count()).isEqualTo(1);
    }

    @ParameterizedTest
    @ValueSource(strings = {
            "{\"password\":\"correct-horse\"}",
            "{\"username\":\"\",\"password\":\"correct-horse\"}",
            "{\"username\":\"   \",\"password\":\"correct-horse\"}",
            "{\"username\":\"alice\"}",
            "{\"username\":\"alice\",\"password\":\"\"}"
    })
    void registerRejectsMissingOrBlankFieldsWithBadRequest(String json) throws Exception {
        // Act + Assert
        register(json).andExpect(status().isBadRequest());
        assertThat(userRepository.count()).isZero();
    }

    @ParameterizedTest
    @ValueSource(ints = {2, 101})
    void registerRejectsUsernameOutsideThreeToHundredCharacters(int length) throws Exception {
        register(registerJson("a".repeat(length), "correct-horse")).andExpect(status().isBadRequest());
    }

    @ParameterizedTest
    @ValueSource(ints = {3, 100})
    void usernameOfThreeAndHundredCharactersPassesValidation(int length) throws Exception {
        // not 400: the request reaches AuthService.register, whose outcome is covered above
        int status = register(registerJson("a".repeat(length), "correct-horse"))
                .andReturn().getResponse().getStatus();
        assertThat(status).isNotEqualTo(400);
    }

    @Test
    void registerRejectsPasswordOfSevenCharacters() throws Exception {
        register(registerJson("alice", "1234567")).andExpect(status().isBadRequest());
    }

    @Test
    void passwordOfEightCharactersPassesValidation() throws Exception {
        int status = register(registerJson("alice", "12345678"))
                .andReturn().getResponse().getStatus();
        assertThat(status).isNotEqualTo(400);
    }

    @Test
    void loginReturnsTokenWithUsernameSubjectAndOneHourLifetime() throws Exception {
        // Arrange
        saveUser("alice", "correct-horse");

        // Act
        String body = login("{\"username\":\"alice\",\"password\":\"correct-horse\"}")
                .andExpect(status().isOk())
                .andReturn().getResponse().getContentAsString();

        // Assert
        Jwt jwt = jwtDecoder.decode(JsonPath.read(body, "$.token"));
        assertThat(jwt.getSubject()).isEqualTo("alice");
        assertThat(Duration.between(jwt.getIssuedAt(), jwt.getExpiresAt())).isEqualTo(Duration.ofHours(1));
    }

    @Test
    void loginRejectsWrongPasswordWithUnauthorized() throws Exception {
        saveUser("alice", "correct-horse");

        login("{\"username\":\"alice\",\"password\":\"wrong-password\"}")
                .andExpect(status().isUnauthorized());
    }

    @Test
    void loginGivesSameResponseForUnknownUsernameAndWrongPassword() throws Exception {
        // Arrange
        saveUser("alice", "correct-horse");

        // Act
        MockHttpServletResponse wrongPassword = login("{\"username\":\"alice\",\"password\":\"wrong-password\"}")
                .andReturn().getResponse();
        MockHttpServletResponse unknownUser = login("{\"username\":\"nobody\",\"password\":\"wrong-password\"}")
                .andReturn().getResponse();

        // Assert
        assertThat(unknownUser.getStatus()).isEqualTo(401).isEqualTo(wrongPassword.getStatus());
        assertThat(unknownUser.getContentAsString()).isEqualTo(wrongPassword.getContentAsString());
    }

    @ParameterizedTest
    @ValueSource(strings = {
            "{\"password\":\"correct-horse\"}",
            "{\"username\":\"\",\"password\":\"correct-horse\"}",
            "{\"username\":\"alice\"}",
            "{\"username\":\"alice\",\"password\":\"  \"}"
    })
    void loginRejectsMissingOrBlankFieldsWithBadRequest(String json) throws Exception {
        login(json).andExpect(status().isBadRequest());
    }

    @Test
    void logoutReturnsNoContentWithoutToken() throws Exception {
        mockMvc.perform(post("/api/postgres/auth/logout")).andExpect(status().isNoContent());
    }

    @Test
    void logoutReturnsNoContentWithExpiredToken() throws Exception {
        Instant now = Instant.now();
        JwtClaimsSet claims = JwtClaimsSet.builder().subject("alice")
                .issuedAt(now.minus(Duration.ofHours(3))).expiresAt(now.minus(Duration.ofHours(2))).build();
        String expired = jwtEncoder.encode(JwtEncoderParameters.from(
                JwsHeader.with(MacAlgorithm.HS256).build(), claims)).getTokenValue();

        mockMvc.perform(post("/api/postgres/auth/logout").header("Authorization", "Bearer " + expired))
                .andExpect(status().isNoContent());
    }

    private void saveUser(String username, String password) {
        User user = new User();
        user.setUsername(username);
        user.setPasswordHash(passwordEncoder.encode(password));
        userRepository.save(user);
    }

    private static String registerJson(String username, String password) {
        return "{\"username\":\"" + username + "\",\"password\":\"" + password + "\"}";
    }

    private ResultActions login(String json) throws Exception {
        return mockMvc.perform(post("/api/postgres/auth/login")
                .contentType(APPLICATION_JSON)
                .content(json));
    }

    private ResultActions register(String json) throws Exception {
        return mockMvc.perform(post("/api/postgres/auth/register")
                .contentType(APPLICATION_JSON)
                .content(json));
    }
}
