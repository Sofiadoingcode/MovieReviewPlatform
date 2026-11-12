package com.example.moviereviewplatform.repository;

import com.example.moviereviewplatform.dto.SubscriptionPlanDto;
import com.example.moviereviewplatform.entity.SubscriptionPlan;

import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import jakarta.persistence.TypedQuery;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import org.springframework.transaction.annotation.Transactional;

import java.util.ArrayList;
import java.util.List;

@Repository
public interface SubscriptionPlanRepository extends JpaRepository<SubscriptionPlan,Integer> {

}
