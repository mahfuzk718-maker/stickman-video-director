# Agent instructions — American Family Story Studio

This repository layers a family-story production workflow on top of the upstream
`kaomei/stickman-video-director` Skill. Read the installed Skill's `SKILL.md` and
the selected Code Engine B2 references before producing anything. Do not invent
runtime commands or output paths; inspect the actual installed Skill files.

## Project defaults
- Engine: Code Engine B
- Style: B2 Colorful Hand-Drawn
- Audience: US adults, general English-speaking audience
- Language: natural American English
- Canvas: 16:9 landscape, target 1920x1080
- Target duration: 10–15 minutes unless the user specifies otherwise
- Workflow: approval gates are mandatory

## Mandatory approval gates
1. First deliver research notes (when factual), angle, complete script, narration estimate,
   scene list, character IDs, audio plan, and asset plan. STOP and ask for approval.
2. After script approval, create ONLY the opening 20-second preview with audio and captions.
   STOP and ask for preview approval.
3. Only after explicit preview approval may full production begin.
4. Never interpret silence as approval. Never spend paid image/TTS credits on full production
   before approval.
5. If rejected, revise only the rejected section and preserve approved material.

## Character continuity
Use `studio/characters/*.json` as the source of truth. Keep each character's age,
face, hair, body proportions, signature colors, and default outfit stable.
Do not label generated reference sheets as production-ready cutouts until individual
transparent assets have been generated, inspected, and approved.

## Editorial standards
- Do not present fictional composite stories as real documented cases.
- Verify factual claims and maintain a source list for documentary-style episodes.
- Use original narration and scene compositions; do not copy another channel's script,
  artwork, or exact presentation.
- Use properly licensed music, sound effects, images, and voices.
- Captions must match narration.
