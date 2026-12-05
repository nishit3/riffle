-- Database roles per service, granted after the migrations. Users must match the service
-- accounts with database = true in infra/terraform/envs/platform/09-identity.tf.

GRANT riffle_app TO "riffle-prod-scorer@project-e216926c-fa97-4f27-87b.iam";
GRANT riffle_app TO "riffle-prod-app-github@project-e216926c-fa97-4f27-87b.iam";
GRANT riffle_app TO "riffle-prod-app-dashboard@project-e216926c-fa97-4f27-87b.iam";
GRANT riffle_app TO "riffle-prod-outcome-labeler@project-e216926c-fa97-4f27-87b.iam";
GRANT riffle_app TO "riffle-prod-tenant-workflow@project-e216926c-fa97-4f27-87b.iam";
GRANT riffle_app TO "riffle-prod-scorelog-writer@project-e216926c-fa97-4f27-87b.iam";
GRANT riffle_app TO "riffle-prod-retrain@project-e216926c-fa97-4f27-87b.iam";
GRANT riffle_app TO "riffle-prod-trainer@project-e216926c-fa97-4f27-87b.iam";
GRANT riffle_lifecycle TO "riffle-prod-retrain@project-e216926c-fa97-4f27-87b.iam";
GRANT riffle_lifecycle TO "riffle-prod-trainer@project-e216926c-fa97-4f27-87b.iam";
GRANT riffle_lifecycle TO "riffle-prod-tenant-workflow@project-e216926c-fa97-4f27-87b.iam";
GRANT riffle_retrain_worker TO "riffle-prod-trainer@project-e216926c-fa97-4f27-87b.iam";
-- The explainer's user may not exist yet.
DO $$
BEGIN
  IF EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'riffle-prod-explainer@project-e216926c-fa97-4f27-87b.iam') THEN
    GRANT riffle_app TO "riffle-prod-explainer@project-e216926c-fa97-4f27-87b.iam";
  END IF;
END
$$;

\connect mlflow
GRANT ALL ON DATABASE mlflow TO "riffle-prod-mlflow@project-e216926c-fa97-4f27-87b.iam";
GRANT ALL ON SCHEMA public TO "riffle-prod-mlflow@project-e216926c-fa97-4f27-87b.iam";
