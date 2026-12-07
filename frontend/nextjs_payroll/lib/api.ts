export type ApiEnvelope<T> = {
  success: boolean;
  message?: string;
  data: T;
};

export class ApiError extends Error {
  status: number;
  errors?: Record<string, string[]>;

  constructor(message: string, status: number, errors?: Record<string, string[]>) {
    super(message);
    this.status = status;
    this.errors = errors;
  }
}

export async function api<T>(path: string, options: RequestInit = {}): Promise<T> {
  const hasBody = options.body !== undefined && options.body !== null;
  const isFormData = hasBody && options.body instanceof FormData;
  const headers = new Headers(options.headers);

  headers.set("Accept", "application/json");
  if (hasBody && !isFormData) {
    headers.set("Content-Type", "application/json");
  }

  const response = await fetch(`/api/backend${path.startsWith("/") ? path : `/${path}`}`, {
    ...options,
    headers,
    credentials: "include",
    cache: "no-store",
  });

  if (response.status === 401 && typeof window !== "undefined" && !window.location.pathname.startsWith("/login")) {
    window.location.href = "/login";
    throw new ApiError("Your session has expired.", 401);
  }

  const contentType = response.headers.get("content-type") ?? "";
  if (!contentType.includes("application/json")) {
    if (!response.ok) {
      throw new ApiError("The server returned an unexpected response.", response.status);
    }
    return response as unknown as T;
  }

  const body = await response.json().catch(() => ({}));

  if (!response.ok) {
    throw new ApiError(body?.message ?? "The request could not be completed.", response.status, body?.errors);
  }

  // Laravel resource collections nest pagination under `meta`; flatten it so
  // enterprise grids can read page/last_page/total consistently.
  if (body && typeof body === "object" && body.meta && typeof body.meta === "object" && body.meta.current_page) {
    Object.assign(body, body.meta);
  }

  return body as T;
}

export type PageResult<T> = { data: T[]; page: number; lastPage: number; total: number };

export async function apiPage<T>(path: string, options: RequestInit = {}): Promise<PageResult<T>> {
  const envelope = await api<Record<string, unknown>>(path, options);
  const payload = (envelope.data ?? envelope) as Record<string, unknown> | T[];
  const data: T[] = Array.isArray(payload) ? payload : ((payload.data as T[]) ?? []);
  const meta = (Array.isArray(payload) ? (envelope.meta as Record<string, unknown>) : payload) ?? {};

  return {
    data,
    page: Number(meta.current_page ?? 1),
    lastPage: Number(meta.last_page ?? 1),
    total: Number(meta.total ?? data.length),
  };
}

export async function apiData<T>(path: string, options: RequestInit = {}): Promise<T> {
  const envelope = await api<ApiEnvelope<T>>(path, options);
  return envelope.data;
}

export function queryString(params: Record<string, unknown>): string {
  const search = new URLSearchParams();
  Object.entries(params).forEach(([key, value]) => {
    if (value !== undefined && value !== null && value !== "") {
      search.set(key, String(value));
    }
  });
  const query = search.toString();
  return query ? `?${query}` : "";
}

export function downloadUrl(path: string): string {
  return `/api/backend${path.startsWith("/") ? path : `/${path}`}`;
}
