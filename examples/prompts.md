# Example prompts

Ordered by risk. Start at the top on a duplicate project.

## 1. Health + read-only (any working server)

- "Run the DAW health check. Tell me exactly which channels are ready
  and what permission is missing, if any."
- "List my tracks with mute/solo/arm state. Don't change anything."
- "What tempo and time signature is this project, and where is the
  playhead?"

## 2. Listening check (audio-capable clients only)

- "Bounce bars 1–4 and tell me whether you actually received audio.
  If you can't hear it, say so and give me measurements instead."
- "Listen to the chorus. Why might the vocal be getting lost?
  Propose changes, wait for my approval."

## 3. One small confirmed change

- "Mute the guide track, then read back its state to confirm."
- "Set the bass track to -6 dB and confirm the readback value."
- "Try that compressor setting, bounce before/after, and let me
  compare. Undo if I say so."

## 4. Bigger jobs (approval-gated)

- "Export stems for the chorus over the same bar range and report
  alignment/isolation checks."
- "Rename tracks to match this list. Show me the mapping first;
  refuse any name you can't match unambiguously."
- "Balance these stems from measurements: report LUFS/peak per stem
  before moving any fader."

## Roadmap DAWs (stub)

- "Call daw_status and tell me honestly what this integration can
  and cannot do yet." — The correct answer is "template + roadmap."
