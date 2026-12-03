import React from 'react';
import { StyleSheet, Text, View } from 'react-native';
import { RAFIQ_COLORS } from '../theme/colors';

interface MarkdownTextProps {
  content: string;
  isUser?: boolean;
}

function renderInlineSpans(text: string, isUser: boolean) {
  const parts = text.split(/(\*\*[^*]+\*\*|`[^`]+`)/g);
  return parts.map((part, idx) => {
    if (part.startsWith('**') && part.endsWith('**') && part.length > 4) {
      return (
        <Text
          key={idx}
          style={[
            styles.bold,
            isUser ? styles.userText : styles.assistantText,
          ]}
        >
          {part.slice(2, -2)}
        </Text>
      );
    }
    if (part.startsWith('`') && part.endsWith('`') && part.length > 2) {
      return (
        <Text
          key={idx}
          style={[
            styles.inlineCode,
            isUser && styles.inlineCodeUser,
          ]}
        >
          {part.slice(1, -1)}
        </Text>
      );
    }
    return <Text key={idx}>{part}</Text>;
  });
}

export function MarkdownText({ content, isUser = false }: MarkdownTextProps) {
  const lines = content.split('\n');

  return (
    <View style={styles.container}>
      {lines.map((rawLine, idx) => {
        const line = rawLine.trim();
        if (!line) {
          return <View key={idx} style={styles.spacer} />;
        }

        if (line === '---' || line === '***') {
          return (
            <View
              key={idx}
              style={[styles.divider, isUser && styles.dividerUser]}
            />
          );
        }

        if (line.startsWith('### ') || line.startsWith('#### ')) {
          const clean = line.replace(/^#{1,6}\s+/, '');
          return (
            <Text
              key={idx}
              style={[
                styles.heading,
                isUser ? styles.userText : styles.headingAssistant,
              ]}
            >
              {clean}
            </Text>
          );
        }

        if (line.startsWith('- ') || line.startsWith('* ')) {
          const body = line.slice(2);
          return (
            <View key={idx} style={styles.bulletRow}>
              <Text style={[styles.bulletDot, isUser && styles.userText]}>•</Text>
              <Text
                style={[
                  styles.paragraph,
                  styles.bulletText,
                  isUser ? styles.userText : styles.assistantText,
                ]}
              >
                {renderInlineSpans(body, isUser)}
              </Text>
            </View>
          );
        }

        const cleanLine = line.replace(/^>\s*/, '');
        return (
          <Text
            key={idx}
            style={[
              styles.paragraph,
              isUser ? styles.userText : styles.assistantText,
            ]}
          >
            {renderInlineSpans(cleanLine, isUser)}
          </Text>
        );
      })}
    </View>
  );
}

const styles = StyleSheet.create({
  container: {
    gap: 4,
  },
  spacer: {
    height: 4,
  },
  divider: {
    height: 1,
    backgroundColor: RAFIQ_COLORS.border,
    marginVertical: 6,
  },
  dividerUser: {
    backgroundColor: 'rgba(255,255,255,0.28)',
  },
  heading: {
    fontSize: 15,
    fontWeight: '800',
    marginTop: 4,
    marginBottom: 2,
    lineHeight: 22,
  },
  headingAssistant: {
    color: RAFIQ_COLORS.primary,
  },
  paragraph: {
    fontSize: 14,
    lineHeight: 22,
  },
  assistantText: {
    color: RAFIQ_COLORS.textPrimary,
  },
  userText: {
    color: '#ffffff',
  },
  bold: {
    fontWeight: '800',
  },
  inlineCode: {
    backgroundColor: '#e0f2fe',
    color: '#0369a1',
    fontWeight: '700',
  },
  inlineCodeUser: {
    backgroundColor: 'rgba(255,255,255,0.2)',
    color: '#ffffff',
  },
  bulletRow: {
    flexDirection: 'row',
    alignItems: 'flex-start',
    gap: 6,
    paddingRight: 4,
  },
  bulletDot: {
    fontSize: 15,
    fontWeight: '800',
    color: RAFIQ_COLORS.primary,
    lineHeight: 22,
  },
  bulletText: {
    flex: 1,
  },
});
