package com.example.demo.controller;

import com.example.demo.entity.User;
import com.example.demo.repository.UserRepository;
import com.jayway.jsonpath.JsonPath;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.ValueSource;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.boot.webmvc.test.autoconfigure.AutoConfigureMockMvc;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.security.oauth2.jwt.JwtDecoder;
import org.springframework.test.web.servlet.MockMvc;
import org.springframework.test.web.servlet.ResultActions;

import static org.assertj.core.api.Assertions.assertThat;
import static org.springframework.http.MediaType.APPLICATION_JSON;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

@SpringBootTest
@AutoConfigureMockMvc
class AuthControllerTest {

    @Autowired
    private MockMvc mockMvc;

    @Autowired
    private UserRepository userRepository;

    @Autowired
    private PasswordEncoder passwordEncoder;

    @Autowired
    private JwtDecoder jwtDecoder;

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

    private ResultActions register(String json) throws Exception {
        return mockMvc.perform(post("/api/auth/register")
                .contentType(APPLICATION_JSON)
                .content(json));
    }
}
