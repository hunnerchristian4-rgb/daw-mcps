# Adding a DAW (turning 🟡 into ✅)

Pick REAPER or Bitwig first — both have real scripting APIs with
observers, so readback (the hard part) is actually possible.

## Checklist

1. **Name the surface.** Which channel in `docs/ARCHITECTURE.md`?
   If the DAW needs an in-DAW script (REAPER/Bitwig/FL/Cubase/
   Ableton), design the IPC: localhost socket or file queue between
   the in-DAW script and the stdio MCP process. Authenticate it if
   it listens on a socket.
2. **Read before write.** First tools: `health`, `list_tracks`,
   transport state, mixer state. No writes until reads are verified
   against the DAW UI.
3. **Honest contract.** Every write returns
   `confirmed | uncertain | failed` (see `docs/ARCHITECTURE.md`).
   Destructive ops require explicit targets or refuse.
4. **Undo points.** Where the DAW supports it, create an undo point
   per agent edit and say so in the result.
5. **Listening.** Bounce a range/stems to a file; return path +
   measurements. Test whether your client actually forwards audio.
6. **Configs.** Update every `configs/<client>/` template and the
   DAW's README; keep the stub entry until the real server replaces
   it, then remove the stub for that DAW.
7. **Status.** Update `docs/STATUS.md` and the root README table
   with: DAW version verified, OS, date, and known limits.
8. **Validate.** Run `python3 scripts/validate.py` — it checks JSON
   configs parse and scans for secrets/personal paths.
9. **No vendoring without license + attribution.** If you build on
   an upstream project, keep its license and credit it in
   `docs/ATTRIBUTION.md`.

## Definition of done

A stranger can clone, run `./install.sh --client <theirs> --daw
<yours>`, follow your DAW README, and get a confirmed read + one
confirmed small write on a duplicate project — or a clear error
explaining which permission/version is missing.
