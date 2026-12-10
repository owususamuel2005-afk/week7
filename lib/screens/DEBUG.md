# Debug Exercise — Bugs Found and Fixed

## Bug 1: Timestamp shows HH:MM instead of relative format
- Symptom: Timestamps showed "14:23" instead of "5m", "1h", "2d"
- Root cause: `_formatTime` returned `'${t.hour}:${t.minute}'` — hardcoded to HH:MM
- Fix: Rewrote to use `DateTime.now().difference(t)` and return minutes/hours/days/date
- Verified: All tiles now show relative timestamps

## Bug 2: Unread badge always shows
- Symptom: Chats with 0 unread showed a badge reading "0"
- Root cause: Condition was `>= 0` (always true) instead of `> 0`
- Fix: Changed `>=` to `>`
- Verified: Badge hides on Kofi, Adwoa; shows on Ama, Group, Esi

## Bug 3: Tapping a chat tile does nothing
- Symptom: No navigation when tapping a tile
- Root cause: `onTap: () {}` was an empty callback
- Fix: Added `Navigator.push` to a placeholder detail Scaffold
- Verified: Tapping each tile opens the detail screen with the chat name in AppBar

## Bug 4: Long messages overflow horizontally
- Symptom: Long last-message previews ran off the tile edge
- Root cause: `Text(chat.lastMessage)` had no `maxLines` or `overflow`
- Fix: Added `maxLines: 1, overflow: TextOverflow.ellipsis`
- Verified: Long messages end with "..."

## Bug 5: Yellow/black overflow warning on tile
- Symptom: Yellow/black stripe across the trailing column on one tile
- Root cause: Unbounded trailing Column
- Fix: Added `mainAxisSize: MainAxisSize.min` and constrained the trailing widget
- Verified: No overflow warnings; layout renders cleanly