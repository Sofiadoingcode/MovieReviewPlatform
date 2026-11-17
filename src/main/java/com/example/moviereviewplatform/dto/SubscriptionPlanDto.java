package com.example.moviereviewplatform.dto;

import com.example.moviereviewplatform.entity.SubscriptionPlan;
import lombok.Getter;
import lombok.Setter;
import lombok.NoArgsConstructor;
import lombok.AllArgsConstructor;

import java.math.BigDecimal;
import java.time.LocalDateTime;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
public class SubscriptionPlanDto {

    private Integer id;
    private String name;
    private BigDecimal price;
    private Integer durationDays;
    private LocalDateTime createdAt;
    private LocalDateTime updatedAt;

    public SubscriptionPlanDto(SubscriptionPlan plan) {

        this.id = plan.getId();
        this.name = plan.getName();
        this.price = plan.getPrice();
        this.durationDays = plan.getDurationDays();
        this.createdAt = plan.getCreatedAt();
        this.updatedAt = plan.getUpdatedAt();
    }

}
