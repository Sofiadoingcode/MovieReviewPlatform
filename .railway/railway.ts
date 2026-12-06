import { defineRailway, github, postgres, preserve, project, service } from "railway/iac";

export default defineRailway(() => {
  const db = postgres("Postgres");

  const app = service("app", {
    source: github("Sofiadoingcode/MovieReviewPlatform", { branch: "main" }),
    healthcheck: "/actuator/health",
    env: {
      SPRING_PROFILES_ACTIVE: "cloud",
      OPENCODE_BASE_URL: "https://opencode.ai/zen/go/v1",
      OPENCODE_MODEL: "deepseek-v4.1-flash",
      CLOUD_POSTGRES_URL: "jdbc:postgresql://${{Postgres.PGHOST}}:${{Postgres.PGPORT}}/${{Postgres.PGDATABASE}}?currentSchema=moviereview",
      CLOUD_POSTGRES_USER: "moviereview_app",
      CLOUD_POSTGRES_PASSWORD: preserve(),
      CLOUD_MONGO_URI: preserve(),
      CLOUD_NEO4J_URI: preserve(),
      CLOUD_NEO4J_USER: preserve(),
      CLOUD_NEO4J_PASSWORD: preserve(),
      JWT_SECRET: preserve(),
      OPENCODE_API_KEY: preserve(),
      OMDB_API_KEY: preserve(),
    },
  });

  const cron = service("cron", {
    env: {
      CRON_DB_PASSWORD: preserve(),
    },
  });

  return project("MovieReviewPlatform", {
    resources: [db, app, cron],
  });
});
