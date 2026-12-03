import React from 'react';
import { StyleSheet, Text, View } from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { LinearGradient } from 'expo-linear-gradient';
import { Ionicons } from '@expo/vector-icons';
import { RAFIQ_COLORS, RAFIQ_GRADIENT } from '../theme/colors';

interface PhaseScreenShellProps {
  title: string;
  subtitle: string;
  description: string;
  icon: keyof typeof Ionicons.glyphMap;
  phaseLabel: string;
}

export function PhaseScreenShell({
  title,
  subtitle,
  description,
  icon,
  phaseLabel,
}: PhaseScreenShellProps) {
  return (
    <SafeAreaView style={styles.safeArea} edges={['top']}>
      <LinearGradient
        colors={[...RAFIQ_GRADIENT]}
        start={{ x: 0, y: 0 }}
        end={{ x: 1, y: 1 }}
        style={styles.header}
      >
        <Text style={styles.headerTitle}>{title}</Text>
        <Text style={styles.headerSubtitle}>{subtitle}</Text>
      </LinearGradient>

      <View style={styles.body}>
        <View style={styles.card}>
          <View style={styles.iconWrap}>
            <Ionicons name={icon} size={36} color={RAFIQ_COLORS.primary} />
          </View>
          <View style={styles.phasePill}>
            <Text style={styles.phasePillText}>{phaseLabel}</Text>
          </View>
          <Text style={styles.cardTitle}>{title}</Text>
          <Text style={styles.cardDesc}>{description}</Text>
        </View>
      </View>
    </SafeAreaView>
  );
}

const styles = StyleSheet.create({
  safeArea: {
    flex: 1,
    backgroundColor: RAFIQ_COLORS.background,
  },
  header: {
    paddingHorizontal: 18,
    paddingVertical: 16,
    borderBottomLeftRadius: 20,
    borderBottomRightRadius: 20,
  },
  headerTitle: {
    fontSize: 20,
    fontWeight: '800',
    color: '#ffffff',
  },
  headerSubtitle: {
    fontSize: 12.5,
    color: '#e0f2fe',
    marginTop: 2,
  },
  body: {
    flex: 1,
    padding: 18,
    justifyContent: 'center',
  },
  card: {
    backgroundColor: RAFIQ_COLORS.card,
    borderRadius: 20,
    padding: 24,
    alignItems: 'center',
    borderWidth: 1,
    borderColor: RAFIQ_COLORS.border,
  },
  iconWrap: {
    width: 72,
    height: 72,
    borderRadius: 22,
    backgroundColor: RAFIQ_COLORS.primarySoft,
    alignItems: 'center',
    justifyContent: 'center',
    marginBottom: 14,
  },
  phasePill: {
    backgroundColor: RAFIQ_COLORS.primaryLight,
    paddingHorizontal: 12,
    paddingVertical: 4,
    borderRadius: 999,
    marginBottom: 10,
  },
  phasePillText: {
    color: RAFIQ_COLORS.primary,
    fontSize: 12,
    fontWeight: '800',
  },
  cardTitle: {
    fontSize: 18,
    fontWeight: '800',
    color: RAFIQ_COLORS.textPrimary,
    marginBottom: 6,
  },
  cardDesc: {
    fontSize: 13.5,
    color: RAFIQ_COLORS.textSecondary,
    textAlign: 'center',
    lineHeight: 21,
  },
});
