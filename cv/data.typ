// Modular CV content source (US English)
// Edit facts here once; toggle which projects appear in cv/main.typ.

#let profile = (
  name: "Guilherme Ferreira",
  location: "Braga, PT",
  phone: "+351 936 525 419",
  email: "guilhermepsf23@gmail.com",
  linkedin-url: "https://www.linkedin.com/in/guilhermepsf/",
  linkedin-label: "linkedin.com/in/guilhermepsf",
  github-url: "https://github.com/GuilhermePSF",
  github-label: "github.com/GuilhermePSF",
  portfolio-url: "https://guilhermepsf.github.io/",
  portfolio-label: "guilhermepsf.github.io",
)

#let education = (
  (
    degree: "Bachelor in Software Engineering",
    institution: "University of Minho",
    date: "2024 - Present (Expected 2027)",
  ),
)

// Paid / industry experience
#let experience = (
  (
    role: "Frontend Web Developer (Intern)",
    org: "Yari Labs (Yari Flow, Subscription Commerce)",
    date: "Jun 2025 - Jul 2025",
    meta: "Braga, PT (Hybrid)",
    bullets: (
      [Built an embeddable Shopify vendor dashboard in Vue.js and TypeScript inside a team of 5 frontend developers (17 interns total), made to load safely inside external storefronts.],
      [Wrote a lightweight sync layer using diff-based polling against backend services to cut payload size, and kept the UI responsive with lazy loading and granular Pinia state.],
    ),
  ),
)

// Leadership, open source, and community roles (reverse-chronological)
#let leadership = (
  (
    role: "Director of Social & Partnerships / Tech Contributor",
    org: "CeSIUM (UMinho Software Engineering Nucleus)",
    date: "Feb 2025 - Present",
    meta: "800+ Student Community",
    bullets: (
      [Promoted from Tech Collaborator (Feb - Sep 2025) to Co-Director (Oct 2025 - Oct 2026) and Director (Oct 2026 - Present). Lead a team of 3 running events and company partnerships, and joined the SEI 2027 Sponsors Team (Oct 2026 - Present, 800+ participants).],
      [Contributed to open-source campus tools (Pombo / Atlas & Astra, Safira, Atomic): RFC 5545 `.ics` calendar export, CORS setup, i18n preferences, and Tailwind v4 migration. Mentored participants at BugsByte.],
      [ENEI 2026 Tech Team (Oct 2025 - Apr 2026): Co-built Pearl (Elixir, Phoenix LiveView, PostgreSQL, Docker), the official event platform for 550+ attendees with workshop sign-ups, activity tickets, and mobile views.],
    ),
  ),
  (
    role: "Champion & Co-Organizer of CoderCamp",
    org: "CoderDojo Braga",
    date: "Sep 2024 - Sep 2026",
    meta: "Youth Coding Nonprofit",
    bullets: (
      [Led the association as Champion (equivalent to president) for the 2025-2026 term, coordinating 80+ volunteers across Curriculum, Robotics, and Marketing. Ran 11 regular sessions for 150+ children, plus joint sessions with gNRation and Oficina de S. José.],
      [Co-organized CoderCamp, a week-long summer camp for 30 kids (ages 10-17) and 50 mentors mixing coding workshops with outdoor activities. Handled scheduling and communication with parents, teams, and partners.],
    ),
  ),
)

// Selectable project catalog
#let project-catalog = (
  "nes-recomp": (
    title: "nes-recomp: Static NES-to-C Recompiler",
    stack: "Rust, C, 6502",
    url: "https://github.com/GuilhermePSF/nes-recomp",
    bullets: (
      [Built an ahead-of-time recompiler that translates iNES/NROM 6502 ROMs through a custom IR into C, then compiles native binaries via `$CC` with a small runtime shim and interpreter fallback.],
      [Implemented official and unofficial 6502 opcodes, CPU/PPU/APU state, DMA bookkeeping, and CI tests against per-opcode fixtures and `nestest.nes` golden logs.],
    ),
  ),
  "flydata": (
    title: "FlyData: In-Memory Database Engine",
    badge: "20/20",
    stack: "C, SSE SIMD, pthreads, GLib",
    url: "https://github.com/GuilhermePSF/LI3-FlyData",
    bullets: (
      [Built an in-memory query engine in C with an ncurses terminal UI for large flight datasets (LI3), graded 20/20 in both phases.],
      [Sped up parsing and queries with SSE SIMD validation (`_mm_loadu_si128`), byte-level radix sort, and two-phase pthreads loading. Profiled with Valgrind/Massif and chose buffered I/O over `mmap` to keep RAM usage lower.],
    ),
  ),
  "playp2p": (
    title: "p2p: TCP-over-WebRTC Tunnel",
    stack: "Go, WebRTC, DTLS/SCTP, Ebitengine",
    url: "https://github.com/GuilhermePSF/p2p",
    bullets: (
      [Built a pure-Go (`CGO_ENABLED=0`) TCP tunnel with CLI and Ebitengine GUI, forwarding local TCP over DTLS/SCTP DataChannels with per-stream multiplexing, `TCP_NODELAY`, `sync.Pool` buffers, and AES-256-GCM signaling (LAN, WSS, DHT).],
      [Added `ICEUDPMux`, parallel UPnP IGD mapping with candidate prioritization, and STUN/TURN fallback. Verified across Wi-Fi to CGNAT mobile data in \~2s at 25-28 ms RTT with no relay (8-13 ms LAN).],
    ),
  ),
  "oxide-mc": (
    title: "oxide-mc: Zero-Dependency Minecraft Server",
    stack: "Rust, std::net, TCP",
    url: "https://github.com/GuilhermePSF/oxide-mc",
    bullets: (
      [Wrote a Minecraft 1.12.2 (Protocol \#340) server using only Rust `std` (no `tokio`, `serde`, or `byteorder`) with dual-stack IPv4/IPv6 sockets and one thread per client.],
      [Implemented the binary wire codec (`VarInt`/`VarLong`, Big-Endian framing), connection state machine (Handshake, Status, Login, Play), atomic entity IDs (`AtomicI32`), and voxel chunk types.],
    ),
  ),
  "cura": (
    title: "Cura: Real-Time Clinical AI Co-Pilot",
    badge: "Award Winner, Shift APPens",
    stack: "Elixir, LiveView, TS, Whisper, RAG",
    url: "https://github.com/giganteslilguys/cura",
    bullets: (
      [Co-built an award-winning Shift APPens hackathon app that transcribes live medical consultations (Whisper, ElevenLabs) through Phoenix LiveView and TypeScript into Gemini 2.5 Flash and RAG for summaries and form fill-in.],
      [Handled mobile and meeting-room UI fixes, calendar scheduling views, and demo prep in a 4-person team.],
    ),
  ),
)

// Named presets for one-line role targeting in cv/main.typ
#let project-presets = (
  "systems": ("nes-recomp", "flydata", "playp2p", "oxide-mc"),
  "systems-ai": ("nes-recomp", "flydata", "playp2p", "cura"),
  "networking": ("playp2p", "oxide-mc", "flydata", "nes-recomp"),
  "general": ("flydata", "nes-recomp", "cura", "playp2p"),
)

#let skills-presets = (
  "systems": (
    "Languages": "C, C++, Rust, Go, Elixir, TypeScript, JavaScript, Python, SQL, Java",
    "Systems & Tooling": "Linux, Nix / NixOS, Docker, Git, Make / CMake, Valgrind / Massif, POSIX Threads, SSE SIMD, Profiling",
    "Frameworks & Data": "Phoenix LiveView, PostgreSQL, Node.js, Vue.js, Next.js",
    "Spoken Languages": "Portuguese (Native), English (Fluent, C1 Certified)",
  ),
  "systems-ai": (
    "Languages": "C, C++, Rust, Go, Elixir, TypeScript, JavaScript, Python, SQL, Java",
    "Systems & Tooling": "Linux, Nix / NixOS, Docker, Git, Make / CMake, Valgrind / Massif, POSIX Threads, SSE SIMD, RAG",
    "Frameworks & Data": "Phoenix LiveView, PostgreSQL, Node.js, Vue.js, Next.js",
    "Spoken Languages": "Portuguese (Native), English (Fluent, C1 Certified)",
  ),
)
