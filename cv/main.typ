#import "template.typ": *
#import "data.typ": *

// --- BUILD CONFIGURATION ---
// Select a preset via CLI or here:
//   typst compile --font-path cv/fonts cv/main.typ cv.pdf
//   typst compile --font-path cv/fonts --input target=systems-ai cv/main.typ cv-ai.pdf
//
// Available presets: "systems", "systems-ai", "networking", "general"
#let target = sys.inputs.at("target", default: "systems")

// Optional: override preset with any exact list of IDs from `project-catalog` in data.typ,
// e.g. ("nes-recomp", "flydata", "cura")
#let project-override = none

#let active-project-ids = if project-override != none {
  project-override
} else {
  project-presets.at(target)
}

#let active-skills = skills-presets.at(target, default: skills-presets.at("systems"))

// --- DOCUMENT ---
#show: setup-page

#cv-header(profile)

#v(1fr)
#block(width: 100%, breakable: false)[
  == Experience
  #for (i, item) in experience.enumerate() {
    experience-entry(item)
    if i < experience.len() - 1 { v(0.2em) }
  }
]

#v(1fr)
#block(width: 100%, breakable: false)[
  == Leadership & Open Source
  #for (i, item) in leadership.enumerate() {
    experience-entry(item)
    if i < leadership.len() - 1 { v(0.2em) }
  }
]

#v(1fr)
#block(width: 100%, breakable: false)[
  == Projects
  #for (i, id) in active-project-ids.enumerate() {
    project-entry(project-catalog.at(id))
    if i < active-project-ids.len() - 1 { v(0.15em) }
  }
]

#v(1fr)
#block(width: 100%, breakable: false)[
  == Education
  #for item in education {
    education-entry(item)
  }
]

#v(1fr)
#block(width: 100%, breakable: false)[
  == Skills
  #skills-block(active-skills)
]
