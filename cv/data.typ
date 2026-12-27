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
    role: "Web Developer (Intern)",
    org: "Yari Labs (Yari Flow, Subscription Commerce)",
    date: "Jun 2025 - Jul 2025",
    meta: "Braga, PT (Hybrid)",
    bullets: (
      [Built an embeddable Shopify vendor dashboard in Vue.js and TypeScript inside a team of 5 frontend developers (17 interns total), made to load safely inside external storefronts.],
      [Wrote a lightweight sync layer using diff-based polling to reduce network payloads and keep live views responsive under continuous updates.],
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
      [Contributed features and improvements across open-source campus tools (Pombo, Safira, Atomic) used by 800+ students. Mentored participants at the BugsByte hackathon.],
      [ENEI 2026 Tech Team (Oct 2025 - Apr 2026): Co-built Pearl (Elixir, Phoenix LiveView, PostgreSQL, Docker), the official event platform for 550+ attendees with workshop sign-ups, activity tickets, and mobile views.],
    ),
  ),
  (
    role: "Champion & Co-Organizer of CoderCamp",
    org: "CoderDojo Braga",
    date: "Sep 2024 - Sep 2026",
    meta: "Youth Coding Nonprofit",
    bullets: (
      [Led the association as Champion (equivalent to president) for the 2025-2026 term, coordinating 80+ volunteers across Curriculum, Robotics, and Marketing. Ran 11 regular sessions for 150+ different children, plus joint sessions with gNRation and Oficina de S. José.],
      [Co-organized CoderCamp, a week-long summer camp for 30 kids (ages 10-17) and 50 mentors mixing coding workshops with outdoor activities. Developed and oversaw the camp's educational material while handling scheduling and communication with parents, teams, and partners.],
    ),
  ),
)

// Selectable project catalog
#let project-catalog = (
  "nes-recomp": (
    title: "nes-recomp: Static NES-to-C Recompiler",
    stack: "Rust, C, 6502",
    url: "https://github.com/GuilhermePSF/nes-recomp",
    private: true,
    bullets: (
      [Built an ahead-of-time recompiler that translates NES game binaries (6502 machine code) into native C executables with a lightweight runtime and interpreter fallback.],
      [Implemented full CPU instruction decoding, graphics and audio hardware state, and automated CI tests verified against standard NES accuracy suites.],
    ),
  ),
  "flydata": (
    title: "FlyData: In-Memory Database Engine",
    badge: "20/20",
    stack: "C, SIMD, Multithreading",
    url: "https://github.com/GuilhermePSF/LI3-FlyData",
    bullets: (
      [Built an in-memory query engine in C with an interactive terminal UI for large flight datasets, earning a perfect 20/20 grade.],
      [Accelerated parsing and queries using SIMD vectorization, radix sort, and parallel data loading. Profiled memory usage with Valgrind and chose buffered I/O over memory mapping to keep RAM consumption lower.],
    ),
  ),
  "playp2p": (
    title: "p2p: Peer-to-Peer TCP Tunnel",
    stack: "Go, WebRTC, Ebitengine",
    url: "https://github.com/GuilhermePSF/p2p",
    bullets: (
      [Built a single-binary Go app (CLI and pixel-art desktop UI) that tunnels local TCP traffic directly between machines over encrypted WebRTC channels, with no relay server or VPN.],
      [Implemented multiplexed streaming, encrypted peer discovery (LAN, WebSockets, BitTorrent DHT), and automatic UPnP port forwarding. Verified across Wi-Fi to mobile data in \~2s at 25-28 ms latency (8-13 ms on LAN).],
    ),
  ),
  "oxide-mc": (
    title: "oxide-mc: Toy Minecraft Server",
    stack: "Rust, TCP, Networking",
    url: "https://github.com/GuilhermePSF/oxide-mc",
    bullets: (
      [Built a toy Minecraft 1.12.2 server from scratch in Rust using only the standard library, with zero external dependencies and support for concurrent clients.],
      [Implemented the binary wire protocol, packet framing, connection lifecycle, and integration tests directly over raw TCP sockets.],
    ),
  ),
  "cura": (
    title: "Cura: Real-Time Clinical AI Co-Pilot",
    badge: "Award Winner, Shift APPens",
    stack: "Elixir, Phoenix, TypeScript, AI",
    url: "https://github.com/giganteslilguys/cura",
    bullets: (
      [Co-built an award-winning Shift APPens hackathon app that transcribes live medical consultations and turns them into structured summaries and filled forms in real time.],
      [Built responsive mobile views and scheduling workflows across a 4-person team during the 48-hour hackathon.],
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
    "Systems & Tooling": "Linux, Nix / NixOS, Docker, Git, Make / CMake, Valgrind, Multithreading, SIMD, Profiling",
    "Frameworks & Data": "Phoenix LiveView, PostgreSQL, Node.js, Vue.js, Next.js",
    "Spoken Languages": "Portuguese (Native), English (Fluent, C1 Certified)",
  ),
  "systems-ai": (
    "Languages": "C, C++, Rust, Go, Elixir, TypeScript, JavaScript, Python, SQL, Java",
    "Systems & Tooling": "Linux, Nix / NixOS, Docker, Git, Make / CMake, Valgrind, Multithreading, SIMD, RAG",
    "Frameworks & Data": "Phoenix LiveView, PostgreSQL, Node.js, Vue.js, Next.js",
    "Spoken Languages": "Portuguese (Native), English (Fluent, C1 Certified)",
  ),
)
