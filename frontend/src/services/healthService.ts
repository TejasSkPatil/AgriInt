import { apiRequest } from "@/services/apiClient";
import type { HealthResponse } from "@/types/api";

export function fetchBackendHealth(): Promise<HealthResponse> {
  return apiRequest<HealthResponse>("/health", { cache: "no-store" });
}
