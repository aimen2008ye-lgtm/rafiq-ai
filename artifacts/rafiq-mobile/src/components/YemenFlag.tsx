import React from 'react';
import { StyleSheet, View } from 'react-native';
import { RAFIQ_COLORS } from '../theme/colors';

interface YemenFlagProps {
  width?: number;
  height?: number;
}

export function YemenFlag({ width = 22, height = 15 }: YemenFlagProps) {
  return (
    <View style={[styles.container, { width, height }]}>
      <View style={[styles.stripe, { backgroundColor: RAFIQ_COLORS.yemenRed }]} />
      <View style={[styles.stripe, { backgroundColor: RAFIQ_COLORS.yemenWhite }]} />
      <View style={[styles.stripe, { backgroundColor: RAFIQ_COLORS.yemenBlack }]} />
    </View>
  );
}

const styles = StyleSheet.create({
  container: {
    borderRadius: 3,
    overflow: 'hidden',
    borderWidth: 0.5,
    borderColor: 'rgba(15, 23, 42, 0.2)',
  },
  stripe: {
    flex: 1,
    width: '100%',
  },
});
