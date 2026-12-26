window.__SITE_DATA__ = {
  "name": "guilherme ferreira",
  "location": "BRAGA, PT",
  "bio": "SWE Student @ UMinho <br> C, Rust, Go. Into systems, graphics, and tooling <br> Social & Partnerships Director @ CeSIUM <br> Former Champion @ CoderDojo Braga",
  "contact": "guilhermepsf23@gmail.com",
  "image": "bwPixelKarp.webp",
  "links": [
    {
      "name": "github",
      "url": "https://github.com/GuilhermePSF"
    },
    {
      "name": "linkedin",
      "url": "https://linkedin.com/in/guilhermepsf"
    },
    {
      "name": "dotfiles (nixos)",
      "url": "https://github.com/GuilhermePSF/.files"
    }
  ],
  "education": [
    {
      "degree": "Bachelor in Software Engineering",
      "institution": "University of Minho",
      "date": "2024 - Present (Expected 2027)",
      "location": "Braga, Portugal",
      "desc": ""
    }
  ],
  "skills": {
    "core": [
      "C/C++",
      "Rust",
      "Go",
      "Linux",
      "NixOS",
      "SSE SIMD",
      "pthreads",
      "Elixir"
    ],
    "languages": [
      "C",
      "C++",
      "Rust",
      "Go",
      "Elixir",
      "TypeScript",
      "JavaScript",
      "Python",
      "SQL",
      "Java"
    ],
    "systems": [
      "Linux",
      "NixOS",
      "Docker",
      "Git",
      "Make / CMake",
      "Valgrind / Massif",
      "POSIX Threads",
      "SSE SIMD",
      "Profiling"
    ],
    "frameworks": [
      "Phoenix LiveView",
      "PostgreSQL",
      "Node.js",
      "Vue.js",
      "Next.js",
      "RAG"
    ]
  },
  "experience": [
    {
      "title": "Director of Social & Partnerships / Tech Contributor",
      "company": "CeSIUM & SEI 2027",
      "date": "Feb 2025 - Present",
      "featured": true,
      "desc": "Promoted from Tech Collaborator (Feb - Sep 2025) to Co-Director (Oct 2025 - Oct 2026) and Director (Oct 2026 - Present) for an 800+ student community. Also on the SEI 2027 Sponsors Team (800+ participants). Contributed to campus OSS (Pombo / Atlas & Astra, Safira, Atomic) and mentored at BugsByte.",
      "stack": "Elixir, Phoenix LiveView, Next.js, PostgreSQL, Docker"
    },
    {
      "title": "Champion & CoderCamp Co-Organizer",
      "company": "CoderDojo Braga",
      "date": "Sep 2024 - Sep 2026",
      "featured": true,
      "desc": "Led the association as Champion (equivalent to president) for the 2025-2026 term, coordinating 80+ volunteers across 11 regular sessions for 150+ children, plus joint sessions with gNRation and Oficina de S. Jos\u00e9. Co-organized CoderCamp, a week-long summer camp for 30 participants and 50 mentors."
    },
    {
      "title": "Technology Team (Pearl)",
      "company": "ENEI 2026",
      "date": "Oct 2025 - Apr 2026",
      "featured": false,
      "desc": "Co-built the official ENEI event platform for 550+ attendees with workshop sign-ups, activity tickets, and mobile views.",
      "stack": "Elixir, Phoenix LiveView, PostgreSQL, Docker"
    },
    {
      "title": "Frontend Web Developer (Intern)",
      "company": "Yari Labs (Yari Flow)",
      "date": "Jun 2025 - Jul 2025",
      "featured": true,
      "desc": "Built an embeddable Shopify vendor dashboard in a team of 5 frontend developers (17 interns total). Wrote a diff-based polling sync layer to cut payloads and kept the UI responsive with lazy loading and Pinia state.",
      "stack": "Vue.js, TypeScript, Pinia"
    }
  ],
  "projects": [
    {
      "name": "nes-recomp",
      "tagline": "Ahead-of-Time Static NES-to-C Recompiler",
      "category": "systems",
      "featured": true,
      "highlight": "6502 to IR to C",
      "url": "https://github.com/GuilhermePSF/nes-recomp",
      "desc": "Static recompiler translating iNES/NROM 6502 ROMs through a custom IR into native C via $CC with a small runtime shim and interpreter fallback. Covers official and unofficial opcodes, CPU/PPU/APU state, DMA bookkeeping, and CI checks against nestest.nes golden logs.",
      "stack": "Rust, C, 6502"
    },
    {
      "name": "FlyData",
      "tagline": "In-Memory Database Engine",
      "category": "systems",
      "featured": true,
      "highlight": "20/20 Grade, SIMD",
      "url": "https://github.com/GuilhermePSF/LI3-FlyData",
      "desc": "In-memory query engine in C with an ncurses terminal UI for large flight datasets (LI3), graded 20/20 in both phases. Uses SSE SIMD validation, byte-level radix sort, and two-phase pthreads loading. Profiled with Valgrind/Massif and chose buffered I/O over mmap to keep RAM usage lower.",
      "stack": "C, SSE SIMD, pthreads, GLib"
    },
    {
      "name": "p2p",
      "tagline": "TCP-over-WebRTC Tunnel Bridge",
      "category": "systems",
      "featured": true,
      "highlight": "25-28 ms RTT, No Relay",
      "url": "https://github.com/GuilhermePSF/p2p",
      "desc": "Pure-Go (CGO_ENABLED=0) peer-to-peer TCP tunnel with CLI and Ebitengine pixel-art GUI in a single binary. Uses per-stream WebRTC DataChannel multiplexing (DTLS/SCTP), TCP_NODELAY, sync.Pool buffers, AES-256-GCM signaling (LAN, WSS, DHT), ICEUDPMux, parallel UPnP IGD mapping with candidate prioritization, and STUN/TURN fallback. Verified across home Wi-Fi to CGNAT mobile data in ~2s at 25-28 ms RTT with no relay (8-13 ms on LAN), gated by golangci-lint, deadcode, and govulncheck CI.",
      "stack": "Go, WebRTC, DTLS/SCTP, Ebitengine"
    },
    {
      "name": "oxide-mc",
      "tagline": "Zero-Dependency Minecraft 1.12.2 Server",
      "category": "systems",
      "featured": true,
      "highlight": "Pure Rust std",
      "url": "https://github.com/GuilhermePSF/oxide-mc",
      "desc": "Minecraft 1.12.2 (Protocol #340) server built strictly on Rust std with zero external crates. Includes a binary wire codec (VarInt/VarLong, Big-Endian framing), connection state machine, dual-stack IPv4/IPv6 sockets, atomic entity IDs, and voxel chunk types.",
      "stack": "Rust, std::net, TCP"
    },
    {
      "name": "Cura",
      "tagline": "Real-Time Clinical AI Co-Pilot",
      "category": "distributed",
      "featured": true,
      "highlight": "Award Winner, Shift APPens",
      "url": "https://github.com/giganteslilguys/cura",
      "desc": "Award-winning Shift APPens hackathon app that transcribes live medical consultations with Whisper and ElevenLabs through Phoenix LiveView and TypeScript, using Gemini 2.5 Flash and RAG for summaries and form fill-in.",
      "stack": "TypeScript, Elixir, Phoenix LiveView, Whisper, Gemini, RAG"
    },
    {
      "name": "Pearl",
      "tagline": "Official ENEI 2026 Event Platform",
      "category": "distributed",
      "featured": false,
      "highlight": "550+ Attendees",
      "url": "https://github.com/cesium/pearl",
      "desc": "Official ENEI event platform for 550+ attendees. Built workshop sign-ups, activity tickets, and responsive mobile views for live event traffic.",
      "stack": "Elixir, Phoenix LiveView, PostgreSQL, Docker"
    },
    {
      "name": "LiveVue Core & Tooling",
      "tagline": "Elixir LiveView + Vue Highlighting",
      "category": "tooling",
      "featured": false,
      "highlight": "Developer Tooling",
      "url": "https://github.com/GuilhermePSF/live-vue-sigil-highlighting",
      "desc": "Contributed to the live_vue library and wrote a VS Code extension for sigil syntax highlighting.",
      "stack": "Elixir, TypeScript, Vue.js, VS Code"
    },
    {
      "name": "CeSIUM OSS Ecosystem",
      "tagline": "Open-Source Campus Tools",
      "category": "tooling",
      "featured": false,
      "highlight": "800+ Students",
      "url": "https://github.com/cesium",
      "desc": "Contributed to campus tools for UMinho students (Pombo / Atlas & Astra, Safira, Atomic): RFC 5545 .ics export, CORS setup, i18n preferences, and Tailwind v4 migration.",
      "stack": "Next.js, TypeScript, Elixir, Docker"
    }
  ],
  "currently": [
    "polishing nes-recomp (6502 static recompiler) and p2p (Go WebRTC tunnel)",
    "learning modern OpenGL, shaders, and graphics basics",
    "daily-driving NixOS (with an open nixpkgs PR)",
    "digging into custom network protocols, compilers, and low-level performance"
  ],
  "goals": [
    "Publish and maintain more open-source systems projects",
    "Explore custom network protocols and cryptography",
    "Build deeper graphics and game engine tools in C, C++, and Rust",
    "Write more functional code alongside systems work"
  ]
};
