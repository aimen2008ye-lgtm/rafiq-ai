import AsyncStorage from '@react-native-async-storage/async-storage';

const PREFIX = 'rafiq_mobile_v1:';

export async function getCachedJson<T>(key: string): Promise<T | null> {
  try {
    const raw = await AsyncStorage.getItem(`${PREFIX}${key}`);
    if (!raw) return null;
    return JSON.parse(raw) as T;
  } catch {
    return null;
  }
}

export async function setCachedJson<T>(key: string, value: T): Promise<void> {
  try {
    await AsyncStorage.setItem(`${PREFIX}${key}`, JSON.stringify(value));
  } catch {
    // ignore storage quota errors
  }
}

export async function getCompletedLessonIds(): Promise<number[]> {
  const list = await getCachedJson<number[]>('completed_lessons');
  return Array.isArray(list) ? list : [];
}

export async function markLessonCompletedLocally(lessonId: number): Promise<number[]> {
  const current = await getCompletedLessonIds();
  if (current.includes(lessonId)) return current;
  const updated = [...current, lessonId];
  await setCachedJson('completed_lessons', updated);
  return updated;
}
