import React from 'react';
import { createBottomTabNavigator } from '@react-navigation/bottom-tabs';
import { createNativeStackNavigator } from '@react-navigation/native-stack';
import { Ionicons } from '@expo/vector-icons';
import { RAFIQ_COLORS } from '../theme/colors';
import { HomeScreen } from '../screens/HomeScreen';
import { CurriculumBrowseScreen } from '../screens/CurriculumBrowseScreen';
import { LessonExplainScreen } from '../screens/LessonExplainScreen';
import { AskRafiqScreen } from '../screens/AskRafiqScreen';
import { AudioScreen } from '../screens/AudioScreen';
import { ProgressScreen } from '../screens/ProgressScreen';

export type CurriculumStackParamList = {
  CurriculumBrowse: undefined;
  LessonExplain: {
    lessonId: number;
    lessonTitle: string;
    subjectName: string;
  };
};

export type RootTabParamList = {
  Home: undefined;
  Curriculum: undefined;
  AskRafiq: undefined;
  Audio: undefined;
  Progress: undefined;
};

const Stack = createNativeStackNavigator<CurriculumStackParamList>();
const Tab = createBottomTabNavigator<RootTabParamList>();

function CurriculumStackNavigator() {
  return (
    <Stack.Navigator screenOptions={{ headerShown: false }}>
      <Stack.Screen name="CurriculumBrowse" component={CurriculumBrowseScreen} />
      <Stack.Screen name="LessonExplain" component={LessonExplainScreen} />
    </Stack.Navigator>
  );
}

const TAB_ICONS: Record<
  keyof RootTabParamList,
  { active: keyof typeof Ionicons.glyphMap; inactive: keyof typeof Ionicons.glyphMap; label: string }
> = {
  Home: { active: 'home', inactive: 'home-outline', label: 'الرئيسية' },
  Curriculum: { active: 'book', inactive: 'book-outline', label: 'المناهج' },
  AskRafiq: { active: 'chatbubbles', inactive: 'chatbubbles-outline', label: 'اسأل رفيق' },
  Audio: { active: 'headset', inactive: 'headset-outline', label: 'الصوتيات' },
  Progress: { active: 'trophy', inactive: 'trophy-outline', label: 'إنجازي' },
};

export function RootNavigator() {
  return (
    <Tab.Navigator
      initialRouteName="Home"
      screenOptions={({ route }) => {
        const meta = TAB_ICONS[route.name];
        return {
          headerShown: false,
          tabBarLabel: meta.label,
          tabBarActiveTintColor: RAFIQ_COLORS.primary,
          tabBarInactiveTintColor: RAFIQ_COLORS.textMuted,
          tabBarLabelStyle: {
            fontSize: 11.5,
            fontWeight: '700',
            marginBottom: 4,
          },
          tabBarStyle: {
            height: 64,
            paddingTop: 6,
            backgroundColor: '#ffffff',
            borderTopColor: RAFIQ_COLORS.border,
            borderTopWidth: 1,
            elevation: 8,
          },
          tabBarIcon: ({ focused, color, size }) => (
            <Ionicons
              name={focused ? meta.active : meta.inactive}
              size={size}
              color={color}
            />
          ),
        };
      }}
    >
      <Tab.Screen name="Home" component={HomeScreen} />
      <Tab.Screen name="Curriculum" component={CurriculumStackNavigator} />
      <Tab.Screen name="AskRafiq" component={AskRafiqScreen} />
      <Tab.Screen name="Audio" component={AudioScreen} />
      <Tab.Screen name="Progress" component={ProgressScreen} />
    </Tab.Navigator>
  );
}
