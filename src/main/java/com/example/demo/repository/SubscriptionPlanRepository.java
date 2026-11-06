package com.example.demo.repository;

import com.example.demo.dto.SubscriptionPlanDto;
import com.example.demo.entity.SubscriptionPlan;
import com.example.demo.dto.SubscriptionPlanDTO;

import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import jakarta.persistence.TypedQuery;

import org.springframework.stereotype.Repository;
import org.springframework.transaction.annotation.Transactional;

import java.util.ArrayList;
import java.util.List;

@Repository
public class SubscriptionPlanRepository {

    @PersistenceContext
    private EntityManager em;

    @Transactional(readOnly = true)
    public ArrayList<SubscriptionPlanDto> getAllSubscriptionPlans() {

        TypedQuery<SubscriptionPlan> query = em.createQuery(
                "SELECT s FROM SubscriptionPlan s",
                SubscriptionPlan.class
        );

        List<SubscriptionPlan> plans = query.getResultList();

        ArrayList<SubscriptionPlanDto> planDtos = new ArrayList<>();

        for (SubscriptionPlan plan : plans) {
            planDtos.add(new SubscriptionPlanDto(plan));
        }

        return planDtos;
    }
}
