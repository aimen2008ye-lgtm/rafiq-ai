function RafiqMascot() {
  return (
    <div
      className="hero-mascot"
      role="img"
      aria-label="رفيق، روبوت تعليمي ودود"
      data-testid="img-rafiq-mascot"
    >
      <svg viewBox="0 0 260 280" fill="none" aria-hidden="true" focusable="false">
        <ellipse cx="132" cy="266" rx="67" ry="9" fill="#0C4F91" fillOpacity=".2" />

        {/* Rafiq's antenna and signature golden star */}
        <path d="M130 47V29" stroke="#D7EAFE" strokeWidth="7" strokeLinecap="round" />
        <circle cx="130" cy="25" r="10" fill="#F7C660" stroke="#FFF3D0" strokeWidth="3" />
        <path d="m130 14 2.5 7.5L140 24l-7.5 2.5L130 34l-2.5-7.5L120 24l7.5-2.5L130 14Z" fill="#FFF9E8" />

        {/* Raised waving arm */}
        <path d="M91 171c-11-5-21-15-27-27-4-8-3-16 2-23" stroke="#D8EAFE" strokeWidth="18" strokeLinecap="round" />
        <path d="M66 123c-8 0-13-6-13-13v-12c0-4 3-7 7-7s7 3 7 7v-8c0-4 3-7 7-7s7 3 7 7v5c1-4 4-6 8-5 4 1 6 4 5 8l-2 13c-1 10-9 17-19 17h-7Z" fill="#FFF" stroke="#1769C2" strokeWidth="4" strokeLinejoin="round" />
        <path d="M60 104v-7m14 2v-8m13 13 1-5" stroke="#A9CFF2" strokeWidth="3" strokeLinecap="round" />

        {/* Compact learner-friendly body */}
        <path d="M174 171c12 4 20 14 21 26" stroke="#D8EAFE" strokeWidth="18" strokeLinecap="round" />
        <circle cx="197" cy="201" r="10" fill="#FFF" stroke="#1769C2" strokeWidth="4" />
        <path d="M99 151c6-11 17-17 31-17s25 6 31 17l13 66c2 10-5 19-15 19H101c-10 0-17-9-15-19l13-66Z" fill="#FFF" stroke="#B8D8F5" strokeWidth="5" />
        <path d="M109 236v13c0 6 5 11 11 11h7v-24m15 0v24h7c6 0 11-5 11-11v-13" fill="#E8F3FF" stroke="#1769C2" strokeWidth="5" strokeLinejoin="round" />
        <path d="M108 257h19m15 0h19" stroke="#1769C2" strokeWidth="7" strokeLinecap="round" />

        {/* Chest badge: an open book inside Rafiq's blue emblem */}
        <rect x="106" y="176" width="48" height="42" rx="15" fill="#1769C2" />
        <path d="M130 188c-5-4-12-5-18-3v17c7-2 13-1 18 3 5-4 11-5 18-3v-17c-6-2-13-1-18 3Z" fill="#FFF" />
        <path d="M130 188v17m-12-12c3 0 6 1 8 2m16-2c-3 0-6 1-8 2" stroke="#94BDE8" strokeWidth="2" strokeLinecap="round" />
        <circle cx="153" cy="176" r="5" fill="#F7C660" />

        {/* Soft side modules and face shell */}
        <circle cx="66" cy="96" r="15" fill="#DCEEFF" stroke="#1769C2" strokeWidth="5" />
        <circle cx="194" cy="96" r="15" fill="#DCEEFF" stroke="#1769C2" strokeWidth="5" />
        <circle cx="66" cy="96" r="5" fill="#7DB6EC" />
        <circle cx="194" cy="96" r="5" fill="#7DB6EC" />
        <rect x="65" y="42" width="130" height="115" rx="40" fill="#FFF" stroke="#B8D8F5" strokeWidth="5" />
        <rect x="79" y="58" width="102" height="78" rx="29" fill="#174F8A" />
        <path d="M100 91a9 9 0 1 0 18 0 9 9 0 0 0-18 0Zm25 0a9 9 0 1 0 18 0 9 9 0 0 0-18 0Z" fill="#FFF" />
        <circle cx="110" cy="91" r="3.5" fill="#66C8F4" />
        <circle cx="135" cy="91" r="3.5" fill="#66C8F4" />
        <path d="M108 111c6 7 14 10 22 10s16-3 22-10" stroke="#F7C660" strokeWidth="5" strokeLinecap="round" />
        <path d="M91 69h18" stroke="#6BADE7" strokeWidth="3" strokeLinecap="round" />
      </svg>
    </div>
  );
}

export default RafiqMascot;
