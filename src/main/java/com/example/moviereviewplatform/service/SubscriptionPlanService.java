package com.example.moviereviewplatform.service;

import com.example.moviereviewplatform.database.DataAccess;
import com.example.moviereviewplatform.database.DatabaseType;
import com.example.moviereviewplatform.dto.SubscriptionPlanDto;
import java.util.List;
import java.util.Map;
import org.springframework.stereotype.Service;

@Service
public class SubscriptionPlanService {

    private final Map<DatabaseType, DataAccess> databases;

    public SubscriptionPlanService(List<DataAccess> databases) {
        this.databases = DataAccess.byType(databases);
    }

    public List<SubscriptionPlanDto> getAllSubscriptionPlans(DatabaseType db) {
        return databases.get(db).findPlans();
    }
}
