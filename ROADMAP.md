# Roadmap

Order of work, not dates. Each step ships something usable by itself.

1. **Skeleton** (done): repo, rules, CI gates for code quality and exe size.
2. **See the drives:** list drives with size, free space and speed tier (NVMe, SATA SSD, HDD).
3. **Basic cleanup:** scanning through `czkawka_core`; always show what would be removed before
   removing anything.
4. **Placement report, read-only:** what sits on a fast drive that doesn't need it, and what
   sits on a slow drive that does. No files are touched.
   - **AppData first.** Every program writes there and it always lands on the Windows drive, so
     it is the main folder to work on. Windows is normally installed on the fastest drive, so
     the aim is freeing fast-drive space: clear caches, and find large, rarely used folders that
     could live on a slower drive.
   - **Steam games:** install size and last played from Steam's local files, "SSD required /
     recommended" from the store's requirements text, then community knowledge.
5. **Apply placement:** move Steam games between libraries; move AppData folders leaving a link
   behind so programs still find them.
6. **More sources:** other launchers, project folders, other caches.

## Open questions

- Which AppData folders are safe to move behind a link? Some programs break or recreate the
  folder. Likely needs a list of known-good programs rather than "move everything".
- Where do community reports about a game needing a fast drive come from (forum text is noisy)?
- Source and licence of Windows system-junk cleaning rules (see `DECISIONS.md` entry 2).
