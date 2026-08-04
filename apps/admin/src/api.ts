const apiBaseUrl = import.meta.env.VITE_API_BASE_URL ?? 'http://localhost:8080';

export const authTokenKey = 'fungi_admin_token';

export class ApiError extends Error {
  constructor(message: string, public readonly status: number, public readonly requestId: string) {
    super(requestId ? `${message}（请求 ID：${requestId}）` : message);
    this.name = 'ApiError';
  }
}

function createRequestId() {
  return globalThis.crypto?.randomUUID?.() ?? `web-${Date.now().toString(36)}-${Math.random().toString(36).slice(2)}`;
}

export async function request<T>(path: string, options?: RequestInit): Promise<T> {
  const isFormData = options?.body instanceof FormData;
  const token = window.localStorage.getItem(authTokenKey);
  const requestId = new Headers(options?.headers).get('X-Request-ID') ?? createRequestId();
  let response: Response;
  try {
    response = await fetch(`${apiBaseUrl}${path}`, {
      ...options,
      headers: { ...(!isFormData ? { 'Content-Type': 'application/json' } : {}), ...(token ? { Authorization: `Bearer ${token}` } : {}), 'X-Request-ID': requestId, ...options?.headers },
    });
  } catch (cause) {
    throw new ApiError(cause instanceof Error ? cause.message : '网络请求失败', 0, requestId);
  }
  if (!response.ok) {
    if (response.status === 401 && path !== '/api/auth/login') {
      window.localStorage.removeItem(authTokenKey);
      window.dispatchEvent(new Event('auth-expired'));
    }
    const message = await response.json().catch(() => undefined);
    throw new ApiError(message?.message ?? `请求失败：${response.status}`, response.status, response.headers.get('X-Request-ID') ?? requestId);
  }
  if (response.status === 204) return undefined as T;
  return response.json() as Promise<T>;
}

export async function download(path: string, filename: string): Promise<void> {
  const token = window.localStorage.getItem(authTokenKey);
  const requestId = createRequestId();
  let response: Response;
  try {
    response = await fetch(`${apiBaseUrl}${path}`, { headers: { ...(token ? { Authorization: `Bearer ${token}` } : {}), 'X-Request-ID': requestId } });
  } catch (cause) {
    throw new ApiError(cause instanceof Error ? cause.message : '网络请求失败', 0, requestId);
  }
  if (!response.ok) {
    if (response.status === 401) {
      window.localStorage.removeItem(authTokenKey);
      window.dispatchEvent(new Event('auth-expired'));
    }
    const message = await response.json().catch(() => undefined);
    throw new ApiError(message?.message ?? `下载失败：${response.status}`, response.status, response.headers.get('X-Request-ID') ?? requestId);
  }
  const url = URL.createObjectURL(await response.blob());
  const anchor = document.createElement('a');
  anchor.href = url;
  anchor.download = filename;
  anchor.click();
  URL.revokeObjectURL(url);
}
