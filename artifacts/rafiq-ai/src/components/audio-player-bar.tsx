import { useState, useEffect, useRef } from 'react';
import {
  Play,
  Pause,
  RotateCcw,
  SkipBack,
  SkipForward,
  Volume2,
  VolumeX,
  Gauge,
  Repeat,
  Headphones,
} from 'lucide-react';
import { Button } from '@/components/ui/button';

export interface AudioTrackItem {
  id: string | number;
  title: string;
  subtitle?: string;
  audioUrl?: string;
  textToSpeak?: string;
  speechLang?: 'en-US' | 'ar-SA' | 'en-GB';
}

interface AudioPlayerBarProps {
  tracks: AudioTrackItem[];
  currentIndex: number;
  onIndexChange: (newIndex: number) => void;
  title?: string;
  reciterName?: string;
  onReciterChange?: (reciterId: string) => void;
  reciters?: Array<{ id: string; name: string; style: string }>;
  selectedReciterId?: string;
  autoPlayNext?: boolean;
}

export default function AudioPlayerBar({
  tracks,
  currentIndex,
  onIndexChange,
  title,
  reciterName,
  onReciterChange,
  reciters,
  selectedReciterId,
  autoPlayNext = true,
}: AudioPlayerBarProps) {
  const [isPlaying, setIsPlaying] = useState(false);
  const [currentTime, setCurrentTime] = useState(0);
  const [duration, setDuration] = useState(0);
  const [playbackRate, setPlaybackRate] = useState<number>(1.0);
  const [repeatMode, setRepeatMode] = useState<'once' | 'repeat3' | 'repeat5' | 'infinite'>('once');
  const [currentRepeatCount, setCurrentRepeatCount] = useState(0);
  const [isMuted, setIsMuted] = useState(false);
  const [audioError, setAudioError] = useState(false);

  const audioRef = useRef<HTMLAudioElement | null>(null);
  const currentTrack = tracks[currentIndex];

  // Initialize Audio element
  useEffect(() => {
    if (!audioRef.current) {
      audioRef.current = new Audio();
    }
    const audio = audioRef.current;

    const onTimeUpdate = () => {
      setCurrentTime(audio.currentTime);
      if (audio.duration && !isNaN(audio.duration)) {
        setDuration(audio.duration);
      }
    };

    const onLoadedMetadata = () => {
      setDuration(audio.duration || 0);
      setAudioError(false);
    };

    const onError = () => {
      setAudioError(true);
      // Fallback: if audio URL fails and we have speech text, try SpeechSynthesis
      if (currentTrack?.textToSpeak && 'speechSynthesis' in window) {
        speakText(currentTrack.textToSpeak, currentTrack.speechLang);
      }
    };

    const onEnded = () => {
      handleTrackEnd();
    };

    audio.addEventListener('timeupdate', onTimeUpdate);
    audio.addEventListener('loadedmetadata', onLoadedMetadata);
    audio.addEventListener('error', onError);
    audio.addEventListener('ended', onEnded);

    return () => {
      audio.removeEventListener('timeupdate', onTimeUpdate);
      audio.removeEventListener('loadedmetadata', onLoadedMetadata);
      audio.removeEventListener('error', onError);
      audio.removeEventListener('ended', onEnded);
    };
  }, [currentIndex, repeatMode, currentRepeatCount, tracks]);

  // Load and play when track changes
  useEffect(() => {
    if (!currentTrack || !audioRef.current) return;
    const audio = audioRef.current;

    if (currentTrack.audioUrl) {
      audio.src = currentTrack.audioUrl;
      audio.playbackRate = playbackRate;
      audio.muted = isMuted;
      setCurrentRepeatCount(0);
      setAudioError(false);

      if (isPlaying) {
        audio.play().catch((err) => {
          console.warn('Audio play auto-failed:', err);
          setIsPlaying(false);
        });
      }
    } else if (currentTrack.textToSpeak && isPlaying) {
      speakText(currentTrack.textToSpeak, currentTrack.speechLang);
    }
  }, [currentIndex, currentTrack?.audioUrl]);

  // Update playback rate
  useEffect(() => {
    if (audioRef.current) {
      audioRef.current.playbackRate = playbackRate;
    }
  }, [playbackRate]);

  // Update muted state
  useEffect(() => {
    if (audioRef.current) {
      audioRef.current.muted = isMuted;
    }
  }, [isMuted]);

  const handleTrackEnd = () => {
    // Check repeat logic
    if (repeatMode === 'repeat3' && currentRepeatCount < 2) {
      setCurrentRepeatCount((c) => c + 1);
      if (audioRef.current) {
        audioRef.current.currentTime = 0;
        audioRef.current.play();
      }
      return;
    }

    if (repeatMode === 'repeat5' && currentRepeatCount < 4) {
      setCurrentRepeatCount((c) => c + 1);
      if (audioRef.current) {
        audioRef.current.currentTime = 0;
        audioRef.current.play();
      }
      return;
    }

    if (repeatMode === 'infinite') {
      if (audioRef.current) {
        audioRef.current.currentTime = 0;
        audioRef.current.play();
      }
      return;
    }

    // Move to next track if available
    if (autoPlayNext && currentIndex < tracks.length - 1) {
      setCurrentRepeatCount(0);
      onIndexChange(currentIndex + 1);
    } else {
      setIsPlaying(false);
      setCurrentRepeatCount(0);
    }
  };

  const togglePlay = () => {
    if (!currentTrack) return;

    if (isPlaying) {
      if (audioRef.current) {
        audioRef.current.pause();
      }
      if ('speechSynthesis' in window) {
        window.speechSynthesis.cancel();
      }
      setIsPlaying(false);
    } else {
      if (currentTrack.audioUrl && audioRef.current) {
        audioRef.current.play().then(() => {
          setIsPlaying(true);
        }).catch(() => {
          // Fallback to speech if audio blocked
          if (currentTrack.textToSpeak && 'speechSynthesis' in window) {
            speakText(currentTrack.textToSpeak, currentTrack.speechLang);
            setIsPlaying(true);
          }
        });
      } else if (currentTrack.textToSpeak) {
        speakText(currentTrack.textToSpeak, currentTrack.speechLang);
        setIsPlaying(true);
      }
    }
  };

  const speakText = (text: string, lang: string = 'ar-SA') => {
    if (!('speechSynthesis' in window)) return;
    window.speechSynthesis.cancel();

    const utter = new SpeechSynthesisUtterance(text);
    utter.lang = lang;
    utter.rate = playbackRate;
    utter.onend = () => {
      handleTrackEnd();
    };
    utter.onerror = () => {
      setIsPlaying(false);
    };
    window.speechSynthesis.speak(utter);
  };

  const handleNext = () => {
    if (currentIndex < tracks.length - 1) {
      onIndexChange(currentIndex + 1);
    }
  };

  const handlePrev = () => {
    if (currentIndex > 0) {
      onIndexChange(currentIndex - 1);
    }
  };

  const handleReplay = () => {
    if (audioRef.current) {
      audioRef.current.currentTime = 0;
      audioRef.current.play();
      setIsPlaying(true);
    }
  };

  const cyclePlaybackRate = () => {
    const rates = [0.75, 1.0, 1.25, 1.5];
    const nextIdx = (rates.indexOf(playbackRate) + 1) % rates.length;
    setPlaybackRate(rates[nextIdx]);
  };

  const cycleRepeatMode = () => {
    const modes: Array<'once' | 'repeat3' | 'repeat5' | 'infinite'> = [
      'once',
      'repeat3',
      'repeat5',
      'infinite',
    ];
    const nextIdx = (modes.indexOf(repeatMode) + 1) % modes.length;
    setRepeatMode(modes[nextIdx]);
    setCurrentRepeatCount(0);
  };

  const formatTime = (secs: number) => {
    if (isNaN(secs)) return '00:00';
    const m = Math.floor(secs / 60);
    const s = Math.floor(secs % 60);
    return `${m.toString().padStart(2, '0')}:${s.toString().padStart(2, '0')}`;
  };

  if (!currentTrack) return null;

  return (
    <div className="bg-gradient-to-r from-sky-950 via-slate-900 to-indigo-950 text-white rounded-2xl p-4 shadow-xl border border-sky-800/40" dir="rtl">
      {/* Top Header: Track title, Reciter selector, and info */}
      <div className="flex flex-wrap items-center justify-between gap-3 pb-3 border-b border-sky-800/40">
        <div className="flex items-center gap-3">
          <div className="w-10 h-10 rounded-xl bg-sky-500/20 border border-sky-400/30 flex items-center justify-center text-sky-300">
            <Headphones className="h-5 w-5" />
          </div>
          <div>
            <h4 className="text-sm font-bold text-white leading-tight">
              {currentTrack.title || title || 'المشغل الصوتي التعليمي'}
            </h4>
            <p className="text-xs text-sky-200/80">
              {currentTrack.subtitle || reciterName || 'رفيق AI للتعليم الصوتي'}
            </p>
          </div>
        </div>

        {/* Reciter Selector if available */}
        {reciters && reciters.length > 0 && onReciterChange && (
          <div className="flex items-center gap-2">
            <span className="text-xs text-sky-300 font-medium hidden sm:inline">القارئ:</span>
            <select
              value={selectedReciterId || reciters[0].id}
              onChange={(e) => onReciterChange(e.target.value)}
              className="bg-slate-800/90 text-white text-xs rounded-xl px-2.5 py-1.5 border border-sky-700/50 focus:outline-hidden focus:border-sky-400"
            >
              {reciters.map((r) => (
                <option key={r.id} value={r.id}>
                  {r.name}
                </option>
              ))}
            </select>
          </div>
        )}
      </div>

      {/* Progress Bar */}
      <div className="mt-3">
        <div className="flex items-center justify-between text-[11px] text-sky-300/80 font-mono mb-1">
          <span>{formatTime(currentTime)}</span>
          <span>{tracks.length > 1 ? `المقطع ${currentIndex + 1} من ${tracks.length}` : ''}</span>
          <span>{formatTime(duration)}</span>
        </div>
        <div
          className="h-1.5 w-full bg-slate-800 rounded-full overflow-hidden cursor-pointer relative"
          onClick={(e) => {
            if (!duration || !audioRef.current) return;
            const rect = e.currentTarget.getBoundingClientRect();
            // In RTL, click from right or left depending on layout
            const clickPos = (e.clientX - rect.left) / rect.width;
            audioRef.current.currentTime = clickPos * duration;
          }}
        >
          <div
            className="h-full bg-gradient-to-r from-sky-400 to-amber-400 transition-all duration-150"
            style={{ width: `${duration ? (currentTime / duration) * 100 : 0}%` }}
          />
        </div>
      </div>

      {/* Control Buttons Bar */}
      <div className="flex items-center justify-between gap-2 mt-3 pt-1">
        {/* Left Side: Speed & Repeat Settings */}
        <div className="flex items-center gap-1.5">
          {/* Speed Toggle */}
          <button
            type="button"
            onClick={cyclePlaybackRate}
            className="px-2.5 py-1 text-xs font-bold rounded-lg bg-slate-800/80 hover:bg-slate-700 text-sky-200 border border-sky-700/30 transition flex items-center gap-1"
            title="سرعة القراءة"
          >
            <Gauge className="h-3 w-3" />
            <span>{playbackRate}x</span>
          </button>

          {/* Repeat Mode */}
          <button
            type="button"
            onClick={cycleRepeatMode}
            className={`px-2.5 py-1 text-xs font-bold rounded-lg border transition flex items-center gap-1 ${
              repeatMode !== 'once'
                ? 'bg-amber-500/20 border-amber-400 text-amber-300'
                : 'bg-slate-800/80 hover:bg-slate-700 text-sky-200 border-sky-700/30'
            }`}
            title="تكرار للحفظ"
          >
            <Repeat className="h-3 w-3" />
            <span>
              {repeatMode === 'once'
                ? 'مرة'
                : repeatMode === 'repeat3'
                ? `3 مرات (${currentRepeatCount + 1}/3)`
                : repeatMode === 'repeat5'
                ? `5 مرات (${currentRepeatCount + 1}/5)`
                : 'تكرار مستمر'}
            </span>
          </button>
        </div>

        {/* Center: Play, Prev, Next, Replay */}
        <div className="flex items-center gap-2">
          {/* Previous Track */}
          <button
            type="button"
            onClick={handlePrev}
            disabled={currentIndex === 0}
            className="p-2 rounded-xl text-sky-200 hover:text-white hover:bg-slate-800 disabled:opacity-40 disabled:hover:bg-transparent transition cursor-pointer"
            title="السابق"
          >
            <SkipForward className="h-4 w-4" />
          </button>

          {/* Play / Pause Primary Button */}
          <Button
            type="button"
            onClick={togglePlay}
            className="h-11 w-11 rounded-2xl bg-amber-500 hover:bg-amber-400 text-slate-950 font-bold shadow-lg shadow-amber-500/20 flex items-center justify-center transition transform active:scale-95"
            title={isPlaying ? 'إيقاف مؤقت' : 'تشغيل'}
          >
            {isPlaying ? <Pause className="h-5 w-5 fill-current" /> : <Play className="h-5 w-5 fill-current mr-0.5" />}
          </Button>

          {/* Next Track */}
          <button
            type="button"
            onClick={handleNext}
            disabled={currentIndex === tracks.length - 1}
            className="p-2 rounded-xl text-sky-200 hover:text-white hover:bg-slate-800 disabled:opacity-40 disabled:hover:bg-transparent transition cursor-pointer"
            title="التالي"
          >
            <SkipBack className="h-4 w-4" />
          </button>

          {/* Replay */}
          <button
            type="button"
            onClick={handleReplay}
            className="p-2 rounded-xl text-sky-200 hover:text-white hover:bg-slate-800 transition cursor-pointer"
            title="إعادة الاستماع"
          >
            <RotateCcw className="h-4 w-4" />
          </button>
        </div>

        {/* Right Side: Mute Toggle */}
        <div className="flex items-center">
          <button
            type="button"
            onClick={() => setIsMuted(!isMuted)}
            className="p-2 rounded-xl text-sky-300 hover:text-white hover:bg-slate-800 transition"
            title={isMuted ? 'إلغاء الكتم' : 'كتم'}
          >
            {isMuted ? <VolumeX className="h-4 w-4 text-red-400" /> : <Volume2 className="h-4 w-4" />}
          </button>
        </div>
      </div>
    </div>
  );
}
