import urllib.request
import json

def fetch_surah(num):
    url = f"https://api.alquran.cloud/v1/surah/{num}"
    req = urllib.request.urlopen(url, timeout=10)
    data = json.loads(req.read().decode('utf-8'))
    return data['data']['ayahs']

surah49 = fetch_surah(49)
surah25 = fetch_surah(25)
surah24 = fetch_surah(24)
surah30 = fetch_surah(30)

result = {
    "hujurat": [{"ayah": a["numberInSurah"], "text": a["text"]} for a in surah49],
    "furqan_ibad": [{"ayah": a["numberInSurah"], "text": a["text"]} for a in surah25 if 63 <= a["numberInSurah"] <= 77],
    "nur": [{"ayah": a["numberInSurah"], "text": a["text"]} for a in surah24 if (27 <= a["numberInSurah"] <= 46) or (58 <= a["numberInSurah"] <= 61)],
    "rum": [{"ayah": a["numberInSurah"], "text": a["text"]} for a in surah30 if 17 <= a["numberInSurah"] <= 27]
}

with open("scripts/quran_audio_verified.json", "w", encoding="utf-8") as f:
    json.dump(result, f, ensure_ascii=False, indent=2)

print("Fetched successfully!")
print("Hujurat:", len(result["hujurat"]))
print("Ibad al-Rahman (Furqan):", len(result["furqan_ibad"]))
print("Nur:", len(result["nur"]))
print("Rum:", len(result["rum"]))
