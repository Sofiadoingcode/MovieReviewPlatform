package com.example.moviereviewplatform.entity;

import org.junit.jupiter.api.Test;

import static org.assertj.core.api.Assertions.assertThat;

class RoleTest {

    @Test
    void fromStoredDefaultsNullAndBlankToUser() {
        assertThat(Role.fromStored(null)).isEqualTo(Role.USER);
        assertThat(Role.fromStored("")).isEqualTo(Role.USER);
    }

    @Test
    void fromStoredParsesAdmin() {
        assertThat(Role.fromStored("ADMIN")).isEqualTo(Role.ADMIN);
    }
}
