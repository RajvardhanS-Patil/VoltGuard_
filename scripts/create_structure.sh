#!/usr/bin/env bash
# VoltGuard — folder structure scaffold
# Run this from inside the project root (after `flutter create`), so it
# operates on ./lib. Safe to re-run (mkdir -p is idempotent).

set -euo pipefail

cd "$(dirname "$0")/.."

dirs=(
  "lib/core/config"
  "lib/core/theme"
  "lib/core/routing"
  "lib/core/di"
  "lib/core/network"
  "lib/core/error"
  "lib/core/constants"
  "lib/core/utils"

  "lib/services"

  "lib/models/auth"
  "lib/models/topology"
  "lib/models/telemetry"
  "lib/models/engines"
  "lib/models/incidents"
  "lib/models/investigations"
  "lib/models/revenue"
  "lib/models/advisor"
  "lib/models/notifications"

  "lib/repositories"

  "lib/features/splash/presentation"
  "lib/features/auth/domain"
  "lib/features/auth/data"
  "lib/features/auth/presentation"
  "lib/features/shell/presentation"
  "lib/features/dashboard/application"
  "lib/features/dashboard/presentation"
  "lib/features/digital_twin/application"
  "lib/features/digital_twin/rendering"
  "lib/features/digital_twin/presentation"
  "lib/features/incident_replay/application"
  "lib/features/incident_replay/rendering"
  "lib/features/incident_replay/presentation"
  "lib/features/house_detail/application"
  "lib/features/house_detail/presentation"
  "lib/features/incident_center/application"
  "lib/features/incident_center/presentation"
  "lib/features/investigation_center/application"
  "lib/features/investigation_center/presentation"
  "lib/features/revenue_analytics/application"
  "lib/features/revenue_analytics/presentation"
  "lib/features/advisor/application"
  "lib/features/advisor/presentation"
  "lib/features/notifications_center/application"
  "lib/features/notifications_center/presentation"
  "lib/features/settings/application"
  "lib/features/settings/presentation"

  "lib/shared/widgets/charts"
  "lib/shared/widgets/badges"
  "lib/shared/widgets/empty_states"
  "lib/shared/widgets/loaders"
  "lib/shared/extensions"
)

for d in "${dirs[@]}"; do
  mkdir -p "$d"
  # .gitkeep so git tracks empty feature folders until real files land in them
  touch "$d/.gitkeep"
done

echo "VoltGuard folder structure created."
