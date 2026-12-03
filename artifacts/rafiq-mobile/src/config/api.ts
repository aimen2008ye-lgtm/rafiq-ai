export const API_BASE_URL = 'https://rafiq-ai-production-cf2b255f.up.railway.app';

export async function apiFetch<T>(path: string, init?: RequestInit): Promise<T> {
  const url = path.startsWith('http') ? path : `${API_BASE_URL}${path}`;
  const response = await fetch(url, {
    ...init,
    headers: {
      'Content-Type': 'application/json',
      ...(init?.headers ?? {}),
    },
  });

  if (!response.ok) {
    const errorText = await response.text().catch(() => '');
    throw new Error(errorText || `فشل الاتصال بالخادم (${response.status})`);
  }

  return (await response.json()) as T;
}
