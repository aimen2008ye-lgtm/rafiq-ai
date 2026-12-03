import React, { useState } from 'react';
import {
  Image,
  ScrollView,
  StyleSheet,
  Text,
  TouchableOpacity,
  View,
} from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { LinearGradient } from 'expo-linear-gradient';
import { Ionicons } from '@expo/vector-icons';
import { BottomTabNavigationProp } from '@react-navigation/bottom-tabs';
import { useNavigation } from '@react-navigation/native';
import { RAFIQ_COLORS, RAFIQ_GRADIENT } from '../theme/colors';
import { YemenFlag } from '../components/YemenFlag';
import type { RootTabParamList } from '../navigation/RootNavigator';

type HomeNavProp = BottomTabNavigationProp<RootTabParamList, 'Home'>;

export function HomeScreen() {
  const navigation = useNavigation<HomeNavProp>();
  const [selectedGrade, setSelectedGrade] = useState<'9' | '12'>('9');

  const features: Array<{
    key: keyof RootTabParamList;
    title: string;
    subtitle: string;
    icon: keyof typeof Ionicons.glyphMap;
    accent: string;
    bg: string;
  }> = [
    {
      key: 'Curriculum',
      title: 'اشرح لي رفيق',
      subtitle: 'شرح الدروس خطوة بخطوة عبر ٤ مراحل تفاعلية',
      icon: 'book-outline',
      accent: RAFIQ_COLORS.primary,
      bg: RAFIQ_COLORS.primarySoft,
    },
    {
      key: 'AskRafiq',
      title: 'اسأل رفيق',
      subtitle: 'أسئلة سريعة، حل معادلات، وتحديات وزارية',
      icon: 'chatbubbles-outline',
      accent: RAFIQ_COLORS.emerald,
      bg: RAFIQ_COLORS.emeraldLight,
    },
    {
      key: 'Audio',
      title: 'مكتبة الصوتيات',
      subtitle: 'تلاوات القرآن المقرر (١٢ سورة) ومحادثات الإنجليزي',
      icon: 'headset-outline',
      accent: RAFIQ_COLORS.violet,
      bg: RAFIQ_COLORS.violetLight,
    },
    {
      key: 'Progress',
      title: 'إنجازي والاختبارات',
      subtitle: 'متابعة التقدم في المواد والامتحانات الوزارية',
      icon: 'trophy-outline',
      accent: RAFIQ_COLORS.amber,
      bg: RAFIQ_COLORS.amberLight,
    },
  ];

  return (
    <SafeAreaView style={styles.safeArea} edges={['top']}>
      <ScrollView
        style={styles.scroll}
        contentContainerStyle={styles.scrollContent}
        showsVerticalScrollIndicator={false}
      >
        {/* Header Gradient Card */}
        <LinearGradient
          colors={[...RAFIQ_GRADIENT]}
          start={{ x: 0, y: 0 }}
          end={{ x: 1, y: 1 }}
          style={styles.heroCard}
        >
          <View style={styles.heroTopRow}>
            <View style={styles.brandRow}>
              <Image
                source={require('../../assets/icon.png')}
                style={styles.logoImage}
              />
              <View style={styles.brandTextWrap}>
                <View style={styles.titleFlagRow}>
                  <Text style={styles.heroTitle}>رفيق AI</Text>
                  <View style={styles.flagPill}>
                    <YemenFlag width={18} height={12} />
                    <Text style={styles.flagPillText}>المنهج اليمني</Text>
                  </View>
                </View>
                <Text style={styles.heroSubtitle}>
                  رفيق الطالب اليمني الذكي للتعلّم والتفوق الوزاري
                </Text>
              </View>
            </View>
          </View>

          {/* Stats Pills */}
          <View style={styles.statsRow}>
            <View style={styles.statBadge}>
              <Text style={styles.statBadgeText}>١٩ مادة دراسية</Text>
            </View>
            <View style={styles.statBadge}>
              <Text style={styles.statBadgeText}>٨٢٠ درساً</Text>
            </View>
            <View style={styles.statBadge}>
              <Text style={styles.statBadgeText}>٨٢٠ تمريناً</Text>
            </View>
          </View>
        </LinearGradient>

        {/* Grade Switcher */}
        <View style={styles.gradeCard}>
          <Text style={styles.sectionLabel}>اختر مرحلتك الدراسية:</Text>
          <View style={styles.gradeTabs}>
            <TouchableOpacity
              activeOpacity={0.85}
              onPress={() => setSelectedGrade('9')}
              style={[
                styles.gradeButton,
                selectedGrade === '9' && styles.gradeButtonActive,
              ]}
            >
              <Text
                style={[
                  styles.gradeButtonText,
                  selectedGrade === '9' && styles.gradeButtonTextActive,
                ]}
              >
                الصف التاسع الأساسي
              </Text>
            </TouchableOpacity>

            <TouchableOpacity
              activeOpacity={0.85}
              onPress={() => setSelectedGrade('12')}
              style={[
                styles.gradeButton,
                selectedGrade === '12' && styles.gradeButtonActive,
              ]}
            >
              <Text
                style={[
                  styles.gradeButtonText,
                  selectedGrade === '12' && styles.gradeButtonTextActive,
                ]}
              >
                الصف الثالث الثانوي
              </Text>
            </TouchableOpacity>
          </View>
        </View>

        {/* Main Feature Cards */}
        <Text style={styles.sectionHeading}>أقسام المنصة الرئيسية</Text>
        <View style={styles.cardsGrid}>
          {features.map((item) => (
            <TouchableOpacity
              key={item.key}
              activeOpacity={0.85}
              onPress={() => navigation.navigate(item.key)}
              style={styles.featureCard}
            >
              <View style={[styles.iconCircle, { backgroundColor: item.bg }]}>
                <Ionicons name={item.icon} size={24} color={item.accent} />
              </View>
              <View style={styles.featureBody}>
                <Text style={styles.featureTitle}>{item.title}</Text>
                <Text style={styles.featureSubtitle}>{item.subtitle}</Text>
              </View>
              <Ionicons
                name="chevron-back"
                size={20}
                color={RAFIQ_COLORS.textMuted}
              />
            </TouchableOpacity>
          ))}
        </View>
      </ScrollView>
    </SafeAreaView>
  );
}

const styles = StyleSheet.create({
  safeArea: {
    flex: 1,
    backgroundColor: RAFIQ_COLORS.background,
  },
  scroll: {
    flex: 1,
  },
  scrollContent: {
    padding: 16,
    paddingBottom: 28,
  },
  heroCard: {
    borderRadius: 20,
    padding: 18,
    marginBottom: 16,
    elevation: 4,
    shadowColor: RAFIQ_COLORS.primary,
    shadowOpacity: 0.25,
    shadowRadius: 8,
    shadowOffset: { width: 0, height: 4 },
  },
  heroTopRow: {
    flexDirection: 'row',
    alignItems: 'center',
    justifyContent: 'space-between',
  },
  brandRow: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: 12,
    flex: 1,
  },
  logoImage: {
    width: 56,
    height: 56,
    borderRadius: 14,
    borderWidth: 1.5,
    borderColor: 'rgba(255,255,255,0.45)',
  },
  brandTextWrap: {
    flex: 1,
  },
  titleFlagRow: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: 8,
    marginBottom: 4,
  },
  heroTitle: {
    fontSize: 22,
    fontWeight: '800',
    color: '#ffffff',
  },
  flagPill: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: 5,
    backgroundColor: 'rgba(255,255,255,0.18)',
    paddingHorizontal: 8,
    paddingVertical: 3,
    borderRadius: 999,
  },
  flagPillText: {
    fontSize: 11,
    fontWeight: '700',
    color: '#ffffff',
  },
  heroSubtitle: {
    fontSize: 13,
    color: '#e0f2fe',
    lineHeight: 19,
  },
  statsRow: {
    flexDirection: 'row',
    flexWrap: 'wrap',
    gap: 8,
    marginTop: 14,
  },
  statBadge: {
    backgroundColor: 'rgba(255,255,255,0.2)',
    paddingHorizontal: 10,
    paddingVertical: 5,
    borderRadius: 999,
  },
  statBadgeText: {
    color: '#ffffff',
    fontSize: 11.5,
    fontWeight: '700',
  },
  gradeCard: {
    backgroundColor: RAFIQ_COLORS.card,
    borderRadius: 16,
    padding: 14,
    borderWidth: 1,
    borderColor: RAFIQ_COLORS.border,
    marginBottom: 18,
  },
  sectionLabel: {
    fontSize: 13,
    fontWeight: '700',
    color: RAFIQ_COLORS.textSecondary,
    marginBottom: 10,
  },
  gradeTabs: {
    flexDirection: 'row',
    gap: 10,
  },
  gradeButton: {
    flex: 1,
    paddingVertical: 10,
    paddingHorizontal: 12,
    borderRadius: 12,
    backgroundColor: '#f1f5f9',
    alignItems: 'center',
    borderWidth: 1,
    borderColor: RAFIQ_COLORS.border,
  },
  gradeButtonActive: {
    backgroundColor: RAFIQ_COLORS.primary,
    borderColor: RAFIQ_COLORS.primary,
  },
  gradeButtonText: {
    fontSize: 13,
    fontWeight: '700',
    color: RAFIQ_COLORS.textSecondary,
  },
  gradeButtonTextActive: {
    color: '#ffffff',
  },
  sectionHeading: {
    fontSize: 16,
    fontWeight: '800',
    color: RAFIQ_COLORS.textPrimary,
    marginBottom: 10,
  },
  cardsGrid: {
    gap: 12,
  },
  featureCard: {
    flexDirection: 'row',
    alignItems: 'center',
    backgroundColor: RAFIQ_COLORS.card,
    borderRadius: 16,
    padding: 14,
    borderWidth: 1,
    borderColor: RAFIQ_COLORS.border,
    gap: 12,
  },
  iconCircle: {
    width: 48,
    height: 48,
    borderRadius: 14,
    alignItems: 'center',
    justifyContent: 'center',
  },
  featureBody: {
    flex: 1,
  },
  featureTitle: {
    fontSize: 15.5,
    fontWeight: '800',
    color: RAFIQ_COLORS.textPrimary,
    marginBottom: 2,
  },
  featureSubtitle: {
    fontSize: 12.5,
    color: RAFIQ_COLORS.textSecondary,
    lineHeight: 18,
  },
});
