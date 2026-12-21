# Maze Adventure — standalone shell

Shared EZCompleteAI parts ported from EZCompleteAI main (2d7f68d) so this
compiles as its own app: login, EZAuthManager/EZKeyVault, EZSupabaseConfig,
EZEntitlementManager, EZReferralManager, EZTheme, BRGameLibrary, the game
picker, the custom-game Workshop and its sheets, plus main/AppDelegate,
Makefile and build.sh.

For now it signs into the same EZCompleteAI account on the same Supabase
backend. Splitting the backend comes later.

Adaptations vs EZCompleteAI:
- Login proceeds to the game (EZStandaloneRoot) instead of the chat UI.
- The purchase gate presents a card pointing at EZCompleteAI instead of the
  coin store (the store pulls in the slot machines).
- helpers.h/.m is the EZLog-only subset; the full helpers carries
  chat/gallery machinery these apps do not ship.
- English strings only for now (Resources/en.lproj).

Build: ./build.sh [debug|release]  (Theos, rootless)
