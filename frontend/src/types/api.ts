export interface ApiErrorPayload {
  detail: string | unknown[];
  error_type?: string;
}

export interface HealthResponse {
  status: string;
  database: string;
}
