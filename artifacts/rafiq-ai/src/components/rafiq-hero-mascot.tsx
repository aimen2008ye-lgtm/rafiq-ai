// artifacts/rafiq-ai/src/components/rafiq-hero-mascot.tsx
// High-Tech Educational Illustration: Friendly, Handsome AI Companion Robot beside the Luminous Book of Knowledge
// Clean, organized textbook content with no clipped text or floating clutter, plus beautiful glowing expressive eyes

export function RafiqHeroMascot({ className = '' }: { className?: string }) {
  return (
    <div
      className={`relative w-full max-w-[450px] aspect-[16/11] flex items-center justify-center select-none ${className}`}
      role="img"
      aria-label="رفيق AI: المساعد الذكي المبتسم لمناهج اليمن بجانب كتاب العلوم والمعرفة"
    >
      <svg
        viewBox="0 0 540 360"
        fill="none"
        xmlns="http://www.w3.org/2000/svg"
        className="w-full h-full drop-shadow-[0_18px_40px_rgba(4,24,56,0.42)] overflow-visible"
      >
        <defs>
          {/* Gradients */}
          <linearGradient id="armorWhite" x1="0%" y1="0%" x2="100%" y2="100%">
            <stop offset="0%" stopColor="#FFFFFF" />
            <stop offset="50%" stopColor="#F3F8FD" />
            <stop offset="100%" stopColor="#D4E4F5" />
          </linearGradient>

          <linearGradient id="titaniumDark" x1="0%" y1="0%" x2="100%" y2="100%">
            <stop offset="0%" stopColor="#133156" />
            <stop offset="60%" stopColor="#0B203B" />
            <stop offset="100%" stopColor="#051224" />
          </linearGradient>

          <linearGradient id="visorObsidian" x1="0%" y1="0%" x2="0%" y2="100%">
            <stop offset="0%" stopColor="#091F3A" />
            <stop offset="50%" stopColor="#051528" />
            <stop offset="100%" stopColor="#020914" />
          </linearGradient>

          <linearGradient id="cyanLaser" x1="0%" y1="0%" x2="100%" y2="0%">
            <stop offset="0%" stopColor="#00E5FF" />
            <stop offset="100%" stopColor="#0284C7" />
          </linearGradient>

          <linearGradient id="goldLuster" x1="0%" y1="0%" x2="100%" y2="100%">
            <stop offset="0%" stopColor="#FDE68A" />
            <stop offset="50%" stopColor="#F59E0B" />
            <stop offset="100%" stopColor="#D97706" />
          </linearGradient>

          {/* Book Gradients */}
          <linearGradient id="bookCoverGrad" x1="0%" y1="0%" x2="100%" y2="100%">
            <stop offset="0%" stopColor="#144983" />
            <stop offset="50%" stopColor="#0B2D56" />
            <stop offset="100%" stopColor="#061932" />
          </linearGradient>

          <linearGradient id="bookPageGlow" x1="0%" y1="0%" x2="0%" y2="100%">
            <stop offset="0%" stopColor="#FFFFFF" />
            <stop offset="85%" stopColor="#F3F8FF" />
            <stop offset="100%" stopColor="#E2EFFF" />
          </linearGradient>

          <linearGradient id="goldEdgeGleam" x1="0%" y1="0%" x2="100%" y2="0%">
            <stop offset="0%" stopColor="#D97706" />
            <stop offset="50%" stopColor="#FBBF24" />
            <stop offset="100%" stopColor="#F59E0B" />
          </linearGradient>

          {/* Holographic Projection Beam */}
          <linearGradient id="holoStream" x1="325" y1="175" x2="235" y2="185" gradientUnits="userSpaceOnUse">
            <stop offset="0%" stopColor="#00E5FF" stopOpacity="0.75" />
            <stop offset="60%" stopColor="#38BDF8" stopOpacity="0.20" />
            <stop offset="100%" stopColor="#00E5FF" stopOpacity="0.0" />
          </linearGradient>

          {/* Radial Ambient Scientific Atmosphere */}
          <radialGradient id="labAura" cx="50%" cy="50%" r="50%">
            <stop offset="0%" stopColor="#00E5FF" stopOpacity="0.25" />
            <stop offset="55%" stopColor="#0284C7" stopOpacity="0.08" />
            <stop offset="100%" stopColor="#00E5FF" stopOpacity="0" />
          </radialGradient>

          {/* Optical Glow Filters */}
          <filter id="neonBlur" x="-30%" y="-30%" width="160%" height="160%">
            <feGaussianBlur stdDeviation="4" result="blur" />
            <feComposite in="SourceGraphic" in2="blur" operator="over" />
          </filter>

          <filter id="eyeGlow" x="-50%" y="-50%" width="200%" height="200%">
            <feGaussianBlur stdDeviation="3.5" result="blur" />
            <feComposite in="SourceGraphic" in2="blur" operator="over" />
          </filter>
        </defs>

        {/* ========================================================= */}
        {/* 1. CLEAN SCIENTIFIC RADAR & AMBIENT BACKGROUND */}
        {/* ========================================================= */}
        <circle cx="270" cy="180" r="165" fill="url(#labAura)" />

        {/* Precision Orbital HUD Ellipses */}
        <ellipse cx="265" cy="195" rx="225" ry="58" stroke="rgba(255,255,255,0.12)" strokeWidth="1.2" strokeDasharray="4 8" />
        <ellipse cx="265" cy="195" rx="195" ry="46" stroke="rgba(0,229,255,0.20)" strokeWidth="1.2" />

        {/* Ground Soft Contact Shadows */}
        <ellipse cx="178" cy="308" rx="105" ry="14" fill="#031122" fillOpacity="0.5" />
        <ellipse cx="400" cy="316" rx="58" ry="12" fill="#031122" fillOpacity="0.55" />

        {/* Holographic Laser Scan Cone connecting Robot stylus to Book */}
        <polygon points="325,172 205,180 255,215 330,188" fill="url(#holoStream)" />

        {/* ========================================================= */}
        {/* 2. THE LUMINOUS 3D OPEN BOOK (كتاب المعرفة والعلوم) */}
        {/* ========================================================= */}
        <g id="luminous-book">
          {/* --- Outer Hardcover Base with Gilded Accent Lines --- */}
          {/* Left Cover Wing */}
          <path
            d="M58 246 L68 268 C112 284, 154 278, 178 294 L178 274 C154 258, 112 264, 58 246 Z"
            fill="url(#bookCoverGrad)"
            stroke="#1D538D"
            strokeWidth="1.5"
          />
          {/* Right Cover Wing */}
          <path
            d="M298 246 L288 268 C244 284, 202 278, 178 294 L178 274 C202 258, 244 264, 298 246 Z"
            fill="url(#bookCoverGrad)"
            stroke="#1D538D"
            strokeWidth="1.5"
          />

          {/* Book Spine End Block */}
          <ellipse cx="178" cy="285" rx="8" ry="11" fill="#092548" stroke="#F59E0B" strokeWidth="1.5" />

          {/* Gilded Golden Edge Thickness Layers */}
          <path
            d="M66 238 C112 254, 154 248, 178 264 L178 274 C154 258, 112 264, 66 248 Z"
            fill="url(#goldEdgeGleam)"
            opacity="0.9"
          />
          <path
            d="M290 238 C244 254, 202 248, 178 264 L178 274 C202 258, 244 264, 290 248 Z"
            fill="url(#goldEdgeGleam)"
            opacity="0.9"
          />

          {/* Stacked Fine Page Rim Strata (Multiple book page leaves) */}
          <path d="M70 232 C114 247, 154 242, 178 258" stroke="#B8D6F2" strokeWidth="2.5" fill="none" />
          <path d="M286 232 C242 247, 202 242, 178 258" stroke="#B8D6F2" strokeWidth="2.5" fill="none" />

          {/* --- MAIN OPEN PAGES: Luminous Ergonomic 3D Surface --- */}
          {/* Left Page (Mathematics) */}
          <path
            d="M178 150 C150 134, 110 132, 62 144 C56 146, 52 152, 52 158 L54 238 C54 244, 59 249, 66 248 C114 238, 152 246, 178 262 Z"
            fill="url(#bookPageGlow)"
            stroke="#9BC4ED"
            strokeWidth="2"
          />

          {/* Right Page (Science & Physics) */}
          <path
            d="M178 150 C206 134, 246 132, 294 144 C300 146, 304 152, 304 158 L302 238 C302 244, 297 249, 290 248 C242 238, 204 246, 178 262 Z"
            fill="url(#bookPageGlow)"
            stroke="#9BC4ED"
            strokeWidth="2"
          />

          {/* Center Glowing Spine Groove */}
          <path d="M178 150 L178 262" stroke="#2563EB" strokeWidth="3" strokeLinecap="round" />
          <path d="M178 150 L178 262" stroke="#00E5FF" strokeWidth="1.2" strokeLinecap="round" filter="url(#eyeGlow)" />

          {/* --- LEFT PAGE CONTENT: Perfectly Aligned Math Inside Page Bounds --- */}
          <g id="left-page-content">
            {/* Header Title inside Left Page */}
            <text x="116" y="162" textAnchor="middle" fill="#1E3A8A" fontSize="8.5" fontFamily="sans-serif" fontWeight="bold">
              الرياضيات والدوال
            </text>

            {/* Coordinate Grid Box (Clean, Well-Padded Inside Margins) */}
            <rect x="76" y="168" width="80" height="48" rx="6" fill="#F0F7FF" stroke="#BAD9F5" strokeWidth="1" />
            <line x1="82" y1="192" x2="150" y2="192" stroke="#94A3B8" strokeWidth="1.2" strokeLinecap="round" />
            <line x1="116" y1="172" x2="116" y2="212" stroke="#94A3B8" strokeWidth="1.2" strokeLinecap="round" />
            
            {/* Plotted Function Curve (Sine / Parabola) */}
            <path
              d="M86 206 C98 206, 106 176, 116 176 C126 176, 134 206, 146 206"
              stroke="#0284C7"
              strokeWidth="2.2"
              fill="none"
              strokeLinecap="round"
            />
            {/* Tangent Vector Point */}
            <circle cx="116" cy="176" r="2.5" fill="#00E5FF" />
            <line x1="106" y1="184" x2="126" y2="172" stroke="#F59E0B" strokeWidth="1.5" strokeLinecap="round" />

            {/* Neatly Aligned Formula at Bottom of Left Page */}
            <text x="116" y="234" textAnchor="middle" fill="#0369A1" fontSize="7.5" fontFamily="monospace" fontWeight="bold">
              f(x) = sin θ  ·  ∫ f(x) dx
            </text>
          </g>

          {/* --- RIGHT PAGE CONTENT: Perfectly Aligned Science, Far From Spine --- */}
          <g id="right-page-content">
            {/* Header Title inside Right Page */}
            <text x="246" y="162" textAnchor="middle" fill="#1E3A8A" fontSize="8.5" fontFamily="sans-serif" fontWeight="bold">
              الفيزياء والكيمياء
            </text>

            {/* Molecular Benzene Ring (Centered in Right Page, Safe Distance from Bookmark) */}
            <polygon
              points="246,170 260,178 260,194 246,202 232,194 232,178"
              fill="#E0F2FE"
              stroke="#0284C7"
              strokeWidth="1.8"
            />
            <circle cx="246" cy="186" r="6" stroke="#38BDF8" strokeWidth="1" fill="none" strokeDasharray="3 3" />
            {/* Branch Bonds */}
            <line x1="260" y1="178" x2="270" y2="172" stroke="#0284C7" strokeWidth="1.8" strokeLinecap="round" />
            <text x="272" y="174" fill="#0369A1" fontSize="7" fontFamily="monospace" fontWeight="bold">OH</text>
            <line x1="232" y1="194" x2="222" y2="200" stroke="#0284C7" strokeWidth="1.8" strokeLinecap="round" />
            <text x="210" y="204" fill="#0369A1" fontSize="7" fontFamily="monospace" fontWeight="bold">CH₃</text>

            {/* Einstein Energy Equation Card (Neatly Centered in Right Page) */}
            <rect x="210" y="214" width="72" height="24" rx="5" fill="#E8F4FD" stroke="#93C5FD" strokeWidth="1.2" />
            <text x="246" y="225" textAnchor="middle" fill="#1E40AF" fontSize="8" fontFamily="monospace" fontWeight="bold">
              E = mc²
            </text>
            <text x="246" y="234" textAnchor="middle" fill="#64748B" fontSize="6.5" fontFamily="monospace">
              Δp · Δx ≥ ℏ/2
            </text>
          </g>

          {/* Elegant Yemeni Golden Bookmark Ribbon down the center spine */}
          <path
            d="M178 150 Q184 210, 192 274 L185 296 L178 280 L171 294 Q176 210, 178 150 Z"
            fill="url(#goldLuster)"
            stroke="#D97706"
            strokeWidth="1.2"
          />
          <circle cx="182" cy="286" r="3" fill="#FDE68A" />
        </g>

        {/* ========================================================= */}
        {/* 3. CLEAN HOLOGRAPHIC ATOM DISPLAY ABOVE BOOK */}
        {/* ========================================================= */}
        <g id="clean-holo-atom" filter="url(#neonBlur)">
          <g transform="translate(178, 92)">
            {/* Glowing Atomic Nucleus */}
            <circle cx="0" cy="0" r="7.5" fill="url(#goldLuster)" />
            <circle cx="0" cy="0" r="3.5" fill="#FFFFFF" />

            {/* Orbital Ring 1 (Horizontal) */}
            <ellipse cx="0" cy="0" rx="36" ry="11" stroke="#00E5FF" strokeWidth="1.5" fill="none" strokeDasharray="5 3" />
            <circle cx="30" cy="-4" r="2.8" fill="#00E5FF" />

            {/* Orbital Ring 2 (Tilted 60 deg) */}
            <g transform="rotate(60)">
              <ellipse cx="0" cy="0" rx="36" ry="11" stroke="#38BDF8" strokeWidth="1.5" fill="none" />
              <circle cx="-28" cy="5" r="2.8" fill="#38BDF8" />
            </g>

            {/* Orbital Ring 3 (Tilted -60 deg) */}
            <g transform="rotate(-60)">
              <ellipse cx="0" cy="0" rx="36" ry="11" stroke="#818CF8" strokeWidth="1.5" fill="none" />
              <circle cx="26" cy="6" r="2.8" fill="#818CF8" />
            </g>
          </g>
        </g>

        {/* ========================================================= */}
        {/* 4. SLEEK ROBOT CHASSIS & LIMBS */}
        {/* ========================================================= */}
        <g id="robot-companion">
          {/* Anti-Gravity Magnetic Levitation Base */}
          <g id="robot-base">
            <ellipse cx="400" cy="272" rx="48" ry="14" fill="#08203E" stroke="#164E87" strokeWidth="2" />
            <ellipse cx="400" cy="276" rx="34" ry="9" fill="#0284C7" stroke="#00E5FF" strokeWidth="1.5" filter="url(#eyeGlow)" />
            <ellipse cx="400" cy="278" rx="20" ry="5" fill="#00E5FF" />
            <ellipse cx="400" cy="279" rx="10" ry="2.5" fill="#FFFFFF" />
          </g>

          {/* Aerodynamic Torso Chassis */}
          <g id="robot-torso">
            {/* Back Titanium Frame */}
            <path
              d="M360 162 C360 152, 440 152, 440 162 L448 248 C448 264, 352 264, 352 248 Z"
              fill="url(#titaniumDark)"
              stroke="#07192F"
              strokeWidth="2"
            />

            {/* Main Composite Laboratory Armor */}
            <path
              d="M362 165 C362 155, 438 155, 438 165 L445 245 C445 258, 355 258, 355 245 Z"
              fill="url(#armorWhite)"
              stroke="#B0D2F4"
              strokeWidth="3"
            />

            {/* Precision Armor Seams & Vent Lines */}
            <path d="M370 178 L400 192 L430 178" stroke="#CBDFF3" strokeWidth="2" fill="none" strokeLinecap="round" />
            <line x1="400" y1="192" x2="400" y2="238" stroke="#CBDFF3" strokeWidth="1.5" />

            {/* Central Quantum Atomic Core in Torso */}
            <g id="robot-core">
              <polygon
                points="400,196 422,208 422,230 400,242 378,230 378,208"
                fill="url(#titaniumDark)"
                stroke="#00E5FF"
                strokeWidth="2"
                filter="url(#eyeGlow)"
              />
              <circle cx="400" cy="219" r="8" fill="url(#cyanLaser)" opacity="0.4" />
              <polygon points="400,211 407,219 400,227 393,219" fill="#00E5FF" />
              <circle cx="400" cy="219" r="2.5" fill="#FFFFFF" />
              {/* Telemetry Status Dots */}
              <circle cx="388" cy="248" r="2" fill="#10B981" />
              <circle cx="396" cy="248" r="2" fill="#00E5FF" />
              <circle cx="404" cy="248" r="2" fill="#F59E0B" />
              <circle cx="412" cy="248" r="2" fill="#3B82F6" />
            </g>
          </g>

          {/* Left Articulated Arm pointing Stylus at Book */}
          <g id="robot-arm-laser">
            <circle cx="352" cy="178" r="10" fill="#08203E" stroke="#38BDF8" strokeWidth="2.2" />
            <circle cx="352" cy="178" r="4" fill="#00E5FF" />

            <path d="M350 180 L318 184" stroke="url(#armorWhite)" strokeWidth="12" strokeLinecap="round" />
            <path d="M350 180 L318 184" stroke="#0E3968" strokeWidth="2" strokeLinecap="round" fill="none" />
            <line x1="344" y1="181" x2="324" y2="183" stroke="#00E5FF" strokeWidth="2" />

            <circle cx="316" cy="184" r="7" fill="#08203E" stroke="#38BDF8" strokeWidth="1.8" />

            <path d="M316 184 L276 178" stroke="url(#armorWhite)" strokeWidth="9" strokeLinecap="round" />
            <path d="M316 184 L276 178" stroke="#0E3968" strokeWidth="2" strokeLinecap="round" fill="none" />

            <circle cx="274" cy="178" r="6.5" fill="#08203E" stroke="#F59E0B" strokeWidth="1.8" />
            <path d="M272 178 L248 168" stroke="#0A2A4E" strokeWidth="4.5" strokeLinecap="round" />
            <path d="M248 168 L240 165" stroke="url(#goldLuster)" strokeWidth="3" strokeLinecap="round" />
            <circle cx="238" cy="164" r="3.5" fill="#00E5FF" filter="url(#neonBlur)" />
            <circle cx="238" cy="164" r="1.8" fill="#FFFFFF" />
          </g>

          {/* Right Arm: Ergonomic welcoming pose */}
          <g id="robot-arm-right">
            <circle cx="448" cy="178" r="10" fill="#08203E" stroke="#38BDF8" strokeWidth="2.2" />
            <circle cx="448" cy="178" r="4" fill="#00E5FF" />
            <path d="M446 180 C468 186, 484 174, 488 152" stroke="url(#armorWhite)" strokeWidth="11" strokeLinecap="round" />
            <path d="M446 180 C468 186, 484 174, 488 152" stroke="#0E3968" strokeWidth="2" strokeLinecap="round" fill="none" />
            <circle cx="488" cy="150" r="7" fill="#08203E" stroke="#38BDF8" strokeWidth="1.8" />
            <path d="M488 150 L494 142" stroke="url(#goldLuster)" strokeWidth="2.5" strokeLinecap="round" />
            <circle cx="495" cy="141" r="2" fill="#00E5FF" />
          </g>

          {/* Aerodynamic Collar Pivot */}
          <path d="M378 156 L422 156 L418 164 L382 164 Z" fill="#0B233F" stroke="#38BDF8" strokeWidth="1.5" />

          {/* ========================================================= */}
          {/* 5. ROBOT HEAD WITH CHARMING, BEAUTIFUL GLOWING EYES */}
          {/* (عيون مضيئة جذابة وأنيقة وودودة نفس أول تصميم أحبه المستخدم) */}
          {/* ========================================================= */}
          <g id="robot-head">
            {/* Sleek Aerodynamic Helmet Shell */}
            <path
              d="M352 90 C352 72, 448 72, 448 90 L442 152 C442 160, 358 160, 358 152 Z"
              fill="url(#armorWhite)"
              stroke="#B3D3F2"
              strokeWidth="3.2"
            />

            {/* Top Telemetry Antenna Probe with Gold Contact Tips */}
            <path d="M400 72 L400 50" stroke="#0B2B4E" strokeWidth="3.5" strokeLinecap="round" />
            <path d="M400 50 L400 44" stroke="url(#goldLuster)" strokeWidth="2.5" strokeLinecap="round" />
            <circle cx="400" cy="43" r="3.5" fill="#00E5FF" filter="url(#eyeGlow)" />
            <circle cx="400" cy="43" r="1.5" fill="#FFFFFF" />

            {/* Lateral Cyber Audio Ear Pods */}
            <rect x="345" y="102" width="9" height="34" rx="4.5" fill="#08203E" stroke="#00E5FF" strokeWidth="1.5" />
            <circle cx="349.5" cy="119" r="2.5" fill="#F59E0B" />
            <rect x="446" y="102" width="9" height="34" rx="4.5" fill="#08203E" stroke="#00E5FF" strokeWidth="1.5" />
            <circle cx="450.5" cy="119" r="2.5" fill="#F59E0B" />

            {/* Panoramic Obsidian Visor Screen */}
            <rect
              x="360"
              y="92"
              width="80"
              height="54"
              rx="16"
              fill="url(#visorObsidian)"
              stroke="#134173"
              strokeWidth="1.8"
            />

            {/* --- BEAUTIFUL, CHARMING GLOWING CYAN EYES & FRIENDLY SMILE --- */}
            <g id="beautiful-glowing-eyes" filter="url(#eyeGlow)">
              {/* Left Eye: Luminous Glowing Oval with Dual Sparkle Reflections */}
              <g id="left-eye">
                {/* Glowing Outer Cyan Iris */}
                <ellipse cx="380" cy="116" rx="9" ry="11" fill="#00E5FF" />
                {/* Inner Vibrant Sky Blue Core */}
                <ellipse cx="380" cy="116" rx="6.5" ry="8.5" fill="#38BDF8" />
                {/* Main Sparkle Reflection */}
                <circle cx="382.5" cy="113" r="3" fill="#FFFFFF" />
                {/* Secondary Catchlight Sparkle */}
                <circle cx="377" cy="119" r="1.5" fill="#FFFFFF" opacity="0.9" />
              </g>

              {/* Right Eye: Symmetrical Luminous Glowing Oval with Sparkles */}
              <g id="right-eye">
                {/* Glowing Outer Cyan Iris */}
                <ellipse cx="420" cy="116" rx="9" ry="11" fill="#00E5FF" />
                {/* Inner Vibrant Sky Blue Core */}
                <ellipse cx="420" cy="116" rx="6.5" ry="8.5" fill="#38BDF8" />
                {/* Main Sparkle Reflection */}
                <circle cx="422.5" cy="113" r="3" fill="#FFFFFF" />
                {/* Secondary Catchlight Sparkle */}
                <circle cx="417" cy="119" r="1.5" fill="#FFFFFF" opacity="0.9" />
              </g>

              {/* Friendly, Gentle Smiling Mouth Curve (حركة ابتسامة لطيفة وودودة بدلاً من التعرج) */}
              <path
                d="M391 135 Q400 143, 409 135"
                stroke="#00E5FF"
                strokeWidth="2.8"
                strokeLinecap="round"
                fill="none"
              />

              {/* Soft Ambient Cheek Glow Dots */}
              <circle cx="368" cy="126" r="2.5" fill="#00E5FF" opacity="0.6" />
              <circle cx="432" cy="126" r="2.5" fill="#00E5FF" opacity="0.6" />
            </g>

            {/* Forehead Golden Sensor Diode */}
            <circle cx="400" cy="83" r="2.5" fill="#F59E0B" />
          </g>
        </g>
      </svg>
    </div>
  );
}

export default RafiqHeroMascot;
