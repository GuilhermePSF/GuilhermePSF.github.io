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
      "desc": "Promoted from Tech Collaborator (Feb - Sep 2025) to Co-Director (Oct 2025 - Oct 2026) and Director (Oct 2026 - Present) for an 800+ student community. Also on the SEI 2027 Sponsors Team (800+ participants). Contributed to open-source campus tools (Pombo, Safira, Atomic) and mentored at BugsByte.",
      "stack": "Elixir, Phoenix LiveView, Next.js, PostgreSQL, Docker"
    },
    {
      "title": "Champion & CoderCamp Co-Organizer",
      "company": "CoderDojo Braga",
      "date": "Sep 2024 - Sep 2026",
      "featured": true,
      "desc": "Led the association as Champion (equivalent to president) for the 2025-2026 term, coordinating 80+ volunteers across 11 regular sessions for 150+ different children, plus joint sessions with gNRation and Oficina de S. Jos\u00e9. Co-organized CoderCamp, a week-long summer camp for 30 participants and 50 mentors, developing and overseeing its educational material."
    },
    {
      "title": "Technology Team (Pearl)",
      "company": "ENEI 2026",
      "date": "Oct 2025 - Apr 2026",
      "featured": true,
      "desc": "Co-built Pearl, the official platform for Portugal's National Meeting of Informatics Students (550+ attendees), with workshop sign-ups, activity tickets, and mobile views.",
      "stack": "Elixir, Phoenix LiveView, PostgreSQL, Docker"
    },
    {
      "title": "Web Developer (Intern)",
      "company": "Yari Labs (Yari Flow)",
      "date": "Jun 2025 - Jul 2025",
      "featured": true,
      "desc": "Built an embeddable Shopify vendor dashboard in Vue.js and TypeScript inside a team of 5 frontend developers (17 interns total), with a diff-based polling sync layer to reduce payloads and keep live views responsive.",
      "stack": "Vue.js, TypeScript"
    }
  ],
  "projects": [
    {
      "name": "nes-recomp",
      "tagline": "Static NES-to-C Recompiler",
      "category": "systems",
      "featured": true,
      "private": true,
      "highlight": "6502 to Native C",
      "url": "https://github.com/GuilhermePSF/nes-recomp",
      "desc": "Ahead-of-time recompiler that translates NES game binaries (6502 machine code) into native C executables with a lightweight runtime and interpreter fallback. Includes full CPU instruction decoding, graphics and audio hardware state, and automated CI checks against standard NES accuracy suites.",
      "stack": "Rust, C, 6502"
    },
    {
      "name": "FlyData",
      "tagline": "In-Memory Database Engine",
      "category": "systems",
      "featured": true,
      "highlight": "20/20 Grade, SIMD",
      "url": "https://github.com/GuilhermePSF/LI3-FlyData",
      "desc": "In-memory query engine in C with an interactive terminal UI for large flight datasets, earning a perfect 20/20 grade. Accelerated with SIMD vectorization, radix sort, and parallel data loading, and profiled with Valgrind to choose buffered I/O over memory mapping for lower RAM usage.",
      "stack": "C, SIMD, Multithreading"
    },
    {
      "name": "p2p",
      "tagline": "Peer-to-Peer TCP Tunnel",
      "category": "systems",
      "featured": true,
      "highlight": "25-28 ms Latency, No Relay",
      "url": "https://github.com/GuilhermePSF/p2p",
      "desc": "Single-binary Go app (CLI and pixel-art desktop UI) that tunnels local TCP traffic directly between machines over encrypted WebRTC channels, with no relay server or VPN. Uses multiplexed streaming, encrypted peer discovery (LAN, WebSockets, BitTorrent DHT), and automatic UPnP port forwarding. Verified across Wi-Fi to mobile data in ~2s at 25-28 ms latency (8-13 ms on LAN).",
      "stack": "Go, WebRTC, Ebitengine"
    },
    {
      "name": "oxide-mc",
      "tagline": "Toy Minecraft Server",
      "category": "systems",
      "featured": true,
      "highlight": "Pure Rust std",
      "url": "https://github.com/GuilhermePSF/oxide-mc",
      "desc": "Toy Minecraft 1.12.2 server built from scratch in Rust using only the standard library, with zero external dependencies and support for concurrent clients. Implements the binary wire protocol, packet framing, connection lifecycle, and integration tests over raw TCP sockets.",
      "stack": "Rust, TCP, Networking"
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
      "desc": "Contributed features and improvements across open-source campus tools (Pombo, Safira, Atomic) used by 800+ students.",
      "stack": "Next.js, TypeScript, Elixir, Docker"
    }
  ],
  "currently": [
    "polishing nes-recomp (6502 static recompiler) and learning more about emulation and recompilation",
    "making small games and messing with rendering pipelines",
    "learning modern OpenGL, GLSL shaders, and computer graphics math",
    "daily-driving NixOS (with an open nixpkgs PR)"
  ],
  "goals": [
    "Finish a small playable game or 2D/3D engine from scratch",
    "Go deeper into graphics programming (shaders, rasterizers, maybe Vulkan or wgpu)",
    "Write a low-level tool that is genuinely useful to non-technical people",
    "Write more functional code alongside systems work",
    "Keep digging into emulators, compilers, and low-level tooling"
  ]
};
