import React, { useEffect, useRef, useState } from 'react';
import {
  ActivityIndicator,
  Alert,
  FlatList,
  Image,
  KeyboardAvoidingView,
  Platform,
  ScrollView,
  StyleSheet,
  Text,
  TextInput,
  TouchableOpacity,
  View,
} from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { LinearGradient } from 'expo-linear-gradient';
import { Ionicons } from '@expo/vector-icons';
import * as ImagePicker from 'expo-image-picker';
import * as Speech from 'expo-speech';
import * as Haptics from 'expo-haptics';
import { RAFIQ_COLORS, RAFIQ_GRADIENT } from '../theme/colors';
import { apiFetch } from '../config/api';
import { MarkdownText } from '../components/MarkdownText';

interface ChatMessage {
  id: string;
  role: 'user' | 'assistant';
  content: string;
  imageUri?: string;
  sources?: Array<{ title: string; section?: string }>;
  suggestedActions?: Array<{ label: string; prompt: string }>;
}

const GRADES = [
  { id: '9' as const, label: 'الصف التاسع الأساسي' },
  { id: '12' as const, label: 'الصف الثالث الثانوي' },
];

const GRADE_SUBJECTS: Record<'9' | '12', Array<{ id: string; label: string }>> = {
  '9': [
    { id: 'all', label: 'كل المواد' },
    { id: 'mathematics', label: 'الرياضيات' },
    { id: 'science', label: 'العلوم' },
    { id: 'arabic', label: 'اللغة العربية' },
    { id: 'english', label: 'English' },
    { id: 'quran', label: 'القرآن الكريم' },
    { id: 'islamic', label: 'التربية الإسلامية' },
    { id: 'history', label: 'التاريخ' },
    { id: 'geography', label: 'الجغرافيا' },
    { id: 'national_edu', label: 'التربية الوطنية' },
  ],
  '12': [
    { id: 'all', label: 'كل المواد' },
    { id: 'mathematics', label: 'الرياضيات' },
    { id: 'physics', label: 'الفيزياء' },
    { id: 'chemistry', label: 'الكيمياء' },
    { id: 'biology', label: 'الأحياء' },
    { id: 'english', label: 'English' },
    { id: 'nahw', label: 'النحو والصرف' },
    { id: 'nosos', label: 'النصوص والأدب' },
    { id: 'quran', label: 'القرآن الكريم' },
    { id: 'islamic', label: 'التربية الإسلامية' },
  ],
};

export function AskRafiqScreen() {
  const [selectedGrade, setSelectedGrade] = useState<'9' | '12'>('9');
  const [selectedSubject, setSelectedSubject] = useState<string>('all');
  const [conversationId, setConversationId] = useState<number | null>(null);
  const [inputText, setInputText] = useState('');
  const [isSending, setIsSending] = useState(false);
  const [speakingId, setSpeakingId] = useState<string | null>(null);
  const [pickedImage, setPickedImage] = useState<{
    uri: string;
    base64: string;
    mimeType: string;
  } | null>(null);

  const [messages, setMessages] = useState<ChatMessage[]>([
    {
      id: 'welcome',
      role: 'assistant',
      content:
        'أهلاً بك في **«اسأل رفيق»**!\n\n١. اختر **الصف الدراسي** من الأعلى.\n٢. اختر **المادة** المطلوبة.\n٣. اكتب سؤالك أو التقط صورة للمسألة وسأجيبك بوضوح واختصار!',
      sources: [{ title: 'مناهج الجمهورية اليمنية المعتمدة' }],
      suggestedActions: [
        { label: 'سؤال وزاري في العلوم', prompt: 'اختبرني بسؤال وزاري ذكي في العلوم للصف التاسع' },
        { label: 'تبسيط مقدار جبري (س+3س)', prompt: 'س+3س' },
        { label: 'لغز إعرابي في النحو', prompt: 'أعطني لغزاً إعرابياً ذكياً في النحو العربي' },
      ],
    },
  ]);

  const listRef = useRef<FlatList<ChatMessage>>(null);
  const currentSubjects = GRADE_SUBJECTS[selectedGrade];
  const activeGradeObj = GRADES.find((g) => g.id === selectedGrade) ?? GRADES[0];
  const activeSubjectObj =
    currentSubjects.find((s) => s.id === selectedSubject) ?? currentSubjects[0];

  useEffect(() => {
    return () => {
      Speech.stop();
    };
  }, []);

  const handleSelectGrade = (grade: '9' | '12') => {
    Haptics.selectionAsync().catch(() => {});
    setSelectedGrade(grade);
    const nextList = GRADE_SUBJECTS[grade];
    if (!nextList.some((s) => s.id === selectedSubject)) {
      setSelectedSubject('all');
    }
  };

  const handlePickImage = async (fromCamera: boolean) => {
    try {
      if (fromCamera) {
        const perm = await ImagePicker.requestCameraPermissionsAsync();
        if (!perm.granted) {
          Alert.alert('تنبيه', 'يرجى السماح بإذن الكاميرا لتصوير المسألة.');
          return;
        }
      } else {
        const perm = await ImagePicker.requestMediaLibraryPermissionsAsync();
        if (!perm.granted) {
          Alert.alert('تنبيه', 'يرجى السماح بالوصول للصور لاختيار صورة المسألة.');
          return;
        }
      }

      const result = fromCamera
        ? await ImagePicker.launchCameraAsync({
            base64: true,
            quality: 0.75,
            allowsEditing: true,
          })
        : await ImagePicker.launchImageLibraryAsync({
            mediaTypes: ['images'],
            base64: true,
            quality: 0.75,
            allowsEditing: true,
          });

      if (!result.canceled && result.assets[0]) {
        const asset = result.assets[0];
        if (asset.base64) {
          setPickedImage({
            uri: asset.uri,
            base64: asset.base64,
            mimeType: asset.mimeType || 'image/jpeg',
          });
        }
      }
    } catch {
      Alert.alert('تعذر فتح الصور', 'حدث خطأ أثناء اختيار الصورة.');
    }
  };

  const handleSpeak = (id: string, rawText: string) => {
    if (speakingId === id) {
      Speech.stop();
      setSpeakingId(null);
      return;
    }

    Speech.stop();
    const cleanText = rawText.replace(/[*#`_$\\>-]/g, ' ').replace(/\s+/g, ' ').trim();
    const isEnglish = /[a-zA-Z]{4,}/.test(cleanText) && !/[\u0600-\u06FF]{4,}/.test(cleanText);

    setSpeakingId(id);
    Speech.speak(cleanText, {
      language: isEnglish ? 'en-US' : 'ar-SA',
      rate: 0.95,
      onDone: () => setSpeakingId(null),
      onStopped: () => setSpeakingId(null),
      onError: () => setSpeakingId(null),
    });
  };

  const handleSend = async (customText?: string) => {
    const text = (customText ?? inputText).trim();
    if ((!text && !pickedImage) || isSending) return;

    Haptics.impactAsync(Haptics.ImpactFeedbackStyle.Light).catch(() => {});

    const imageSnapshot = pickedImage;
    const userMsg: ChatMessage = {
      id: Date.now().toString(),
      role: 'user',
      content: text || 'حل المسألة في هذه الصورة',
      imageUri: imageSnapshot?.uri,
    };

    const nextHistory = [...messages, userMsg].slice(-10).map((m) => ({
      role: m.role,
      content: m.content,
    }));

    setMessages((prev) => [...prev, userMsg]);
    if (!customText) setInputText('');
    setPickedImage(null);
    setIsSending(true);

    try {
      const res = await apiFetch<{
        reply: string;
        conversationId?: number;
        sources?: Array<{ title: string; section?: string }>;
        suggestedActions?: Array<{ label: string; prompt: string }>;
      }>('/api/ai/chat', {
        method: 'POST',
        body: JSON.stringify({
          message: userMsg.content,
          imageBase64: imageSnapshot?.base64,
          imageMimeType: imageSnapshot?.mimeType,
          conversationId,
          conversationHistory: nextHistory,
          gradeId: Number(selectedGrade),
          gradeName: activeGradeObj.label,
          subjectCode: selectedSubject !== 'all' ? selectedSubject : undefined,
          subjectName: selectedSubject !== 'all' ? activeSubjectObj.label : undefined,
          mode: 'ask',
        }),
      });

      if (res.conversationId) setConversationId(res.conversationId);

      setMessages((prev) => [
        ...prev,
        {
          id: (Date.now() + 1).toString(),
          role: 'assistant',
          content: res.reply,
          sources: res.sources,
          suggestedActions: res.suggestedActions ?? [],
        },
      ]);
    } catch {
      setMessages((prev) => [
        ...prev,
        {
          id: (Date.now() + 1).toString(),
          role: 'assistant',
          content: 'تعذر الاتصال بالخادم حالياً. تأكد من اتصالك بالإنترنت وحاول مجدداً.',
        },
      ]);
    } finally {
      setIsSending(false);
    }
  };

  return (
    <SafeAreaView style={styles.safeArea} edges={['top']}>
      {/* Top Gradient Header */}
      <LinearGradient
        colors={[...RAFIQ_GRADIENT]}
        start={{ x: 0, y: 0 }}
        end={{ x: 1, y: 1 }}
        style={styles.header}
      >
        <Text style={styles.headerTitle}>اسأل رفيق</Text>
        <Text style={styles.headerSubtitle}>
          ١. اختر الصف ← ٢. اختر المادة ← ٣. اكتب سؤالك أو صوّر المسألة
        </Text>

        {/* Step 1: Grade Selector */}
        <View style={styles.gradeRow}>
          {GRADES.map((g) => {
            const active = selectedGrade === g.id;
            return (
              <TouchableOpacity
                key={g.id}
                activeOpacity={0.85}
                onPress={() => handleSelectGrade(g.id)}
                style={[styles.gradeChip, active && styles.gradeChipActive]}
              >
                <Text
                  style={[
                    styles.gradeChipText,
                    active && styles.gradeChipTextActive,
                  ]}
                >
                  {g.label}
                </Text>
              </TouchableOpacity>
            );
          })}
        </View>
      </LinearGradient>

      {/* Step 2: Subject Selector */}
      <View style={styles.subjectsBarWrap}>
        <ScrollView
          horizontal
          showsHorizontalScrollIndicator={false}
          contentContainerStyle={styles.subjectsBar}
        >
          {currentSubjects.map((sub) => {
            const active = sub.id === selectedSubject;
            return (
              <TouchableOpacity
                key={sub.id}
                activeOpacity={0.8}
                onPress={() => {
                  Haptics.selectionAsync().catch(() => {});
                  setSelectedSubject(sub.id);
                }}
                style={[styles.subjectPill, active && styles.subjectPillActive]}
              >
                <Text
                  style={[
                    styles.subjectPillText,
                    active && styles.subjectPillTextActive,
                  ]}
                >
                  {sub.label}
                </Text>
              </TouchableOpacity>
            );
          })}
        </ScrollView>
      </View>

      {/* Chat Messages Feed */}
      <KeyboardAvoidingView
        style={styles.chatFlex}
        behavior={Platform.OS === 'ios' ? 'padding' : undefined}
      >
        <FlatList
          ref={listRef}
          data={messages}
          keyExtractor={(item) => item.id}
          contentContainerStyle={styles.chatList}
          onContentSizeChange={() =>
            listRef.current?.scrollToEnd({ animated: true })
          }
          renderItem={({ item }) => {
            const isUser = item.role === 'user';
            const isSpeaking = speakingId === item.id;
            return (
              <View
                style={[
                  styles.bubbleWrap,
                  isUser ? styles.bubbleWrapUser : styles.bubbleWrapBot,
                ]}
              >
                <View
                  style={[
                    styles.bubble,
                    isUser ? styles.bubbleUser : styles.bubbleBot,
                  ]}
                >
                  {item.imageUri && (
                    <Image
                      source={{ uri: item.imageUri }}
                      style={styles.msgImage}
                      resizeMode="contain"
                    />
                  )}
                  <MarkdownText content={item.content} isUser={isUser} />

                  {!isUser && item.sources && item.sources.length > 0 && (
                    <View style={styles.sourcesRow}>
                      <Ionicons
                        name="book-outline"
                        size={13}
                        color={RAFIQ_COLORS.primary}
                      />
                      <Text style={styles.sourceText} numberOfLines={1}>
                        {item.sources.map((s) => s.title).join(' • ')}
                      </Text>
                    </View>
                  )}

                  {!isUser && (
                    <View style={styles.msgFooter}>
                      <TouchableOpacity
                        onPress={() => handleSpeak(item.id, item.content)}
                        style={styles.speakBtn}
                      >
                        <Ionicons
                          name={isSpeaking ? 'stop-circle' : 'volume-high-outline'}
                          size={16}
                          color={RAFIQ_COLORS.primary}
                        />
                        <Text style={styles.speakBtnText}>
                          {isSpeaking ? 'إيقاف القراءة' : 'استماع'}
                        </Text>
                      </TouchableOpacity>
                    </View>
                  )}
                </View>

                {!isUser &&
                  item.suggestedActions &&
                  item.suggestedActions.length > 0 && (
                    <View style={styles.actionsWrap}>
                      {item.suggestedActions.map((act, idx) => (
                        <TouchableOpacity
                          key={idx}
                          activeOpacity={0.8}
                          onPress={() => handleSend(act.prompt)}
                          style={styles.actionChip}
                        >
                          <Text style={styles.actionChipText}>{act.label}</Text>
                        </TouchableOpacity>
                      ))}
                    </View>
                  )}
              </View>
            );
          }}
          ListFooterComponent={
            isSending ? (
              <View style={styles.typingRow}>
                <ActivityIndicator size="small" color={RAFIQ_COLORS.primary} />
                <Text style={styles.typingText}>رفيق يفكر ويجهز الإجابة...</Text>
              </View>
            ) : undefined
          }
        />

        {/* Quick Challenge Bar */}
        {selectedSubject !== 'all' && (
          <View style={styles.quickQuizBar}>
            <TouchableOpacity
              activeOpacity={0.85}
              onPress={() =>
                handleSend(
                  `اختبرني بسؤال وزاري في ${activeSubjectObj.label} لـ${activeGradeObj.label}`
                )
              }
              style={styles.quickQuizBtn}
            >
              <Ionicons
                name="flash-outline"
                size={15}
                color={RAFIQ_COLORS.primary}
              />
              <Text style={styles.quickQuizText}>
                اطرح سؤالاً وزارياً في {activeSubjectObj.label}
              </Text>
            </TouchableOpacity>
          </View>
        )}

        {/* Selected Image Preview */}
        {pickedImage && (
          <View style={styles.previewBar}>
            <Image
              source={{ uri: pickedImage.uri }}
              style={styles.previewThumb}
            />
            <Text style={styles.previewLabel}>صورة مسألة مرفقة</Text>
            <TouchableOpacity
              onPress={() => setPickedImage(null)}
              style={styles.removeImgBtn}
            >
              <Ionicons name="close" size={16} color={RAFIQ_COLORS.rose} />
            </TouchableOpacity>
          </View>
        )}

        {/* Bottom Input Bar with Camera & Gallery */}
        <View style={styles.inputBar}>
          <TouchableOpacity
            onPress={() => handlePickImage(true)}
            style={styles.iconBtn}
          >
            <Ionicons
              name="camera-outline"
              size={22}
              color={RAFIQ_COLORS.primary}
            />
          </TouchableOpacity>
          <TouchableOpacity
            onPress={() => handlePickImage(false)}
            style={styles.iconBtn}
          >
            <Ionicons
              name="image-outline"
              size={22}
              color={RAFIQ_COLORS.primary}
            />
          </TouchableOpacity>

          <TextInput
            value={inputText}
            onChangeText={setInputText}
            placeholder={
              selectedSubject !== 'all'
                ? `سؤالك في ${activeSubjectObj.label}...`
                : 'اكتب سؤالك أو مسألتك هنا...'
            }
            placeholderTextColor={RAFIQ_COLORS.textMuted}
            style={styles.textInput}
            multiline
            textAlign="right"
          />

          <TouchableOpacity
            onPress={() => handleSend()}
            disabled={(!inputText.trim() && !pickedImage) || isSending}
            style={[
              styles.sendBtn,
              (!inputText.trim() && !pickedImage) || isSending
                ? styles.sendBtnDisabled
                : undefined,
            ]}
          >
            <Ionicons name="send" size={18} color="#ffffff" />
          </TouchableOpacity>
        </View>
      </KeyboardAvoidingView>
    </SafeAreaView>
  );
}

const styles = StyleSheet.create({
  safeArea: { flex: 1, backgroundColor: RAFIQ_COLORS.background },
  header: {
    paddingHorizontal: 16,
    paddingTop: 12,
    paddingBottom: 14,
  },
  headerTitle: { fontSize: 19, fontWeight: '800', color: '#ffffff' },
  headerSubtitle: {
    fontSize: 11.5,
    color: '#e0f2fe',
    marginTop: 2,
    marginBottom: 10,
  },
  gradeRow: { flexDirection: 'row', gap: 8 },
  gradeChip: {
    flex: 1,
    paddingVertical: 8,
    borderRadius: 12,
    backgroundColor: 'rgba(255,255,255,0.16)',
    alignItems: 'center',
  },
  gradeChipActive: { backgroundColor: '#ffffff' },
  gradeChipText: { color: '#e0f2fe', fontSize: 12.5, fontWeight: '700' },
  gradeChipTextActive: { color: RAFIQ_COLORS.primary },
  subjectsBarWrap: {
    backgroundColor: '#ffffff',
    borderBottomWidth: 1,
    borderBottomColor: RAFIQ_COLORS.border,
  },
  subjectsBar: { paddingHorizontal: 12, paddingVertical: 9, gap: 8 },
  subjectPill: {
    paddingHorizontal: 13,
    paddingVertical: 6,
    borderRadius: 999,
    backgroundColor: '#f1f5f9',
    borderWidth: 1,
    borderColor: RAFIQ_COLORS.border,
  },
  subjectPillActive: {
    backgroundColor: RAFIQ_COLORS.primary,
    borderColor: RAFIQ_COLORS.primary,
  },
  subjectPillText: {
    fontSize: 12,
    fontWeight: '700',
    color: RAFIQ_COLORS.textSecondary,
  },
  subjectPillTextActive: { color: '#ffffff' },
  chatFlex: { flex: 1 },
  chatList: { padding: 14, gap: 12 },
  bubbleWrap: { maxWidth: '88%' },
  bubbleWrapUser: { alignSelf: 'flex-start' },
  bubbleWrapBot: { alignSelf: 'flex-end', width: '92%' },
  bubble: { borderRadius: 16, padding: 13 },
  bubbleUser: {
    backgroundColor: RAFIQ_COLORS.primary,
    borderTopRightRadius: 4,
  },
  bubbleBot: {
    backgroundColor: '#ffffff',
    borderWidth: 1,
    borderColor: RAFIQ_COLORS.border,
    borderTopLeftRadius: 4,
  },
  msgImage: {
    width: 210,
    height: 150,
    borderRadius: 10,
    marginBottom: 8,
    backgroundColor: 'rgba(0,0,0,0.08)',
  },
  sourcesRow: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: 6,
    marginTop: 10,
    paddingTop: 8,
    borderTopWidth: 1,
    borderTopColor: RAFIQ_COLORS.border,
  },
  sourceText: {
    flex: 1,
    fontSize: 11,
    fontWeight: '700',
    color: RAFIQ_COLORS.textSecondary,
  },
  msgFooter: {
    flexDirection: 'row',
    justifyContent: 'flex-end',
    marginTop: 6,
  },
  speakBtn: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: 4,
    backgroundColor: RAFIQ_COLORS.primarySoft,
    paddingHorizontal: 9,
    paddingVertical: 4,
    borderRadius: 999,
  },
  speakBtnText: {
    fontSize: 11,
    fontWeight: '700',
    color: RAFIQ_COLORS.primary,
  },
  actionsWrap: {
    flexDirection: 'row',
    flexWrap: 'wrap',
    gap: 6,
    marginTop: 8,
  },
  actionChip: {
    backgroundColor: RAFIQ_COLORS.primarySoft,
    borderWidth: 1,
    borderColor: '#bae6fd',
    paddingHorizontal: 11,
    paddingVertical: 7,
    borderRadius: 12,
  },
  actionChipText: {
    fontSize: 12,
    fontWeight: '700',
    color: RAFIQ_COLORS.primary,
  },
  typingRow: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: 8,
    paddingVertical: 8,
  },
  typingText: { fontSize: 12.5, color: RAFIQ_COLORS.textSecondary },
  quickQuizBar: {
    paddingHorizontal: 12,
    paddingVertical: 6,
    backgroundColor: '#f8fafc',
    borderTopWidth: 1,
    borderTopColor: RAFIQ_COLORS.border,
  },
  quickQuizBtn: {
    flexDirection: 'row',
    alignItems: 'center',
    justifyContent: 'center',
    gap: 6,
    backgroundColor: RAFIQ_COLORS.primarySoft,
    borderWidth: 1,
    borderColor: '#bae6fd',
    paddingVertical: 7,
    borderRadius: 10,
  },
  quickQuizText: {
    fontSize: 12,
    fontWeight: '800',
    color: RAFIQ_COLORS.primary,
  },
  previewBar: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: 10,
    paddingHorizontal: 12,
    paddingVertical: 8,
    backgroundColor: '#ffffff',
    borderTopWidth: 1,
    borderTopColor: RAFIQ_COLORS.border,
  },
  previewThumb: { width: 42, height: 42, borderRadius: 8 },
  previewLabel: {
    flex: 1,
    fontSize: 12.5,
    fontWeight: '700',
    color: RAFIQ_COLORS.textPrimary,
  },
  removeImgBtn: {
    padding: 6,
    borderRadius: 999,
    backgroundColor: '#fee2e2',
  },
  inputBar: {
    flexDirection: 'row',
    alignItems: 'flex-end',
    gap: 6,
    padding: 10,
    backgroundColor: '#ffffff',
    borderTopWidth: 1,
    borderTopColor: RAFIQ_COLORS.border,
  },
  iconBtn: {
    width: 40,
    height: 42,
    borderRadius: 12,
    backgroundColor: RAFIQ_COLORS.primarySoft,
    alignItems: 'center',
    justifyContent: 'center',
  },
  textInput: {
    flex: 1,
    minHeight: 42,
    maxHeight: 110,
    backgroundColor: '#f8fafc',
    borderWidth: 1,
    borderColor: RAFIQ_COLORS.border,
    borderRadius: 14,
    paddingHorizontal: 12,
    paddingVertical: 9,
    fontSize: 14,
    color: RAFIQ_COLORS.textPrimary,
  },
  sendBtn: {
    width: 42,
    height: 42,
    borderRadius: 14,
    backgroundColor: RAFIQ_COLORS.primary,
    alignItems: 'center',
    justifyContent: 'center',
  },
  sendBtnDisabled: { opacity: 0.45 },
});
