import React, { useEffect, useState } from 'react';
import {
  ActivityIndicator,
  ScrollView,
  StyleSheet,
  Text,
  TouchableOpacity,
  View,
} from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { LinearGradient } from 'expo-linear-gradient';
import { Ionicons } from '@expo/vector-icons';
import {
  setAudioModeAsync,
  useAudioPlayer,
  useAudioPlayerStatus,
} from 'expo-audio';
import * as Speech from 'expo-speech';
import { RAFIQ_COLORS, RAFIQ_GRADIENT } from '../theme/colors';
import { apiFetch } from '../config/api';

interface Reciter {
  id: string;
  name: string;
  subname: string;
}

interface SurahMeta {
  surahNumber: number;
  name: string;
  grade: number;
  semester: 1 | 2;
  category: string;
  ayatCount: number;
  revelationType: string;
  lessonRange: string;
}

interface AyahItem {
  ayah: number;
  text: string;
  lessonTitle: string;
  audioUrl: string;
}

interface EnglishDialogue {
  id: string;
  title: string;
  grade: number;
  semester: 1 | 2;
  unit?: string;
  turns: Array<{ speaker: string; text: string; arabic?: string }>;
}

export function AudioScreen() {
  const [section, setSection] = useState<'quran' | 'english'>('quran');
  const [gradeFilter, setGradeFilter] = useState<'all' | 9 | 12>('all');
  const [surahs, setSurahs] = useState<SurahMeta[]>([]);
  const [reciters, setReciters] = useState<Reciter[]>([]);
  const [selectedReciter, setSelectedReciter] = useState('alafasy');
  const [dialogues, setDialogues] = useState<EnglishDialogue[]>([]);
  const [loading, setLoading] = useState(true);
  const [errorMsg, setErrorMsg] = useState<string | null>(null);

  // Active Quran player state
  const [activeSurah, setActiveSurah] = useState<SurahMeta | null>(null);
  const [ayat, setAyat] = useState<AyahItem[]>([]);
  const [loadingAyat, setLoadingAyat] = useState(false);
  const [currentAyahIdx, setCurrentAyahIdx] = useState<number>(0);
  const [autoAdvance, setAutoAdvance] = useState(true);

  // Active English dialogue state
  const [activeDialogue, setActiveDialogue] = useState<EnglishDialogue | null>(null);
  const [speakingTurnIdx, setSpeakingTurnIdx] = useState<number | null>(null);

  const player = useAudioPlayer(null);
  const playerStatus = useAudioPlayerStatus(player);

  useEffect(() => {
    setAudioModeAsync({
      playsInSilentMode: true,
      shouldPlayInBackground: true,
    }).catch(() => {});

    return () => {
      Speech.stop();
    };
  }, []);

  // Load library lists when gradeFilter changes
  useEffect(() => {
    let mounted = true;
    async function loadLists() {
      setLoading(true);
      setErrorMsg(null);
      try {
        const gParam = gradeFilter === 'all' ? '' : `?grade=${gradeFilter}`;
        const [qRes, eRes] = await Promise.all([
          apiFetch<{ surahs: SurahMeta[]; reciters: Reciter[] }>(
            `/api/audio/quran/surahs${gParam}`
          ),
          apiFetch<{ dialogues: EnglishDialogue[] }>(
            `/api/audio/english/dialogues${gParam}`
          ),
        ]);
        if (!mounted) return;
        setSurahs(qRes.surahs ?? []);
        if (qRes.reciters?.length) setReciters(qRes.reciters);
        setDialogues(eRes.dialogues ?? []);
      } catch {
        if (mounted) setErrorMsg('تعذر تحميل مكتبة الصوتيات. تحقق من الاتصال.');
      } finally {
        if (mounted) setLoading(false);
      }
    }
    loadLists();
    return () => {
      mounted = false;
    };
  }, [gradeFilter]);

  const loadSurahAyat = async (surah: SurahMeta, reciterId = selectedReciter) => {
    setActiveSurah(surah);
    setLoadingAyat(true);
    try {
      const res = await apiFetch<{ ayat: AyahItem[] }>(
        `/api/audio/quran/surah/${surah.surahNumber}?reciter=${reciterId}`
      );
      const list = res.ayat ?? [];
      setAyat(list);
      setCurrentAyahIdx(0);
      if (list[0]?.audioUrl) {
        player.replace({ uri: list[0].audioUrl });
        player.play();
      }
    } catch {
      setAyat([]);
    } finally {
      setLoadingAyat(false);
    }
  };

  const playAyahAtIndex = (index: number) => {
    if (index < 0 || index >= ayat.length) return;
    setCurrentAyahIdx(index);
    const target = ayat[index];
    if (target?.audioUrl) {
      player.replace({ uri: target.audioUrl });
      player.play();
    }
  };

  // Auto-advance to next Ayah when finished
  useEffect(() => {
    if (
      autoAdvance &&
      playerStatus.didJustFinish &&
      ayat.length > 0 &&
      currentAyahIdx + 1 < ayat.length
    ) {
      playAyahAtIndex(currentAyahIdx + 1);
    }
  }, [playerStatus.didJustFinish]);

  const togglePlayPause = () => {
    if (!ayat[currentAyahIdx]) return;
    if (playerStatus.playing) {
      player.pause();
    } else {
      player.play();
    }
  };

  const speakTurn = (idx: number, text: string) => {
    if (speakingTurnIdx === idx) {
      Speech.stop();
      setSpeakingTurnIdx(null);
      return;
    }
    Speech.stop();
    setSpeakingTurnIdx(idx);
    Speech.speak(text, {
      language: 'en-GB',
      rate: 0.9,
      onDone: () => setSpeakingTurnIdx(null),
      onStopped: () => setSpeakingTurnIdx(null),
      onError: () => setSpeakingTurnIdx(null),
    });
  };

  return (
    <SafeAreaView style={styles.safeArea} edges={['top']}>
      <LinearGradient
        colors={[...RAFIQ_GRADIENT]}
        start={{ x: 0, y: 0 }}
        end={{ x: 1, y: 1 }}
        style={styles.header}
      >
        <Text style={styles.headerTitle}>مكتبة الصوتيات التعليمية</Text>
        <Text style={styles.headerSubtitle}>
          جميع السور المقررة (١٢ سورة) ومحادثات الإنجليزي للفصلين
        </Text>

        {/* Quran vs English Toggle */}
        <View style={styles.tabRow}>
          <TouchableOpacity
            onPress={() => {
              Speech.stop();
              setActiveDialogue(null);
              setSection('quran');
            }}
            style={[styles.tabBtn, section === 'quran' && styles.tabBtnActive]}
          >
            <Text
              style={[
                styles.tabBtnText,
                section === 'quran' && styles.tabBtnTextActive,
              ]}
            >
              القرآن الكريم
            </Text>
          </TouchableOpacity>
          <TouchableOpacity
            onPress={() => {
              player.pause();
              setActiveSurah(null);
              setSection('english');
            }}
            style={[styles.tabBtn, section === 'english' && styles.tabBtnActive]}
          >
            <Text
              style={[
                styles.tabBtnText,
                section === 'english' && styles.tabBtnTextActive,
              ]}
            >
              محادثات English
            </Text>
          </TouchableOpacity>
        </View>
      </LinearGradient>

      {/* Grade Filter Bar */}
      <View style={styles.filterRow}>
        {[
          { id: 'all' as const, label: 'الكل' },
          { id: 9 as const, label: 'الصف التاسع' },
          { id: 12 as const, label: 'الثالث الثانوي' },
        ].map((g) => (
          <TouchableOpacity
            key={String(g.id)}
            onPress={() => setGradeFilter(g.id)}
            style={[
              styles.filterPill,
              gradeFilter === g.id && styles.filterPillActive,
            ]}
          >
            <Text
              style={[
                styles.filterText,
                gradeFilter === g.id && styles.filterTextActive,
              ]}
            >
              {g.label}
            </Text>
          </TouchableOpacity>
        ))}
      </View>

      {/* Active Surah Player View */}
      {section === 'quran' && activeSurah ? (
        <View style={styles.flexOne}>
          <View style={styles.playerHeader}>
            <TouchableOpacity
              onPress={() => {
                player.pause();
                setActiveSurah(null);
              }}
              style={styles.backChip}
            >
              <Ionicons name="arrow-forward" size={16} color={RAFIQ_COLORS.primary} />
              <Text style={styles.backChipText}>السور</Text>
            </TouchableOpacity>
            <Text style={styles.playerTitle} numberOfLines={1}>
              {activeSurah.name}
            </Text>
            <TouchableOpacity
              onPress={() => setAutoAdvance((v) => !v)}
              style={[styles.autoPill, autoAdvance && styles.autoPillActive]}
            >
              <Text
                style={[
                  styles.autoPillText,
                  autoAdvance && styles.autoPillTextActive,
                ]}
              >
                تلقائي
              </Text>
            </TouchableOpacity>
          </View>

          {/* Reciter Selector */}
          <ScrollView
            horizontal
            showsHorizontalScrollIndicator={false}
            style={styles.reciterBar}
            contentContainerStyle={{ gap: 8, paddingHorizontal: 14 }}
          >
            {reciters.map((r) => {
              const active = r.id === selectedReciter;
              return (
                <TouchableOpacity
                  key={r.id}
                  onPress={() => {
                    setSelectedReciter(r.id);
                    loadSurahAyat(activeSurah, r.id);
                  }}
                  style={[styles.reciterPill, active && styles.reciterPillActive]}
                >
                  <Text
                    style={[
                      styles.reciterText,
                      active && styles.reciterTextActive,
                    ]}
                  >
                    {r.name}
                  </Text>
                </TouchableOpacity>
              );
            })}
          </ScrollView>

          {loadingAyat ? (
            <ActivityIndicator
              size="large"
              color={RAFIQ_COLORS.primary}
              style={{ marginTop: 40 }}
            />
          ) : (
            <ScrollView
              style={styles.flexOne}
              contentContainerStyle={{ padding: 14, gap: 10, paddingBottom: 90 }}
            >
              {ayat.map((item, idx) => {
                const isCurrent = idx === currentAyahIdx;
                return (
                  <TouchableOpacity
                    key={item.ayah}
                    activeOpacity={0.85}
                    onPress={() => playAyahAtIndex(idx)}
                    style={[
                      styles.ayahCard,
                      isCurrent && styles.ayahCardActive,
                    ]}
                  >
                    <View style={styles.ayahTop}>
                      <View style={styles.ayahNumBadge}>
                        <Text style={styles.ayahNumText}>{item.ayah}</Text>
                      </View>
                      <Text style={styles.ayahLessonText} numberOfLines={1}>
                        {item.lessonTitle}
                      </Text>
                      <Ionicons
                        name={
                          isCurrent && playerStatus.playing
                            ? 'pause-circle'
                            : 'play-circle'
                        }
                        size={24}
                        color={RAFIQ_COLORS.primary}
                      />
                    </View>
                    <Text style={styles.ayahText}>{item.text}</Text>
                  </TouchableOpacity>
                );
              })}
            </ScrollView>
          )}

          {/* Persistent Mini Audio Bar */}
          {ayat.length > 0 && (
            <View style={styles.miniBar}>
              <TouchableOpacity
                onPress={() => playAyahAtIndex(currentAyahIdx - 1)}
                disabled={currentAyahIdx === 0}
                style={styles.miniBtn}
              >
                <Ionicons name="play-skip-forward" size={20} color="#ffffff" />
              </TouchableOpacity>
              <TouchableOpacity onPress={togglePlayPause} style={styles.miniPlayBtn}>
                <Ionicons
                  name={playerStatus.playing ? 'pause' : 'play'}
                  size={22}
                  color={RAFIQ_COLORS.primary}
                />
              </TouchableOpacity>
              <TouchableOpacity
                onPress={() => playAyahAtIndex(currentAyahIdx + 1)}
                disabled={currentAyahIdx + 1 >= ayat.length}
                style={styles.miniBtn}
              >
                <Ionicons name="play-skip-back" size={20} color="#ffffff" />
              </TouchableOpacity>
              <View style={styles.miniInfo}>
                <Text style={styles.miniTitle} numberOfLines={1}>
                  {activeSurah.name} • آية {ayat[currentAyahIdx]?.ayah}
                </Text>
                <Text style={styles.miniSub} numberOfLines={1}>
                  {reciters.find((r) => r.id === selectedReciter)?.name}
                </Text>
              </View>
            </View>
          )}
        </View>
      ) : section === 'english' && activeDialogue ? (
        <View style={styles.flexOne}>
          <View style={styles.playerHeader}>
            <TouchableOpacity
              onPress={() => {
                Speech.stop();
                setSpeakingTurnIdx(null);
                setActiveDialogue(null);
              }}
              style={styles.backChip}
            >
              <Ionicons name="arrow-forward" size={16} color={RAFIQ_COLORS.primary} />
              <Text style={styles.backChipText}>المحادثات</Text>
            </TouchableOpacity>
            <Text style={styles.playerTitle} numberOfLines={1}>
              {activeDialogue.title}
            </Text>
          </View>

          <ScrollView
            style={styles.flexOne}
            contentContainerStyle={{ padding: 14, gap: 10, paddingBottom: 28 }}
          >
            {activeDialogue.turns.map((turn, idx) => {
              const speaking = speakingTurnIdx === idx;
              return (
                <View key={idx} style={styles.turnCard}>
                  <View style={styles.turnHeader}>
                    <Text style={styles.speakerBadge}>{turn.speaker}</Text>
                    <TouchableOpacity
                      onPress={() => speakTurn(idx, turn.text)}
                      style={styles.turnSpeakBtn}
                    >
                      <Ionicons
                        name={speaking ? 'stop-circle' : 'volume-high'}
                        size={18}
                        color={RAFIQ_COLORS.primary}
                      />
                      <Text style={styles.turnSpeakText}>
                        {speaking ? 'إيقاف' : 'استماع'}
                      </Text>
                    </TouchableOpacity>
                  </View>
                  <Text style={styles.turnEn}>{turn.text}</Text>
                  {turn.arabic && <Text style={styles.turnAr}>{turn.arabic}</Text>}
                </View>
              );
            })}
          </ScrollView>
        </View>
      ) : (
        <ScrollView
          style={styles.flexOne}
          contentContainerStyle={{ padding: 14, gap: 10, paddingBottom: 28 }}
        >
          {loading ? (
            <ActivityIndicator
              size="large"
              color={RAFIQ_COLORS.primary}
              style={{ marginTop: 40 }}
            />
          ) : errorMsg ? (
            <Text style={styles.errorText}>{errorMsg}</Text>
          ) : section === 'quran' ? (
            surahs.map((s) => (
              <TouchableOpacity
                key={s.surahNumber}
                activeOpacity={0.85}
                onPress={() => loadSurahAyat(s)}
                style={styles.listCard}
              >
                <View style={styles.surahIcon}>
                  <Ionicons name="book" size={22} color={RAFIQ_COLORS.primary} />
                </View>
                <View style={styles.listBody}>
                  <Text style={styles.listTitle}>{s.name}</Text>
                  <Text style={styles.listSub}>
                    الصف {s.grade === 9 ? 'التاسع' : 'الثالث الثانوي'} • الفصل {s.semester} • {s.ayatCount} آية
                  </Text>
                </View>
                <Ionicons name="play-circle" size={28} color={RAFIQ_COLORS.primary} />
              </TouchableOpacity>
            ))
          ) : (
            dialogues.map((d) => (
              <TouchableOpacity
                key={d.id}
                activeOpacity={0.85}
                onPress={() => setActiveDialogue(d)}
                style={styles.listCard}
              >
                <View style={[styles.surahIcon, { backgroundColor: RAFIQ_COLORS.violetLight }]}>
                  <Ionicons name="mic" size={22} color={RAFIQ_COLORS.violet} />
                </View>
                <View style={styles.listBody}>
                  <Text style={styles.listTitle}>{d.title}</Text>
                  <Text style={styles.listSub}>
                    الصف {d.grade === 9 ? 'التاسع' : 'الثالث الثانوي'} • الفصل {d.semester} • {d.turns.length} جمل
                  </Text>
                </View>
                <Ionicons name="chevron-back" size={20} color={RAFIQ_COLORS.textMuted} />
              </TouchableOpacity>
            ))
          )}
        </ScrollView>
      )}
    </SafeAreaView>
  );
}

const styles = StyleSheet.create({
  safeArea: { flex: 1, backgroundColor: RAFIQ_COLORS.background },
  flexOne: { flex: 1 },
  header: { paddingHorizontal: 16, paddingTop: 12, paddingBottom: 14 },
  headerTitle: { fontSize: 19, fontWeight: '800', color: '#ffffff' },
  headerSubtitle: { fontSize: 12, color: '#e0f2fe', marginTop: 2, marginBottom: 10 },
  tabRow: { flexDirection: 'row', gap: 8 },
  tabBtn: {
    flex: 1,
    paddingVertical: 8,
    borderRadius: 12,
    backgroundColor: 'rgba(255,255,255,0.16)',
    alignItems: 'center',
  },
  tabBtnActive: { backgroundColor: '#ffffff' },
  tabBtnText: { fontSize: 13, fontWeight: '700', color: '#e0f2fe' },
  tabBtnTextActive: { color: RAFIQ_COLORS.primary },
  filterRow: {
    flexDirection: 'row',
    gap: 8,
    paddingHorizontal: 14,
    paddingVertical: 10,
    backgroundColor: '#ffffff',
    borderBottomWidth: 1,
    borderBottomColor: RAFIQ_COLORS.border,
  },
  filterPill: {
    flex: 1,
    paddingVertical: 6,
    borderRadius: 999,
    backgroundColor: '#f1f5f9',
    alignItems: 'center',
  },
  filterPillActive: { backgroundColor: RAFIQ_COLORS.primary },
  filterText: { fontSize: 12, fontWeight: '700', color: RAFIQ_COLORS.textSecondary },
  filterTextActive: { color: '#ffffff' },
  listCard: {
    flexDirection: 'row',
    alignItems: 'center',
    backgroundColor: '#ffffff',
    borderRadius: 16,
    padding: 13,
    borderWidth: 1,
    borderColor: RAFIQ_COLORS.border,
    gap: 12,
  },
  surahIcon: {
    width: 44,
    height: 44,
    borderRadius: 12,
    backgroundColor: RAFIQ_COLORS.primarySoft,
    alignItems: 'center',
    justifyContent: 'center',
  },
  listBody: { flex: 1 },
  listTitle: { fontSize: 14.5, fontWeight: '800', color: RAFIQ_COLORS.textPrimary },
  listSub: { fontSize: 12, color: RAFIQ_COLORS.textSecondary, marginTop: 2 },
  playerHeader: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: 10,
    paddingHorizontal: 14,
    paddingVertical: 10,
    backgroundColor: '#ffffff',
    borderBottomWidth: 1,
    borderBottomColor: RAFIQ_COLORS.border,
  },
  backChip: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: 4,
    backgroundColor: RAFIQ_COLORS.primarySoft,
    paddingHorizontal: 10,
    paddingVertical: 6,
    borderRadius: 10,
  },
  backChipText: { fontSize: 12, fontWeight: '800', color: RAFIQ_COLORS.primary },
  playerTitle: { flex: 1, fontSize: 15, fontWeight: '800', color: RAFIQ_COLORS.textPrimary },
  autoPill: {
    paddingHorizontal: 10,
    paddingVertical: 5,
    borderRadius: 999,
    backgroundColor: '#f1f5f9',
  },
  autoPillActive: { backgroundColor: RAFIQ_COLORS.emeraldLight },
  autoPillText: { fontSize: 11.5, fontWeight: '700', color: RAFIQ_COLORS.textMuted },
  autoPillTextActive: { color: RAFIQ_COLORS.emerald },
  reciterBar: {
    maxHeight: 48,
    backgroundColor: '#f8fafc',
    borderBottomWidth: 1,
    borderBottomColor: RAFIQ_COLORS.border,
    paddingVertical: 8,
  },
  reciterPill: {
    paddingHorizontal: 12,
    paddingVertical: 5,
    borderRadius: 999,
    backgroundColor: '#ffffff',
    borderWidth: 1,
    borderColor: RAFIQ_COLORS.border,
  },
  reciterPillActive: {
    backgroundColor: RAFIQ_COLORS.primary,
    borderColor: RAFIQ_COLORS.primary,
  },
  reciterText: { fontSize: 11.5, fontWeight: '700', color: RAFIQ_COLORS.textSecondary },
  reciterTextActive: { color: '#ffffff' },
  ayahCard: {
    backgroundColor: '#ffffff',
    borderRadius: 14,
    padding: 14,
    borderWidth: 1,
    borderColor: RAFIQ_COLORS.border,
  },
  ayahCardActive: {
    borderColor: RAFIQ_COLORS.primary,
    backgroundColor: '#f0f9ff',
  },
  ayahTop: { flexDirection: 'row', alignItems: 'center', gap: 8, marginBottom: 8 },
  ayahNumBadge: {
    width: 26,
    height: 26,
    borderRadius: 8,
    backgroundColor: RAFIQ_COLORS.primarySoft,
    alignItems: 'center',
    justifyContent: 'center',
  },
  ayahNumText: { fontSize: 12, fontWeight: '800', color: RAFIQ_COLORS.primary },
  ayahLessonText: { flex: 1, fontSize: 11.5, color: RAFIQ_COLORS.textMuted },
  ayahText: {
    fontSize: 17,
    lineHeight: 30,
    color: RAFIQ_COLORS.textPrimary,
    fontWeight: '600',
    textAlign: 'right',
  },
  miniBar: {
    position: 'absolute',
    bottom: 10,
    left: 12,
    right: 12,
    backgroundColor: RAFIQ_COLORS.primary,
    borderRadius: 16,
    padding: 10,
    flexDirection: 'row',
    alignItems: 'center',
    gap: 10,
    elevation: 6,
  },
  miniBtn: { padding: 6 },
  miniPlayBtn: {
    width: 38,
    height: 38,
    borderRadius: 19,
    backgroundColor: '#ffffff',
    alignItems: 'center',
    justifyContent: 'center',
  },
  miniInfo: { flex: 1 },
  miniTitle: { color: '#ffffff', fontSize: 13, fontWeight: '800' },
  miniSub: { color: '#bae6fd', fontSize: 11 },
  turnCard: {
    backgroundColor: '#ffffff',
    borderRadius: 14,
    padding: 13,
    borderWidth: 1,
    borderColor: RAFIQ_COLORS.border,
  },
  turnHeader: {
    flexDirection: 'row',
    alignItems: 'center',
    justifyContent: 'space-between',
    marginBottom: 6,
  },
  speakerBadge: {
    fontSize: 12.5,
    fontWeight: '800',
    color: RAFIQ_COLORS.violet,
  },
  turnSpeakBtn: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: 4,
    backgroundColor: RAFIQ_COLORS.primarySoft,
    paddingHorizontal: 9,
    paddingVertical: 4,
    borderRadius: 999,
  },
  turnSpeakText: { fontSize: 11.5, fontWeight: '700', color: RAFIQ_COLORS.primary },
  turnEn: {
    fontSize: 14.5,
    fontWeight: '600',
    color: RAFIQ_COLORS.textPrimary,
    textAlign: 'left',
    lineHeight: 22,
  },
  turnAr: {
    fontSize: 12.5,
    color: RAFIQ_COLORS.textSecondary,
    marginTop: 5,
    textAlign: 'right',
  },
  errorText: {
    color: RAFIQ_COLORS.rose,
    textAlign: 'center',
    marginTop: 32,
    fontSize: 13.5,
  },
});
