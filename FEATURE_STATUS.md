# RenoImagineAI feature status

Android **1.0.22+23**, **29 November**: all owner-accepted Chrome updates are
packaged from source **e9a0ed5890** in one private APK. Settings > Tier testing
offers Off / Free / Standard. Test projects are isolated; Off returns to normal
storage. Signature/package match 1.0.21, and native update, tier switching and
restart retain both existing emulator projects and the three-image usage history.
All 549 Flutter tests and static analysis pass. APK metadata, current public
assets, private-file exclusion and 16KB native/ZIP alignment checks pass.

Paid-subscription status: feature limits, signed installation-bound entitlement
validation, expiry/refresh checks and a Samsung adapter contract are implemented.
The actual Samsung SDK is not bundled, no real checkout is active, and production
verification/renewal/cancellation/recovery infrastructure is not connected. Seller
approval/account details alone do not make this ready for paid release. Private
tier simulation must remain absent from the public/store build.

Information layout, **29 November**: all context-help entry points now use short
labelled sections, smaller selectable paragraphs and concise hover summaries.
Shared content is forwarded through both toolbar icons and More tools. Saving,
styles/palettes/scope, Australian context, AI/key/cost, navigation, crop/markup,
viewer/compare and history are covered. Saved design settings, storage/privacy,
plan explanations and brief review follow the same compact typography. Tier
testing information now works by tap as well as hover. User text scaling remains
enabled. Main 125-check and 58-check follow-up suites pass (with overlapping
coverage); two disposable phone captures and static analysis pass. Chrome source
**e9a0ed5890**; no changes to data, access rules, AI prompts or APK packaging.

Generated-image names, **29 November**: new setup/workspace/Live AI results use
the short room type first, followed by concept, update, correction or finish
polish. Multiple results retain their option number and direction/style, separated
clearly (Kitchen concept · 2/2 · Australian). Existing titles and generation
prompts are preserved. All 60 relevant workflow checks and static analysis pass;
Chrome source **b2feeca19d**, APK unchanged.

Free limits and selection controls, **29 November**: Create project is disabled
at the project quota; new room/camera/photo/Live actions are disabled at their
room/photo limits. Inline explanations identify the restriction before naming,
capture or picking files. Controls react to Free/Standard changes. Existing
viewing, editing of the chosen original and its designs, recovery and allowance
records are retained; the store still validates every write.

The normal surface controls are now **Select / + Add / − Remove**. Remove taps
subtract a patch, Add can put it back, and selection changes support Undo/Redo
and reopening while retaining tile perspective and immutable originals. The
compact tool row is visible again; only boundary sensitivity and Grow stay under
Advanced. Closing Advanced keeps the active tool. Directional arrows and
duplicate undo buttons remain removed. Automatic selection now uses sustained
contours, short-gap closure and photo-noise filtering to reduce spill across
pale doors/cupboards without trapping taps in image grain. Real kitchen/bedroom
and synthetic border tests pass; this is not semantic object recognition.

Choose **− Remove → Outline → Remove outlined area** for an exact manual
exclusion when colours merge. The rest of the selected surface and tile
perspective remain intact, including after saving/reopening and Undo/Redo.
Information now uses short headed sections with smaller paragraph text. Help
includes **Selecting difficult surfaces**, a refreshed 51-second recording of
the real widgets, and a refreshed 28.7-second basic paint clip. Both are offline,
silent/captioned and fully decoded during validation. All 53 affected tests,
both recording flows and static analysis pass. Chrome source **02fddc29de**;
APK unchanged. Owner Chrome acceptance remains pending.

Surface-selection workflow, **29 November**: tap/add-area selection and tile
outlines stay in **1 Select area** until the user chooses **2 Finish**. Boundary,
sensitivity, growth and full tile-outline controls belong to Select. Its outline
tool now uses a polygon icon. Finish supports image pan/zoom without selecting
another area. Rounded growth follows irregular automatic masks; toolbar
Undo/Redo reverses selection changes. Growth cannot identify real wall
boundaries. Opacity is under **Blend with original (advanced)**: it lets the old
surface show through, while colour choices control lighter/darker finishes.
New surfaces start at 100% and saved opacity stays intact. Affected paint,
selection, refinement and saved-page checks pass; static analysis is clean.
Chrome source: 3d8f7325b5; APK unchanged.

Delete confirmations, **29 November**: room, project and permanent archive
dialogs show the exact name as selectable text above the confirmation field.
Copy/paste is supported; confirmation and recovery requirements remain.
All 19 existing deletion/management tests and static analysis pass.
Chrome source: 75f90474bd; APK unchanged.

Paint/tile selection, **29 November**: Colours & tiles now shows each surface's
finish below its name (for example Wall 1 / Paint or Wall 1 / Wall tiles).
Selected Paint / Wall tiles / Splashback tiles pills identify the current mode.
Paint restores the same selected area to paint, retaining its outline and colour;
custom names and other layers remain intact. Saved drafts and Undo/Redo reflect
the actual finish. Bathroom/shower tile choices remain available. This local
editor is available in Free and makes no AI request. All 26 paint/selection tests
and static analysis pass. Chrome source: 5b18eae2fb; APK unchanged.

Original-photo selection, **29 November**: choosing Original or another room
photo selects **Room / New design**. This also applies when reselecting Original
from Style. Generated/local design selection retains its refinement behaviour;
stored photos, versions and written choices are retained. Sixteen focused checks
pass for source selection and related workflows.
Static analysis is clean; Chrome source 176953bfd0 is HTTP-verified on the same
localhost:7357. Phone APK packaging remains on request.

## Saved-result navigation and Free editing - 29 November 2026

Setup displays persistent saved-design thumbnails across all steps. Generated
results survive step navigation and reopening, and open directly in the full
workspace for local editing. Existing results bypass an unfinished setup step
on ordinary room entry; guided setup stays accessible when deliberately opened.
Paint, crop and markup remain Free for the chosen original and its descendants.
Original-aware checks cover results made before switching from Standard to Free,
including repair of an older result mistakenly counted as the chosen original.

Home returns to Projects after successful local saving even when a linked
portable file cannot be updated; export failure is retained for retry. It does
not leave the tier-testing dataset: Off returns to normal projects, while Free
and Standard share their own test projects. No images or settings are cleared.
All 530 tests/static analysis pass; Chrome source 5f6d838820 is HTTP-verified
at localhost:7357. APK 1.0.21 remains unchanged.

## Private Free / Standard simulator - 29 November 2026

Settings has an Off/Free/Standard pill in private builds. It opens a dedicated
local test workspace using the same feature/photo limits as the public policy.
The active tier is labelled across screens. Switching to Standard needs no
Samsung setup; it is explicitly a simulation, not a purchase or signed licence.
Off returns to normal projects. Test work persists in separate boxes and the
chosen Free original does not reset when switching or deleting work. Normal
project/allowance/settings storage is not modified by the simulator.

Connected BYO credentials are copied into session memory, so test changes/removal
do not overwrite normal stored keys. Real AI requests still require confirmation
and provider charges. Licensed/unknown builds hide controls and reject simulated
access even if local preferences are forged. This is shared Flutter code for
Chrome/Android; phone packaging waits for an explicit APK request.
All 524 tests and static analysis pass, including nine new simulator checks.
Chrome source 3ab82b773e is built and HTTP-verified on the same localhost:7357.

## Free and Standard access preparation - 29 November 2026

One app now supports a permanent Free policy and verified Standard permissions.
Free defaults: one active project, one active room, one chosen original photo.
Different models, multiple concepts, refinements, local tools, compare, image
save/share and project-file save remain included for that photo. Deleting,
archiving or renaming does not reset its allowance. Limits are owner-configurable.
Standard adds extra projects/rooms/originals and current-reference research;
no existing Standard tools are being split into paid add-ons at launch.

Free files carry a random installation marker, preserved by open/copy/merge.
The original installation can resume editing. Another installation can view and
export but requires Standard for editing/AI. This is local policy, not strong
DRM: project JSON is editable, room identity is not physically verified, and
uninstall/clear-storage can start a new local allowance. No IMEI/serial is used.

Android backup rules now exclude all private data from cloud/device transfer.
Normal uninstall removes private records/photos/settings/keys; deliberate
exports, shared/gallery files and provider-held copies remain outside the app.
Private builds and APK 1.0.21 remain unrestricted. Samsung native checkout,
hosted verification and real paid products are still NOT implemented/deployed.
All 515 tests/static analysis pass; native manifest/resource tasks succeed.
Chrome release source 552379c0f9 is verified on localhost:7357. No new APK.

About list thumbnail, **29 November**: Help/Settings show the camera/house symbol
alone, with rounded corners and inner spacing. The readable name remains beside
it. At the owner's request, the tile is now 27px instead of 40px, approximately
one third smaller. The large named About signature and banner remain unchanged.
These source follow-ups are not in the 1.0.21 APK.

## Banner follow-up - 29 November 2026

The header now draws only the shared camera/house symbol beside the readable
RenoImagineAI / PHOTO-TO-DESIGN text, removing the duplicate tiny words inside
the previous logo tile. Existing dimensions and all named icon/signature artwork
elsewhere are retained. This source follow-up is not yet in the 1.0.21 phone APK.
Source 96ddaa02a2 passes 21 focused checks/captures and static analysis; current
phone/wide captures retain the full named About artwork.

## Current phone package - 28 November 2026

APK **1.0.21+22**, source **98453e610d**, includes all completed 28 November
branding, Eucalyptus & stone, global Australian-style/context, Help and project
summary work. Package identity and signing certificate match 1.0.20, preserving
update continuity. The test APK has no software expiry and does not ship AI keys.
Source-asset/private-file, permission, signature and 16KB alignment checks pass.
The 501-test suite, 30 final focused checks and six Help checks are recorded;
real-phone/real-provider acceptance remains separate from automated validation.
The existing emulator passes an in-place 1.0.20 update and restart, retaining both
projects, original photo and two sample versions. New header/room names, About
and blank Partial readiness are checked without a real provider connection.

Samsung public payments, native IAP SDK, hosted licence authority, feedback
delivery and public privacy/support destinations are not live. Today's seller
research and signed-access client preparation do not complete those services.

## Named logo, About and saved-project previews - 28 November 2026

Approved colour launcher artwork now includes RenoImagineAI / PHOTO-TO-DESIGN,
with the referenced four-corner camera/house symbol. The banner shows the entire
canonical image with contain sizing, name/descriptor beside it and the retained
44px/36px header sizes. Opening and Settings/Help > About display both taglines.
Short screens can scroll the opening/About content; no startup delay is added.
Android themed monochrome/browser favicon variants use the same compact symbol.

Saved-project cards show count and up to three newest active room display names,
with an always-visible +N more count. Two-line truncation keeps cards compact;
deleted rooms stay excluded. Existing open/delete behaviour and local data remain.

Source **`98453e610d`**: the full **501-test** suite and **30 final focused
UI/capture checks** pass. All seven Help clips are refreshed and fully decoded.
Samsung review draft contains 13 packaged files, including the named icon and
larger welcome artwork. The same Chrome address is retained; no APK is built.
Static analysis, Android Kotlin/resource compilation and the release web build
pass; the served source marker, theme and complete banner PNG are verified.

## Eucalyptus & stone and global style choices - 28 November 2026

Current selected palette: forest #243C34, muted eucalyptus #9BB29E, action green
#476452 and warm stone #F5F2EB. Icon 06 and the wordmark share these colours;
large mint surfaces are removed. Header mark is 44px, or 36px on narrow screens,
without increasing toolbar height. Device theme ID remains brandGreen so the
previous trial updates in place; other saved appearance choices remain valid.

There are 24 selectable styles, including one Australian option beside Japanese,
Italian and the other global influences. Australian styling never selects a
property country or climate automatically. Native/climate guidance is an optional
Australian-property setting. Five earlier Australian style IDs remain readable
in saved rooms/recipes and can be removed from old selections; new pickers hide
them. Existing data, project formats and room-design palettes are preserved.
Prior palette source **`366507ba86`**: all **500 tests passed**, static analysis, Android
Kotlin/resource compilation and release web build pass. Eight capture runs and
six Help checks pass; all seven updated clips fully decode. Current Samsung draft
has the new icon, screenshots, 32-second promo and Australian-designed/global-style
copy. Chrome remains localhost:7357. No APK or paid AI acceptance was run.

## Logo-matched app colours - 28 November 2026

RenoImagineAI green joins the five existing themes and becomes the default. The
shell matches the icon's dark teal (#173034); mint (#91DFCC) highlights, pale
green-tinted surfaces and darker green buttons coordinate the shared app UI.
Text on mint is dark, with white labels reserved for sufficiently dark buttons.
Existing alternate theme selections survive; legacy olive adopts the new default,
and choosing olive again persists. Appearance remains a device setting, separate
from room palettes, project files and AI keys. Icon/name/taglines stay unchanged.
Chrome source **`7b0e7be2d5`** includes the trial at the same localhost:7357.
All **499 tests pass**; analysis, all-theme text/button contrast and release web
build pass. Phone and wide-screen widget previews were visually inspected.
Current installed APK and recorded Help/store media retain their previous
appearance until the approved palette is packaged/refreshed.

## Australian design context - 28 November 2026

Five Australian style influences join the existing 23 (28 total): Contemporary,
Coastal, Bushland retreat, Heritage and Tropical Australian. A direct shortcut
keeps them easy to find. The optional Australian setting has seven broad climate
choices including unspecified, native-planting preference and up to 600 characters
of broad area/site notes. It does not infer a location or use GPS.

Settings persist in rooms, saved design recipes and portable projects. Analysis
and New design prompts use them within the authorised scope; original-photo
Partial retains scope restrictions. Focused saved-design updates, precision and
finish polish do not reapply regional styling. Protected trees and actual outside
views stay authoritative. These are visual directions, not a botanical database,
verified species identification, an official climate-zone lookup or planting plan.
Global styles remain available; earlier projects keep their existing choices.
All **498 tests pass**, including legacy-data, autosave/backup/recipe, prompt
freshness/scope and portrait/landscape climate-control checks. Static analysis and
release web build pass; Chrome **`2180356fa6`** serves the same localhost:7357.
No paid AI request, new APK, native plugin or permission was introduced.

## Approved branding - 28 November 2026

Owner selected **RenoImagineAI**, numbered **06 camera/house** concept and the
tagline **Snap. Imagine. Renovate.** and secondary line **Australian designed.
Globally inspired.** Public names and icon assets now use
this brand across the shared app/platform sources. Internal data/app identifiers
and project formats remain unchanged. Gallery saves created after the next Android
update go to `Pictures/RenoImagineAI`; the old folder is retained. Desktop/iOS
metadata/assets are updated in source, not claimed as newly packaged/native-tested.
APK 1.0.20 remains the previous brand until another APK is requested.

Chrome source **`2cf9a5920a`** at http://localhost:7357/ includes this branding.
All 491 regression tests, six Help checks and seven recording runs pass; static
analysis, Android Kotlin compilation and the release web build pass. All seven
bundled Help clips were refreshed and decode-checked. The Samsung draft pack was
regenerated with the new title and camera/home icon; final device footage remains
release work. Existing appearance preferences are retained.


## Samsung access foundations - 28 November 2026

Verified shared source: **`c58ff6c0f1`**. All **491 tests pass**, including 23 new
access tests; static analysis, Android Kotlin compilation and release web build
pass. The preview serves HTTP 200 at http://localhost:7357/. The deprecated web
test runner stalled before its suites started, so real configured browser/store
licence acceptance remains outstanding. Latest APK remains 1.0.20, unchanged.

- Shared source now verifies pinned Ed25519 trial/Standard grants, app/issuer/
  installation binding, expiry and a maximum 48-hour signed offline lease.
  Each online AI action requires a fresh service check before provider work.
- Settings > App access shows the actual state. Current private builds keep
  unrestricted software access and do not read/create a licensing identity.
  Licensed builds fail closed if activation configuration is missing.
- Installation proof is a random signing key kept in the separate device vault;
  no IMEI/serial. Licence state is excluded from project exports and Android
  cloud/device-transfer backups. Viewing/exporting existing work remains available.
- Samsung purchase/restore **Dart adapter contract** is prepared. Only a signed
  service response can unlock access; a purchase callback does not suffice.
  The official native SDK is absent, checkout remains unavailable, and the
  service is not implemented/deployed. No public trial or paid entitlement is live.
- Owner confirms no Samsung seller registration yet; wants trial access and
  one active Standard device, with monthly expiry under consideration. Price,
  trial length/limits and auto-renewal have not been agreed. No local counter
  or hardware ID is presented as protection against reinstalling.
- OpenAI and Gemini already cover launch image generation/editing. No extra
  provider, account, charge, app-ID/signature change or APK was added.


## Current release and conversation audit — 25 November 2026

Requested APK **1.0.20+21** packages source **`454c2f8dcf`**, matching current
Chrome application code. [APK](output/mobile-test/renovision-test-1.0.20.apk);
[acceptance steps](docs/TESTING_GUIDE.md#requested-apk-1020-acceptance).
Package/certificate/icon/data paths match 1.0.19; public assets, private-file
exclusion and ELF/ZIP 16KB alignment pass. Size 86,229,579 bytes; SHA256
`70E4241274D58B84301AF739337F5F1798F2027B69BF616765846EA377FDCD98`.
Full suite 468 tests, clean analysis and release builds pass. Existing older
named APKs remain intact. Physical S21/real-provider acceptance is still separate.

The native API 37 emulator update from 1.0.19 retained its sample photos/designs.
Empty Partial/Precise review actions stay disabled without an override; selected
concept/Style survives restart; Home/setup and archive cleanup open. Screenshots
checked using the offline sample, without owner data/keys or paid AI requests.

The [current outstanding-request audit](CODEX_NEXT_STEPS.md#current-outstanding-request-audit--after-1020-packaging)
supersedes older chronological unchecked items. It separates implemented controls
needing phone/quality acceptance, incomplete document/precision/surface/export/
performance work, and later camera/platform/business/release milestones. Imported
tile textures/manual perspective, English-region choices, analysis-result costs,
saved keys and archive cleanup are implemented. Translation remains deferred by
the owner's English-for-now decision. Hosted services are not deployed.

## Required-change readiness — 25 November 2026

Current Chrome source **`454c2f8dcf`**, superseding IDs below. All 468 tests pass,
analysis clean and web build passes. The relevant design demo is refreshed and
its MP4 validated. No real key/paid AI or APK build was used for these checks.

New design retains its brief percentage and optional incomplete-profile override;
it needs a source photo but can leave optional design details to AI. Partial and
Precise correction now show Changes/Correction readiness instead of a percentage.
They offer no Proceed-anyway checkbox. Sending stays disabled until a change is
present, and becomes disabled again if that change is cleared. Precise mode also
rejects a whole-room "All" instruction. Original-photo partial work can use update
selections or text; a selected generated design requires its own next-change text.
Old styles, palette and room-wide goals do not unlock a generated-image update.
The review dialog and final generation guard enforce the same minimum inputs.
Connection setup and actual provider/photo/paid-request confirmation are retained.
Reviewing an edit does not mark the New design profile reviewed. Data is retained.

## Original-photo mode follow-up — 25 November 2026

Current Chrome source **`9ee802e36f`**, superseding the IDs below. Analysis clean,
web build passes and actual isolated Chrome confirms generated/original switching.

Original-photo entry now starts New design instead of inheriting an empty Partial
edit from a generated result. Empty legacy original/Partial sessions are recovered;
explicit scoped partial work is retained on refresh. Original and other angles
use the same photo-selection path. Both AI actions validate the current source,
and outdated request banners clear on source/mode changes without clearing unrelated
save warnings. Generated images retain their Partial default. Existing data stays.
83 relevant checks pass across selection/generation/navigation suites. No paid AI
or new APK was used; owner Chrome/phone acceptance remains separate.

## Conditional image-strip follow-up — 25 November 2026

Current Chrome source **`82ff9af022`**, superseding the IDs below. Web build passes
(49s); seven offline walkthroughs are refreshed and their MP4 checks pass.

One image keeps the normal automatic size without a redundant strip. Multiple
images add a horizontal strip showing the original, other room photos and saved
designs, keeping space for the preview where the viewport allows. The selected
thumbnail scrolls into view. Manual sizing stays saved; double-tapping the divider
restores the updated automatic layout. Short keyboard/compact views still favour
the controls. 47 relevant checks pass and analysis is clean. APK remains unchanged.

## Adjustable workspace follow-up — 25 November 2026

Current Chrome source **`1035df3de0`**, superseding the Chrome IDs below. All 449
tests pass, with four resize checks repeated after making the handle brighter.
Analysis clean. Seven help videos refreshed/validated; actual isolated Chrome
checks phone/desktop dragging and refresh persistence using sample data.

The image/options divider now drags up/down on phones and left/right on wide
desktop windows. Give the settings more space or enlarge the image while keeping
the AI action fixed. Double-tap to reset. Portrait and wide layouts are remembered
separately on this device, excluded from project files, and clamped for smaller
windows/keyboard without losing the preferred layout. Drafts and tabs remain mounted.

The owner's Chrome log confirms Gemini connected and Nano Banana 2.1 / 2K returned
a design in 42.414s. That proves this model/request worked in Chrome, not the old
installed APK or Nano Banana Pro. The owner confirms the two OpenAI failures were
a Gemini key entered under OpenAI. Invalid/rejected connection keys now appear as
settings feedback without diagnostic entries. Other OpenAI HTTP failures retain
safe status/category metadata; Clear log removes the older unknown entries.

## Source / Chrome follow-up — 25 November 2026

Saved design selection defaults to Partial with a separate next-update field,
keeping the chosen image as the source and the original whole-room brief saved.
Explicitly restored modes and finish-polish precision are retained. Send to AI
is pinned outside scrolling controls on all four tabs, above the phone safe area.
A 100% brief needs no extra proceed checkbox; provider/photo/paid-request
confirmation remains. Lower coverage can still proceed.

Gemini uses documented generateContent for image edits and structured analysis.
Both curated models remain available when account-listed. Safe error categories
distinguish credentials, permission, billing, quota, model, options, blocked content,
timeout and unreadable responses where the available response allows. Settings →
AI diagnostics retains 40 local operation/model/status/timing records with copy,
clear and restart persistence. Keys, prompts, photos, raw errors and project names
are excluded, as are diagnostics from project files. No automatic retries/fallbacks.
Live Gemini access/quality still needs the owner's test; the earlier generic
failure's exact cause is unknown. APK 1.0.19 is unchanged.

Verified source **`6c6c28f662`** at localhost:7357. Full suite 442 tests passes;
final 30 targeted tests cover the additional thumbnail-selection regression.
Analysis clean; release web and seven refreshed offline help recordings/MP4
checks pass. Actual isolated phone/desktop Chrome confirms Partial selection,
the fixed action on every tab and diagnostics. No real key or paid AI call used.

## Current test package — 1.0.19+20

Source **`61e0807e2e`**, 23 November 2026. Includes all completed post-1.0.18 Home,
optional setup, Back, room suggestions, persistent paint/Undo, Style and cost-result
improvements. Chrome matches this source. Name/icon/package/signing identity remain.

Settings → Storage cleanup permanently removes one chosen archived/deleted project.
First offer an offline backup or explicit skip, then require the exact name.
Cancelled/failed saves keep the archive; browser downloads need a saved-file check.
Delete the selected archive's rooms, deleted history and own images. Keep images
referenced by other projects, active work, keys/settings and external files.
Ordinary write failures attempt rollback. This is logical deletion, not a claim of
forensic secure erasure. No owner archive was actually purged during development.

435 full-suite tests pass (140s), analysis clean (30.6s), release APK build passes
(84.3s). Signature matches 1.0.18; public assets, private-file exclusion and 64-bit
ELF/ZIP 16KB alignment pass. Native read-only API 37 update retains sample work and
selected image/Style after restart; Home/setup and Storage cleanup open. Physical
S21/provider-quality and actual 16KB-runtime acceptance remain. No paid AI used.
19 disposable test-output folders removed (~0.83 GB); owner data, original document
backups and older named APKs preserved. Earlier notes below are historical.

## Room entry and optional setup — current Chrome follow-up

Current source **`62350daf12`** includes a visible Home icon in the project rooms
list, setup and workspace. It returns to Projects, saving pending room choices and
retaining setup progress and all existing data. Home has its own toolbar slot so
Save/setup/Settings stay visible on phones; Back remains previous-screen navigation.
Rooms & spaces remains in More tools. 39 related tests pass (28s), analysis clean
(32.2s), all seven help recordings refreshed/validated. Native APK stays 1.0.18+19.
RenoVision remains the test name; the owner will revisit public naming later.
Release web build passes (49.8s). Actual isolated phone/desktop Chrome Home checks
pass on all three screens; phone screenshot inspected. Localhost:7357 serves this
source without resetting the owner's browser store/profile.

Optional-setup source **`89ec77cc58`**: new photo rooms start the four-step helper; unfinished rooms
resume their saved step. Completed, older and Live rooms open the workspace. Adding
photos to an existing room or generating a new design does not restart setup.
Refresh restores the last saved screen/tab separately from these per-room rules.

The bottom Workspace action is now available at every setup step. It saves choices
and opens the workspace without requiring analysis or generation; that room opens
there on later visits. Reopen Guided room setup whenever useful. Setup's More tools
also has Rooms & spaces, and the toolbar has Home, matching the workspace. Leaving setup
through those links or Back retains unfinished progress. The rooms list displays
Continue setup · step N of 4 for unfinished rooms. Original photos, versions and
saved choices are preserved; no account, AI request or data migration is needed.

40 relevant navigation/setup/photo/toolbar/room-management checks pass; analysis
clean (30.6s). The two affected help captures pass and their MP4s are refreshed.
Prior full suite: 414 tests. Current APK remains 1.0.18+19, pending a requested build.
Release web build passes (50.6s); isolated 390×844 and 1280×900 Chrome verify the
new destinations and step-2 reload. The phone footer screenshot was inspected.
Same localhost:7357 serves this source; owner browser storage/profile are untouched.

## Names, navigation, AI results and editor controls — source after APK 1.0.18

Current source **`e48ca6290f`** adds local room-type suggestions beneath search as a
custom name is typed; choosing a suggestion preserves that name. It does not infer
or change a room type automatically or send anything to AI. Analysis actions now
use photo/space wording suitable for exteriors as well as rooms.

Four-step setup separates photo analysis (step 3) from image generation (step 4),
without repeating the analysis controls at the last step. The workspace has one
pinned generation/update/polish action and retains the chosen variation count.
Analysis and generation are separate confirmed provider requests; a saved plan is
not a generated image. Existing analysis, originals and generated designs remain.

Back leaves the current screen without cycling its tabs, matching the owner's
latest preference. In setup, bottom Back changes steps; top/system Back saves and
leaves. More tools includes Rooms & spaces and Projects home. Reopened setup keeps
its parent workspace and completed status; choices refresh the parent draft on
return, including after reload. View/edit/Settings return to the same workspace.
No pending paid request or confirmation is automatically replayed.

Auto now uses a small switch and information icon. Its explanation distinguishes
local drafts, imported photos, saved analysis/results, linked files and portable
Save/Save as. Keys/settings remain separate from project exports. Back still saves
pending room choices when automatic draft saving is off.

Analysis and AI-design results show usage/cost details. Supported OpenAI estimates
include input/output, cached analysis input and a dated rate reference; missing
metadata, unsupported tiers/models and Gemini dollar values stay unpriced. Old
analysis files remain readable. Settings image totals still exclude analysis and
are estimates, not a provider account balance. See the pricing notes in PRODUCT_NOTES.

Style for a selected design shows its saved look and palette, with Partial/New
design buttons for broader changes. Precise updates do not silently reapply those
style choices or the original renovation brief.

Paint sensitivity no longer switches back to Finish after adjusting the mask.
It updates existing automatic patches without duplicating or dropping added areas.
Grow is available in both phases, remembers expansion, keeps the direction arrows
together and includes local Undo/Redo. Add area remains available in Select; moving
to Grow there preserves that switch and sensitivity. History remains session-only.

**414 full-suite tests pass** (110s), analysis clean (25.2s), all seven refreshed
help recordings pass capture and full MP4 validation. The physical phone package
remains **1.0.18+19**, source `e0ef2fa1ee`; these changes need the next requested APK.
Final release web build passes (50s). Actual isolated 390×844 and 1280×900 Chrome
checks pass for reopened setup/reload, screen-level Back, Settings return, direct
project navigation and name suggestions. Screenshots were inspected, including
the populated Style card and the corrected Auto information-icon contrast.
The final contrast adjustment also passes 19 related tests; localhost:7357 serves
the current source without changing the owner's profile or project storage.

## Four-step room setup access — source after APK 1.0.18

Older rooms without setup fields still open as completed rooms; no migration or
reset is needed. The workspace already has Guided room setup. The setup screen
now has the same numbered-list tool, opening a chooser for all four steps. A
labelled **4-step room setup** button is also at the start of the workspace Room
tab. Step changes save pending choices; opening/choosing a step does not run AI.
On small phones Finish later moves into More tools so Save/setup/Settings retain
their common toolbar order. Existing rooms, photos and approved versions remain.

Source **`7f94718c8f`**: 22 related setup/toolbar/session/sample checks pass, including
legacy, completed and Live-room data preservation. Static analysis clean (26.9s).
Release web build passes (48.6s); actual isolated 390×844 Chrome opens both entry
points, lists all steps and restores step 2 after refresh. Screenshots inspected;
the same localhost:7357 preview serves this source. No paid AI request was made.
The installed test APK stays **1.0.18+19**, source `e0ef2fa1ee`; this follow-up needs
the next requested Android package for physical S21 acceptance.

## Current requested Android package — 23 November

**1.0.18+19**, application source **`e0ef2fa1ee`**, is now built and available as
`output/mobile-test/renovision-test-1.0.18.apk`. It includes the completed saving,
key retention, focused refinement, local tile/grout, finish-polish review, screen
restoration and help changes described below. English remains the initial language.
No translation SDK or new AI provider/dependency was added for this release.

**401 full-suite tests pass**; static analysis is clean (48.5s), release Android
build passes (282.5s). Package ID, olive/cream icon and development certificate
match the existing installation. Public assets match their source hashes; no
private projects/credentials are packaged. 64-bit ELF and ZIP 16KB alignment pass.
See [current package acceptance](docs/TESTING_GUIDE.md#requested-apk-1018-acceptance).
An actual read-only API 37 emulator update from 1.0.17 retained the sample project
and both designs; its selected concept and Style tab survived force-stop/restart.
The native finish editor opened with the requested first polish action; screenshots
were inspected. No AI call or key entry was needed for this smoke check.
S21 camera, chooser, touch/performance, real AI quality and actual 16KB-runtime
acceptance remain separate. No paid AI call, data reset or deployment was made.
This current package supersedes older source-only/unchanged-APK statements below.

## Broader feature backlog and language decision — 23 November

The owner has chosen **English for now**, superseding the provisional request for
full interface/AI-text translation. AU/NZ/UK/US English wording remains implemented.
No translation SDK, cloud service, foreign-language rollout or new app dependency
has been added. Optional automatic translation is researched/proposed, not available.

The wider remaining list is now consolidated at the top of CODEX_NEXT_STEPS.md:
wallpaper/material tools, editable reference geometry and enforced region editing,
broader illustrated examples, real AI diversity/value comparison, measured larger-
project speed, durable external-file links, camera/comparison exports, later tracked
AR, iPhone/native-desktop parity and release/support services. These have different
statuses and are not all prerequisites for the current English BYO-key prototype.
Existing rooms/styles/palettes, multi-photo AI, local tiles/paint, refinement,
save/share, remembered keys, navigation restore and current help remain available.

## Refresh and review workflow — 23 November

Current source **`e0ef2fa1ee`** adds local navigation restoration for Projects /
Explore / Library, project rooms, workspace tab/mode and selected design/photo,
Settings and Back navigation. Colours & tiles reopens at Select/Finish with saved
layers; workspace viewer/comparison/crop/markup reopens from the same stored image.
Invalid or archived/deleted targets fall back safely. This preference is excluded
from portable projects. Dialogs, pending paid requests and transient camera capture
are not replayed. Tool pages reopen; unsaved crop strokes, viewer zoom and camera
frames are not a saved navigation state. Project photos/versions remain unchanged.

The first button, **Review and send AI polish**, stays at the bottom. It saves a preview
and opens Refine for reading/editing first. The second button, **Polish with AI**, opens the
confirmation with the exact prompt at the top, clean-source/guide roles and a
separate Send action. **Review & generate change** replaces the ambiguous Apply
update action: it creates another AI version from the selected image and update,
not approval or an overwrite. The original room brief remains separate.

Four page/tool restoration tests and a mocked refresh-during-confirmation test
pass. Shared source applies to Chrome and Android; physical S21 acceptance follows
the next requested APK. The earlier polish fix is locally committed as `e9b5f35`.
Label correction: **33 paint/AI workflow tests pass**, clean analysis (37s) and
updated paint-help capture/full decode. Web build (49.7s), actual desktop/phone
button-order checks and inspected phone layout pass. Earlier navigation verification:
**401 tests pass** (97s), clean analysis (49s), release web
build (104.9s), seven refreshed help recordings/full decodes. Actual isolated
desktop and phone Chrome refresh, Settings Back, Finish restoration and pre-send
Refine review pass; screenshots inspected. No paid request, APK or user-data reset.

## Finish-polish follow-up — 23 November

Owner confirms the supplied tile results are **Local finishes / local preview**;
an AI attempt failed, leaving that preview selected. It is not a completed AI
finish-polish result. Saving local finishes does not send a provider request.
The local mask cannot identify and exclude windows, taps or cupboards automatically.

- Polish now sends the **clean same-view design first**, rough finish guide second.
  Surface boundaries and objects in the clean design take priority over guide spill.
  Splashback instructions require separate wall-plane perspective and preserve
  window glass/frame/view, sink/tap, worktop, cupboards, outlets and appliances.
- Polish roles survive reopening a saved local version/current or legacy draft;
  Refine also offers **Polish saved finishes with AI**. A missing clean source
  blocks sending. No broad renovation brief, old room angles or palette is reapplied.
- **Polish with AI** stays pinned in Select/Finish, including expanded grout
  controls. Confirmation labels clean design and rough guide. Only confirmation
  sends one paid request; its separate result is labelled **AI finish polish**.
- Independent grout colour offers White, Black, Grey, Warm, Light and Dark plus
  custom hex. Choosing grout leaves tile colour unchanged; both values persist.
- Portable projects now accept/remap supporting same-room design images, retaining
  the guide parent and clean source through Save/Open/restore. Missing, unrelated,
  duplicate and self-referencing supporting IDs remain invalid.

Source **`7821f8aa18`**: **396 tests pass**, plus 46 related checks after excluding
finish polish from the broad-renovation warning; clean analysis, release web build,
and updated paint help capture/MP4 validation pass. Same localhost:7357; APK stays
1.0.17+18. All AI tests use mocks. Real-provider boundary/appearance acceptance is
still required; the local outline is not a semantic mask or enforced AI boundary.
Actual isolated desktop and phone-sized finish/grout checks pass; screenshots
inspected. Owner reports the next real polish worked well. Further surface cases
remain acceptance work. Refresh restoration and action placement are the next batch.

The earlier verification sections below describe their stated builds.

## Saving, selected-image updates and splashback corrections — 23 November

This section supersedes the earlier duplicate-backup and selected-image defaults.

Full regression: **394 tests pass** (86s), clean analysis, seven refreshed offline
help recordings and full MP4 decode verification. Final progress-slot stability
follow-up: **28 related paint/refinement tests pass**. Actual Chrome single-field
refinement, project-look reuse, complete Save as and encrypted-export explanation
pass in disposable profiles. Actual OneDrive-folder tests pass; existing user files
are unchanged. Final Chrome source **`2643765277`**, same localhost:7357; clean
final analysis 27.2s, web build 63.3s. Desktop and phone-sized checks pass, with
inspected screenshots. Published APK stays 1.0.17+18.

| Area | Current behaviour and verification |
| --- | --- |
| Normal saving | Save project maintains the working file; Save project as chooses another file/copy. Removed duplicate plaintext backup snapshot actions. Restore as a separate copy retains its independent-project meaning. |
| Encrypted export | Collapsed Advanced export encrypts only its exported copy; local records/photos and existing plain files remain readable. No claim of whole-project/device encryption. Restore of older protected/plain files remains supported. |
| Agent save acceptance | Two real filesystem tests pass in the actual OneDrive Renos folder, in new uniquely named fixture folders, plus workspace disk tests: complete bytes/photos/choices, autosave, Save as independence, failed-write recovery, reopen/restore, encryption/wrong-password rejection and preserved readable source. No existing file changes. Not evidence of cloud sync/native system chooser behaviour. |
| Credentials | Owner confirms API-key retention works. Browser/device vault implementation unchanged in this pass. |
| Selected result | Defaults to Precision, shows only the next-update field and excludes the broad brief/style/analysis. Completed correction text clears on its new result; historical recipe is retained. Full/Partial remain explicit choices. |
| Modes | Visible scope explanations. Full permits coordinated usual updates; Partial uses selected items/written scope; Precision is one focused update. Partial shows a compact selected-items summary. Selecting all items can make its scope similar to Full. |
| Project memory | Optional reuse of another room's style/palette, preferring approved saved recipe choices. Tested with zero AI calls and no transfer of room facts/instructions/Keep/geometry. Same-room matching observations already remain reusable; new rooms still need their own photos/analysis. No model training. |
| Tile area | Four-corner full-splashback outline replaces a fragmented selection and fits perspective; directional/all-side mask growth and Undo; opacity label states strength rather than area. Stable expansion keys and scroll controllers keep controls open during changes. Separate surface layers for different wall planes; local preview is still approximate. |

## Follow-up implementation — 23 November 2026

Project list follow-up: the ellipsis is replaced with a visible delete icon.
It opens the existing typed-name confirmation, backup and recoverable delete/archive
choices. Five project-management tests and static analysis passed for this change.
Previous small-follow-up Chrome source: `c9a6649c1e`; web rebuilt (63.6s).
The published APK remains unchanged at 1.0.17+18.
Isolated Chrome bin/confirmation/cancel check passed; list screenshot inspected.

This is the current source position. The 22 November audit below is historical
where superseded here. No new APK, real paid AI request, deployment or user-data
reset was performed for this follow-up.

Prior full-batch source **`ac96247b07`**, localhost:7357. Full suite: **388 passed**; final
archive visibility follow-up: **24 related tests passed**. Final analysis clean
(17.7s); release web: 48.2s.
Actual desktop/phone-sized tab navigation and inspected screenshots pass. Actual
selected-update field, Autosave after reload and typed archive/restore pass in
disposable Chrome profiles. Synthetic vault reload/separate removal passes; seven
help captures and full MP4 decodes pass. No real provider or physical-phone test.

| Request | Implemented behaviour | Remaining acceptance / limitation |
| --- | --- | --- |
| Remember keys (T09) | Separate encrypted IndexedDB/WebCrypto vault survives reload, scoped by browser profile/address. No login. Per-provider removal; no project export includes secrets. | Real reload/removal passed with synthetic fixtures; owner enters an existing key once after updating. Site-data clearing removes it; same-origin app code can use it. Android vault remains unchanged. |
| Visible Autosave (T03/T11) | Compact switch under the title in project, room setup and workspace. Saved setting, save errors retained. | Confirm placement on the physical phone after a requested APK. Local autosave is distinct from a reusable external file link. |
| Save/Open/import and project management (T10/T11) | Full portable project; optional snapshot; duplicate; typed archive/delete with backup suggestion; restore archived/deleted work; unique new names and numbered legacy labels. Import room copies adds all images/history with fresh IDs. | Original OneDrive incident cause remains unproven; system-picker destination save/reopen still required. Additive import does not reconcile same-room edits. Android durable linked URI overwriting remains open. |
| Narrow refinement | Selected result opens Refine with Update this design and Apply focused update; original broad brief/Keep fields remain separate. Typing an update also switches the footer to focused correction. | Mocked confirmation/cancellation, parent/version and brief preservation pass. Real-image adherence is not guaranteed. |
| Paint-only AI polish (T12) | Pinned Polish with AI sends the clean design first and rough guide second; saved local versions can resume in Refine. Excludes broad brief, old corrections, palette/analysis/research and unrelated angles. | Local preview is not a completed AI result. Automatic colour selection can miss edges; actual owner-image boundary acceptance remains. |
| Tile material/perspective (T12) | Bounded, metadata-stripped material import, editable colour/scale/grout and reviewed four-corner perspective; portable saved layers. | Approximate projection and lighting; no semantic segmentation, measured scale or verified product catalogue. |
| Three different concepts (T07) | Kitchen schemes explicitly vary cabinetry/front detail, hood, focal materials and main light within palette/Keep constraints. Other rooms retain distinct design directions. | Real two/three-result appeal and distinctness need an owner-confirmed paid test. No automatic similarity critique or paid retry. |
| Notice obstruction | Main workspace notices push content, replace old messages and expire after six seconds. Other snackbars explicitly expire, with close controls. Completed AI progress expires after ten seconds; failed-save recovery remains available. | Check real phone touch and enlarged text; active progress/save recovery must stay usable. |
| Region (T16) | Saved AU/NZ/UK/US English terminology setting, prompt guidance and mapped room-item labels. | Regional wording, not translation of the entire interface. |
| Image cost (T17) | Provider-returned image token usage stored with results; dated known-rate USD estimates, room totals, unpriced count and optional manually entered image budget. | Excludes analysis, research, failed requests, tax/FX and unknown pricing; not invoice, wallet or provider balance. Gemini usage is retained but unpriced. |
| Current references (T18) | Optional direct-OpenAI sourced text research, separate confirmation, fixed HTTPS host, one search call, reviewed opt-in inclusion only in new concepts. Portable dated notes/links. | No automatic browsing during image generation. No deployed product catalogue; other providers use their image models without this research tool. |
| Help (T14) | Updated step text and recordings of current app widgets using disposable sample storage and simulated AI/camera. Owner-authorised kitchen replay remains separate and offline. | Real Android launch footage and physical playback acceptance follow the release interface. |
| External release (T15/T19) | Existing tester-service/client preparation and release guide retained. | Owner confirms no hosting/support address. Funding, support/report delivery, privacy hosting, production signing/accounts, store testing and iOS parity remain open. |

## Request audit — 22 November 2026

This is the previous audit of 11 committed batches and the requests in the
conversation. Older dated notes below record history; an old unchecked packaging
item is not evidence that a feature is absent from the current app.

**Chrome:** source `68527c827a`, local commit `70ebf05`, localhost:7357.
**Latest APK:** 1.0.17+18, source `d19f2fd3d2`. Its bundled sample, trial-access
preparation and earlier 22 November changes are included. The last two commits
(`e0ca6bc`, `70ebf05`) are Chrome/source only, pending an explicitly requested APK.

Audit verification: the existing **374 passing tests**, clean analysis and web
build still match this unchanged app source. Fresh actual Chrome checks at
1280×900 and 390×844 pass Room/Style/Refine/Ideas navigation. Screenshots were
inspected for compact palettes, mode controls, collapsed tools and empty Ideas.
Evidence: `output/today-audit-browser.log`, `today-audit-phone-browser.log` and
matching screenshots. A first phone-driver attempt clicked before resize settled;
waiting for layout resolved it. The older workspace automation stall did not
reproduce. No real provider call or physical-phone verification occurred.

| ID | Today's request / issue | Code position and evidence | Acceptance still needed |
| --- | --- | --- | --- |
| T01 | Compact palettes; ten styles at a time | Implemented. Ten common styles, further pages, retained cross-page choices, smaller palette cards. Workspace/palette tests; current desktop/phone-sized Chrome screenshots inspected. | Physical-phone comfort with long labels and enlarged text. |
| T02 | Whole-room default; selectable individual items; New/Partial/Precise | Implemented. Whole-room switch can be turned off; Keep exceptions stay editable. Normal entry starts New design; explicit Refine starts precise. Separate briefs/choices retained. | Try kitchen and bathroom choices manually; actual returned-image scope. |
| T03 | Generate on all tabs; less text; manual AI tools in a sensible place | Implemented. Pinned Generate/Brief %, Autosave in More tools, collapsed details, manual copy/import in Refine, empty Ideas offers inspiration. Current desktop/phone-sized tab navigation/screenshots pass. | Physical-phone touch/scroll and a live request from the chosen tab. |
| T04 | Brief percentage and ability to proceed below 75% | Implemented advisory checklist, Proceed checkbox, remembered >=75% review; required inputs/paid confirmation remain. Automated tests and earlier Chrome interaction pass. | User check that low-brief flow feels clear. |
| T05 | Projects first; Settings via cog | Implemented and checked by navigation tests and earlier actual Chrome checks. | Physical-phone acceptance. |
| T06 | Multiple photos analysed; facts plus AI-written design plan | Implemented shared setup/workspace/Live composition. Exact selected views are listed for consent. Matching facts are reused; stale plans are excluded without forced paid reanalysis. Tests verify composed requests. | Real multi-view analysis and generated-room consistency. |
| T07 | Better concepts with little prompting; contemporary fittings, extractor and main light | Richer coordinated positive plans and fitting/main-light instructions implemented. Showcase concept explicitly chooses High; existing quality is not silently changed. Multiple concepts receive distinct directions. | Controlled paid comparison; visual appeal/distinctness and lighting replacement are not proven by mocked tests. |
| T08 | Analysis/plan checkbox wording; other views; manual AI label; useful Ideas | Implemented explanations and labels; Ideas applies confirmed inspiration style/palette to the existing room. Widget tests and inspected desktop screens pass. | Review a real returned plan and copy/import flow. |
| T09 | Browser API key seems lost | Tab/settings navigation retains it in tests. Reload/close deliberately clears the browser session key; explanatory status added. Android has separate persistent vault storage. | Real browser tab/reload and S21 restart acceptance; no browser key persistence added. |
| T10 | Save reported success but file empty | Actual empty owner file confirmed. Added post-write size check and download fallback. Real Chrome bridge 16 MB read-back/empty rejection and actual app Open/Save/reload pass. | Real Windows chooser + OneDrive save/reopen. Root cause of the original incident remains unproven. |
| T11 | Autosave / Save / backup / restore confusion | Clearer help and snapshot/duplicate names. Save includes rooms/photos/designs/choices; backup is fixed; restore adds a separate project. Tests cover contents/conflicts/autosave. | Check real chosen file updates; merge is not implemented. |
| T12 | Wall paint misses edges; splashback looks cartoonish | Added explicit undoable edge extension, smaller splashback pattern, thinner grout and selection-overlay hiding on finish change. Tests verify masks, undo, saved recipes and unaffected pixels. | Visual check of the owner's actual surfaces. Real tile textures/perspective are unfinished. |
| T13 | Outdoor spaces and fencing | Present: garden, exterior, balcony, patio/alfresco, deck, verandah, pool and room-specific fence/gate/balustrade choices. Prompts retain boundaries/positions. | Real outdoor concept and safety-sensitive boundary review; no survey/engineering verification. |
| T14 | Offline sample, before/after, saved prompt, testing without paid AI | Implemented in 1.0.17 Help: authorised kitchen stages/replay, historical prompt, compare and separate practice copy. Sample tests and prior Chrome/emulator checks pass. | Test playback on S21; later-stage prompt is explicitly illustrative. Older help clips still need rerecording for the accepted UI. |
| T15 | Small live AI allowance for testers | Client and capped HTTPS gateway prepared; separate encrypted invitations, counts/expiry/durable reservations tested. | Hosting, funding, measured quota and owner-approved spend control. Not deployed; counts are not a $1 balance. |
| T16 | Language/region choices | Regional English meanings are included in prompts. | Actual AU/NZ/UK/US selector and translated interface are not implemented. |
| T17 | Cost per image/room and money remaining | Not implemented; recorded as proposed work. | Usage collection, dated pricing and an explicit budget model. No provider-balance integration. |
| T18 | Search current designs/products; reproduce the HTML ChatGPT workflow | Current app uses model knowledge and attached photos/analysis, not web search. Actual exported image inspected; full web-session transcript not found locally. | Optional sourced research and controlled comparison. No claim that the historical session searched online. |
| T19 | Branding and Android then Apple release | Visible branding/sample and existing icon preserved; Google Play guide added. One shared Flutter codebase; Chrome current. | Production release gates, physical S21 acceptance, then iOS file/share/Keychain parity and real iPhone tests. |

No new APK, paid provider call, hosting deployment, project reset or credential
export was made during this audit. The next acceptance steps are in the testing
guide under **Today's acceptance pass**.

## Current position — 22 November

| Area | Current position |
| --- | --- |
| Core app | Projects/rooms, multiple photos, analysis, in-app generation, manual import, styles/palettes, history, approval, compare, crop/sketch, local finishes, camera/Live and image export/share are implemented. |
| Current batch | New/Partial/Precise, smaller palettes, editable whole-room Keep exceptions, clearer analysis/plan/manual handoff, first-design inspiration and stronger fitting prompts. Verification recorded below. |
| Saving | Local storage and project files exist. Latest owner OneDrive export was empty. Added size verification and download fallback; real destination acceptance remains open. |
| Save meanings | Autosave: local edits plus connected working file; Save project: working file; backup: fixed snapshot; duplicate: separate in-app project; restore: separate copy. No merge. Keys are excluded. |
| Paint/tiles | Persistent selections/layers, recolour, delete/undo and optional AI polish. New edge extension and smaller tile/grout defaults. Perspective remains approximate. |
| AI quality | Photo facts and the optional current plan feed generation. Richer prompting is implemented; paid comparison is still required. No online search or current product catalogue. |
| Platforms | One shared Flutter app. Chrome is the development preview; published APK stays 1.0.17. S21 acceptance, iPhone parity and native desktop packaging remain separate. |
| Launch | No public release. Tester hosting/funding, privacy/report delivery and store testing/account gates remain open. |

Current source `68527c827a`: **374 tests pass**, clean analysis (13.5s), release web
build (46.9s). Production browser bridge: real 16 MB write/every-byte read-back and
false-success empty-file rejection pass. Actual app Open/Save writes a complete
372 KB kitchen fixture and retains it after app reload in an isolated profile.
Deeper workspace browser automation stalled; native tests cover its controls.
Real OneDrive-provider acceptance
and a controlled paid design comparison are still outstanding.

**Prompt enhancement after 1.0.17, 22 November:** analysis prepares a specific
design proposal with material assignments, main/task lighting, fittings, staging
and retained features. Newly returned current proposals are enabled for normal
designs, editable and opt-out. The shared builder includes one only when source,
supporting views and current choices match; otherwise it uses current choices
and matching photo facts without blocking generation or paying to analyse again.
Precise correction excludes both broad proposals and observation context. Live
uses the same builder. Multiple ideas can reinterpret AI suggestions, with explicit
user materials, palette/style, Keep and scope still authoritative. Existing saved
prompts/recipes stay intact. This is source/Chrome work; the published 1.0.17 APK
remains unchanged. Image-quality gains need a controlled real-provider comparison.

Source `71336f78f2`: **368 tests pass**, clean analysis (15.5s), release web build
(101.5s). Detailed three-concept briefs retain all written instructions and the
complete proposal, shorten repeated generic guidance and excerpt optional photo
facts only as needed; full saved analysis is unchanged. Very long written briefs
still stop at the existing preflight limit. No paid provider call or new APK.

**Requested 1.0.17 source batch:** Help now contains an offline kitchen sample
replay with authorised actual images, a historical saved brief and a separate
practice-project copy. The later idea board is explicitly another viewpoint and
its follow-up brief is illustrative; no fake analysis/provider jobs are recorded.
Tester access is prepared as an invitation-only HTTPS client and single-process
quota gateway, with Android vault storage and backup exclusion. It requires an
owner-deployed/funded service; request allowances are not a $1 currency cap.
BYO provider keys, originals, package ID and signing identity remain unchanged.
Visible iOS/desktop/helper display labels are cleaned; those native platforms
still need their own build/runtime acceptance. Public launch gates remain open.

**Verified package 1.0.17+18**, source `d19f2fd3d2`: **363 tests pass**, clean
analysis and release web/Android builds. Actual Chrome and API 37 Android emulator
sample/practice/restart checks pass without paid AI. Tester uploads strip metadata
and resize working copies; personal provider preferences survive trial restore.
The emulator uses 4KB pages; physical S21 and 16KB-runtime acceptance remain open.
All completed shared changes in the earlier source-only notes are now packaged;
those dated notes record their original checks, not the latest APK position.

**Release order confirmed, 22 November:** Android/S21 release acceptance first;
iPhone functional parity and a friends' TestFlight beta are the next platform
milestone. Google Play remains the primary public target. The shared Flutter code
and Chrome preview continue together; native desktop packaging follows later.
This is an agreed priority, not completed iOS support: file export/restore,
save/share, persistent keys, remaining branding and iPhone testing are unfinished.
The 363 automated passes do not establish physical-phone or image-quality acceptance.

**Photo-first design and local finish follow-up, 22 November:** analysis requests
a fuller inventory of visible surfaces, fittings, lighting, clutter and spatial
relationships, then a concrete scheme within Full/Partial/Precise scope. Matching
photo observations now automatically inform New design; the optional AI-written
brief remains opt-in and context-checked. Preference changes reuse photo facts;
different working images/view sets and precision polishing do not inherit them.
No automatic paid analysis or measured geometry is implied.

**Colours & tiles without AI** extends saved local layers to walls, floors and
splashbacks, with square/rectangular/brick patterns, colour, grout, scale and angle.
The same selection is reused; versions and drafts retain settings through plain
and protected project copies. Tile previews are approximate 2D patterns, not a
product catalogue, semantic plane detection or perspective-correct installation.
Finish with AI prepares one reviewable correction from the saved composite;
confirmed paid generation remains separate. Published APK 1.0.16 is unchanged.

Source `b95048b5fc`: **350 tests pass**, clean analysis (11.4s), and release web
compilation (55.5s). Automated coverage includes automatic facts reuse, mismatched
photo/precision exclusion, legacy/tile recipe bounds, unselected pixels/alpha,
protected/plain copy restoration and zero-request final-polish preparation.
Actual 390×844 Chrome save/reopen restores the floor/pattern selection. Public
sample and isolated profile only; phone latency and real provider results remain.

Wall tile follow-up: room-aware shortcuts now expose Wall tiles, kitchen/pantry/
laundry Splashback tiles, bathroom wall tiles and bathroom/ensuite Shower wall
tiles. Powder rooms/toilets omit the shower shortcut. The chosen mask and colour
are reused; existing names are preserved except generated surface names. No new
geometry detection, storage format or AI request is introduced.
Source `74d73a34cf` passes **354 tests** and clean analysis (10.0s), including
kitchen/bathroom/ensuite/powder-room shortcut save/reopen, retained regions/colours,
zero-request polish handoff and enlarged-text phone/landscape layouts.
The release web build passes (48.1s), at the same localhost:7357 origin. Published
APK 1.0.16, its data, app icon and settings are unchanged.

**Checklist Proceed follow-up — source `56814171d1`:** a pinned checkbox changes
Refine brief to Proceed at any coverage percentage. It opens the normal generation
path (connection and required inputs still apply), suppressing duplicate guidance
for that attempt while retaining paid confirmation. Close/cancel sends nothing;
the checkbox resets on reopen. Published APK 1.0.16 remains unchanged.

**Brief readiness, 22 November — source `65936b5efb`:** live local coverage appears
beside Generate across all workspace tabs. The existing confirmation adds missing
inputs and Refine brief; users can proceed with a valid basic concept. A confirmed
75%+ review is remembered per room and new-design/precise mode on this device;
below 75% it reminds again. Cancel/Refine sends no request or review acknowledgement.
Paid confirmation and required photo/correction/scope guards stay intact. Precise
corrections do not require style/palette extras. Setup and Live share the guidance
and return to their relevant controls. This is coverage, not output confidence;
paid analysis, provider choice and extra photos earn no points. Source/desktop
only; published APK 1.0.16 remains unchanged.
All **342 tests pass**, analysis is clean (11.1s), and Chrome release compilation
passes (61.9s). Mock requests verify the guidance/consent/save paths without paid AI.

**Lighting and terminology, 22 November — source `50196e8c85`:** selected lighting
updates and full-room briefs explicitly replace visible unprotected main fittings;
supplementary strip/under-vanity lighting alone is insufficient. Keep/protected
fittings and requests limited to accent lighting take priority; unseen fittings
are not invented. Analysis separates main fittings/locations from accent lighting.
Shared analysis/generation guidance explains regional English synonyms without
equating the basin bowl with the whole vanity unit or rewriting user instructions.
This is prompt clarification, not verified output compliance. UI remains English-only,
without a locale selector or translated string bundles. Published APK 1.0.16 is unchanged.
All **335 tests pass**, analysis is clean (12.7s), and Chrome release build passes
(56.0s). These verify prompt scope, not generated-image adherence.

**Main navigation follow-up, 22 November — source `75ffe41898`:** bottom tabs are
Projects / Explore / Library, with Projects selected first. Settings uses the
top-right cog and its own page; returning preserves the previously selected main
tab. Contextual help and Explore's project shortcut follow the new order.
Published APK 1.0.16 remains unchanged; these changes are in source/desktop.

**Workspace follow-up, 22 November — source `c2d523f4c0` after APK 1.0.16:**
Generate stays pinned in all four tabs using one mounted, confirmed generation
session. Autosave is in More tools; pending/failed save states remain visible.
Compact palettes and ten-at-a-time style pages reduce scrolling without dropping
selections. Full room / Partial scope is saved in rooms, backups and generation
recipes. Full room supplies ordinary surface/fitting updates; saved Keep choices
and protections win, and its included-item controls are disabled. Partial requests
only selected/written changes; precise correction is independent. Fixed layout is
still the default. Analysis/prompt details start closed. Manual copy/import is
under Refine; completed batches open Ideas for review. **332 tests pass**. The
published APK remains 1.0.16, with its original checksum; this follow-up needs a
future requested package for phone acceptance. No paid generation or data reset.
Clean analysis (9.9s), Chrome release build (57.6s) and actual 390×844 browser
tab/pinned-action/pagination/Partial checks pass using only a public sample and
isolated profile. Desktop preview is current at http://localhost:7357.

**Requested APK, 21 November — 1.0.16+17:** all completed source features below
are now packaged, including recorded help, room deletion/recovery, tap-wall paint
and AI finishing handoff. **327 tests pass**, analysis is clean and Android release
compilation passes (20.4s after corrected assets). Native testing found browser
video timestamp incompatibility; all seven clips now use standard silent H.264
baseline MP4s with verified duration/decode. Signature, A icon, public-only assets,
restricted sharing and 64-bit ELF/ZIP 16KB alignment pass. Physical S21 and actual
16KB-runtime acceptance remain; no paid provider calls or real project edits.
The final APK installs/launches on the read-only API 37 emulator (4KB pages),
retaining existing project metadata. Its help clip plays advancing frames with
correct 27s duration; pause, actual seek to 25s, fullscreen and written fallback
pass. Desktop rebuild (66.3s) and actual playback/seek checks also pass at the
same localhost:7357 address with an isolated test profile.

**Public launch assessment, 21 November:** a working controlled-beta product,
not yet a production-ready Google Play release. The user has no Play Console
account yet. Code inspection confirms example package ID/debug signing, no public
privacy-policy entry, no connected in-app offensive-output reporting, no billing/
entitlement integration and incomplete permanent-delete/OS-backup decisions. Latest
phone acceptance, native 16KB runtime verification, real-provider comparisons and release
listing assets remain. Target SDK 36, Android Keystore keys, consent, metadata-stripped
AI image copies and portable backups are already present. All 327 existing tests
pass; this audit made no runtime changes or additional test/paid-API claim.
Use [the launch gates](CODEX_NEXT_STEPS.md#public-launch-review--21-november-2026)
instead of treating the whole future feature backlog as necessary for v1.
The owner now prefers account registration/payment after release-candidate polish.
Apple is not release-ready: its project/plugins exist, but Save/Open, image export/
share, native feedback and persistent Keychain support are missing or Android-only.
No Mac/iPhone build has been verified. Personal feedback email should remain on a
receiver service; a separate public support contact is required for Play.

**Desktop refresh, 21 November:** current shared source `aba3ee136c` is rebuilt
and served at **http://localhost:7357** in release mode (51.2s). All **327 tests
pass**, including a new real HTTP check for full/HEAD/range responses and exclusion
of files outside the public web bundle; analysis is clean. Eight focused responsive
workspace checks also pass. At 1440px, an isolated Chrome profile confirms the
served source, Settings/help navigation, play/pause, accurate duration, near-end
seek, full-screen round trip and written fallback. The earlier Flutter development
server could play fragmented MP4s but could not reliably seek; the release launcher
now builds then serves the public bundle with byte ranges and no-store caching.
Flutter engine assets are served locally. The same hostname/port/profile and app
store names are preserved; no customer browser/project data or paid AI was used.
Native Windows packaging remains a later stage; the subsequent requested 1.0.16
APK includes these shared features.

**Source follow-up, 21 November, after APK 1.0.15:** recorded walkthroughs now
replace the default text-first presentation (seven bundled MP4s, eight guides;
real app widgets with fictional data and clearly simulated AI/camera/file pickers).
Playback includes seek/full screen/background pause, retry and Read steps.
Room deletion requires the displayed room name; Undo and Deleted rooms restore
all retained work. Backups include deleted rooms. Live type changes save even
with autosave off, and legacy type labels produce Kitchen (Live), etc.
Local paint defaults to tap-selection then colour, with persistent selected/all
layer deletion. Its colour/edge heuristic is not semantic wall segmentation;
review boundaries, especially on similar adjacent surfaces. Outside-mask output
pixels remain unchanged. Feedback still needs the owner's email/form URL.
**326 tests pass**, static analysis is clean, the Chrome release build passes
(78.9 seconds) and Android Kotlin/plugin compilation passes (2m 52s). Source
`aba3ee136c`. Seven MP4s pass Chrome metadata/decode/seek/timing probes; all public
walkthrough assets total 2,496,530 bytes. Local paint also offers **Finish with AI**:
save the rough preview, then review a colour-specific correction before generating.
Actual Chrome release playback passes Help navigation, play/pause, near-end seeking,
full-screen round trip and written fallback/disposal in a separate test profile.
Physical S21 playback/boundaries and real AI finishing quality remain unverified.
This source batch was subsequently packaged in requested APK 1.0.16; icon A stays.

**Confirmed icon update, 21 November — 1.0.15+16:** the user chose A for now.
The olive/cream room-and-sparkle mark is applied to Android adaptive/legacy/themed
launcher resources, web icons, the startup screen and app header. All 40 generated
assets match the reviewed A candidate. iOS/macOS/Windows icon files are updated;
those native builds remain unverified. **315 tests pass**, icon export passes, analysis is clean, and Chrome/Android release builds pass (138.1/155.1 seconds). Existing projects, app ID,
signing identity and connection settings are preserved. Source `ce6b2da600`.

**21 November — requested APK 1.0.14+15:** local wall paint now has manual
polygon/brush/erase selection, per-wall colours, shading approximation, Undo/Redo,
comparison, autosaved drafts and editable version recipes in plain/protected
project copies. Lossless output preserves unselected pixels; originals/baselines
are unchanged. No provider calls or key are needed. Japanese, Italian, Moroccan
and Indian bring the style catalogue to 23, with a regional-influences picker.
Feedback in Help/Settings is also included; delivery needs the owner's email/URL.
**315 tests pass**, analysis is clean, and Chrome/Android release builds pass (111.2/234.8 seconds). Icons remain unchanged; physical S21 acceptance remains.

**Verified source update, 20 November:** Open/resume conflict handling, per-version
settings snapshots/reuse and startup loading/Retry pass regression tests.
**All 296 tests pass**, static analysis is clean and the final release web build
passes (102.4 seconds). Android 1.0.13+14 built in 145.5 seconds from source
`f69772aaa0`; package identity, signing, permissions and bundled files are verified.
Existing platform icons remain unchanged.

Six earlier alternatives remain under `output/design-review/icon-refinements/`;
A is now confirmed and applied for the current test build.
Preview generation uses local vector artwork, without a model key or paid AI call.
The remaining limits below distinguish completed source from device acceptance.

Audited 19 November 2026 (Australia/Sydney) against the project brief, the
conversation and actual source through `a948da0`. This replaces superseded
implementation diaries. The product brief is unchanged.

**Assessment: a working private Android-first beta, with important gaps in
precision enforcement, persistent file linkage and larger-project performance.** Keep the
existing app and Focus Canvas interface; a rewrite is not justified.

## 20 November follow-up — included in requested 1.0.13

AI settings is now the first clearly labelled expandable card with connection
status. App appearance is a matching collapsed card below Home cover/Storage.
Saved designs have a recoverable Delete action beside crop/markup/compare;
originals remain protected and an approved baseline must be replaced before deletion.

Refine shows New design / Precise correction directly. Both allow 1/2/3 outputs:
whole-room concepts versus variations of the specified correction. The new
optional `precisionConceptCount` preference defaults to one for older projects,
separately from the whole-room count, and survives autosave/backups. Selecting
three whole-room ideas therefore does not silently turn an older correction
into three paid requests. Live camera still confirms one preview at a time.

New design briefs with few/no comments now explicitly ask for substantial
coordinated changes within the permitted scope. Analysis prompt-writing no
longer defaults to a conservative near-copy for those requests. Precise corrections
keep narrow instructions. These are improved requests, not measured quality guarantees.

New direct OpenAI connections prefer available GPT Image 2.6 Sunburst at medium
quality. Saved model/quality choices are preserved. Room design / Quick ideas /
Final detail presets change local settings only and use available account models;
generation remains separately confirmed. Gemini is also implemented as a direct
provider with a separate Google key: Nano Banana 2.1 defaults to 2K; Final detail
prefers available Nano Banana Pro/4K. Curated recommendations can be viewed
without a key. Provider switches preserve separate keys and model preferences;
Android restores the selected provider without startup requests. Gemini analysis
uses an available supported vision model and records Gemini provenance. Claude
vision is for analysis, not image output, and has no adapter in this app.
Verified account model lists now survive restart. Older saved connections retain
their known selected model; Refresh available models checks access without sending
photos or re-entering the saved key, and never silently changes a valid selection.

All **296 tests passed** and static analysis is clean. The final release web build
passed in 102.4 seconds. Walkthrough UI is shared Flutter code; physical
phone acceptance remains pending the requested package.
Seventeen new tests cover Gemini transport, key isolation/switching, session-key
expiry, offline restore, safe errors and provider-specific consent. All responses
were synthetic; no paid provider call was made. The preceding Chrome test iframe
stalled before tests; browser
interaction acceptance remains. No paid app API call was made. The requested
1.0.13 includes these changes; installed 1.0.12 does not. The user confirmed RenoVision;
Android/web/Flutter display labels are updated in source while the package ID and
storage stay unchanged. A second board of six different icons was generated with
built-in imagegen. The user's latest mark prefers first-board A (RenoVision olive
room outline and sparkle) so far; dedicated launcher artwork remains pending.

Help dialogs now link to Sample walkthroughs: Camera & photos groups Photos,
Camera and Live view; Design & refine, Image tools & compare and Save & reopen
complete the six guides. Fictional kitchen examples run without a key or camera
and make no AI/project changes. Four new tests cover navigation, returning to an
existing project without writes, small phones, landscape and 180% text size.
Compare AI models is the seventh guide, also linked from AI settings. It explains
fair manual comparisons and makes clear the four core image models are an unranked
shortlist. No paid benchmark, saved rating system or automatic ranking is present.
AI settings also offers Use fixed brief for model tests: one-output requests skip
the usual rotating concept directions. The switch is opt-in and resets off after
restart; multi-output attempts are blocked before payment. Photos must still be
reselected consistently by the tester. Normal saved room choices stay unchanged.
The comparison follow-up adds four tests for guide/settings preservation, exact
prompts across attempts, repeat requests from the original and the pre-send
multi-output guard. Live Gemini quality/access and phone acceptance remain pending.

Live naming correction: generic saved Live names and new automatic room-picker
names display the actual selected type, e.g. **Bedroom (Live)** / **Kitchen (Live)**,
not the literal word Room. They follow a later type change. An optional
`automaticLiveName` flag preserves this behaviour through saves/restores without
rewriting stored names; explicit renaming clears it. Unknown types show
Unspecified (Live) until confirmed. Existing custom names/photos are preserved.

## Source versus installed app

| Item | Verified position |
| --- | --- |
| Latest existing APK | **1.0.18+19**, source stamp `e0ef2fa1ee`; `output/mobile-test/renovision-test-1.0.18.apk`, also `renovision-test.apk` |
| APK contents | Focus Canvas, embedded camera, manual same-view overlay, Live design and all completed shared features through source `e0ef2fa1ee` |
| New in 1.0.13 | AI settings discovery, visible delete, 1/2/3 correction choices, creative prompts, typed Live names, OpenAI/Gemini presets, seven help guides, fixed-brief tests, Open/resume/conflict handling, saved recipes/reuse/refine, startup Retry, Save image / Share creation |
| New in 1.0.14 | Local paint and editable layers, regional style choices, saved feedback drafts/copy and optional contact handoff |
| New in 1.0.15 | Confirmed A icon, consistent launcher/startup/header/web branding; same app identity and storage |
| New in 1.0.16 | Recorded help with corrected native video timing, typed room deletion/recovery, legacy/immediate-save Live names, tap-wall recolouring, persistent wall deletion and save-then-review AI finishing |
| New in 1.0.17 | Pinned generation/readiness, compact options and navigation, fuller analysis/lighting direction, wall/floor/splashback tile previews and polish handoff, authorised kitchen replay/practice project, prepared tester invitations and display-label cleanup |
| New in 1.0.18 | Automatic design proposals, stronger brief, retained keys, visible Autosave, Save/Save as, focused updates/project look reuse, tile/grout/coverage controls, corrected and reviewed finish polish, navigation restore and updated help |
| Last APK checks | **401 tests pass**, clean analysis and release Android build pass; matching 1.0.17 certificate, olive/cream icon, public assets, private-file exclusion and 64-bit ELF/ZIP 16KB alignment verified |
| Earlier audit | Reviewed code and 11 rendered screens; documentation and private-export ignore correction only. One temporary fixture-rendering test passed. The subsequent requested APK build made no paid AI call or data migration |
| Real user evidence | User reports successful phone installation, direct AI analysis/generation, good generated designs, project auto-reload and useful comparison/camera overlay. This does not validate every newer source change |

APK SHA256:
`05D93CEB4BC5BEB77677C2E2B452F47745B427842DCB94229328B91446262A8E`.
Size: 85,845,891 bytes. Signature matches 1.0.17; its checksum and rollback
packages remain unchanged. Camera hardware is optional, ARM64 is included, and
no microphone/storage-write permission or private project/credential files are
bundled. Its release-mode build uses the development signing key and example
application ID; it is a private-test package. S21 acceptance remains.

## Features present in the code

Implemented means code exists. Mocked tests and rendered layouts do not establish
provider quality, physical-camera behaviour or durable storage on every device.

| Area | What exists | Limits / unfinished work |
| --- | --- | --- |
| Projects and rooms | Local projects/rooms, rename, continue last room, saved setup progress, immutable originals; typed room deletion, Undo/persistent recovery, deleted-room backup support | Project deletion and permanent storage cleanup remain |
| Room catalogue | 42 home/utility/outdoor types, categories/search/custom names; compact photo-backed main types | Six sample images cover five main room types, not every room/style |
| Design direction | 23 styles, 12 palettes, custom text, blending/separate comparisons; Modern/Contemporary combined; expandable regional choices include Japanese/Italian/Moroccan/Indian | More illustrated samples and real-model quality comparisons remain |
| Guided start | Photos → Direction → Analyse/review → Final options; Finish later resumes | Room identification is not a structured AI result that automatically fills the room selector |
| Photo entry | Phone camera, gallery/multiple-photo import, embedded live preview, primary view and additional angles | Up to six original room views; reference images have no separate inspiration/material/sketch role |
| Room scope | Whole-room defaults coordinate surfaces, fittings/appliances, lighting and loose-clutter removal; optional room-specific Keep/Replace and precise correction | Fixed uncertain fittings need explicit instructions; AI compliance is not guaranteed |
| Local paint/material editing | Tap/outline wall, floor or splashback; reusable masks/layers, patterns, imported tile samples, reviewed four-corner perspective, separate tile/grout swatches/custom hex, size/angle/coverage, delete one/all, undo/redo, compare, source-bound drafts and lossless PNG versions; plain/protected copies; reviewed AI polish | Heuristic boundaries need review; no semantic planes/measured scale, dedicated wallpaper workflow or cabinetry tool; preview up to 1000px, source up to 24MP; phone latency/edge acceptance pending |
| AI analysis | Confirmed working photo plus context angles; fuller visible inventory/questions/editable brief; matching observations automatically inform New design across preference changes; optional AI-written brief stays reviewable | Different working image/view set needs fresh facts; optional AI-written brief still uses strict context freshness; no verified geometry, automatic quality critique or segmentation |
| Prompt preparation | Offline deterministic fallback, AI-written prompt option, preview/copy, current requirements/protected features, correct working/supporting-image roles | Copying text does not attach photos or automatically return external results |
| In-app AI | OpenAI/Gemini direct HTTPS with separate personal keys and saved model choices; curated image recommendations; optional OpenAI laptop relay; confirmation, progress stages/elapsed time, storage-only result retry | Gemini live account/image quality acceptance pending; no Claude/Bedrock adapter, in-flight paid-job cancellation, actual billed-cost meter or automatic output critique |
| Multiple concepts | One/two/three sequential requests from a frozen source; distinct specified material/design directions; partial successes saved | Strong difference is requested, not measured. Only exact-byte duplicate detection, no semantic diversity scoring |
| Refinement/history | Saved result selection/corrections, branches/parents, exact prompt and input IDs, immutable settings/analysis/model/quality snapshot; Saved settings / Use these settings / Refine this design; favourites/reject/approval | Older/manual/editor versions can lack a recipe; deleted source references must be restored before reuse; no automatic exact-request replay |
| Image viewing/export | Full-screen zoom/pan/pinch, landscape, before/after slider; Save image / Share creation; Android 10+ Gallery, older chooser, native share sheet; Chrome sharing/download fallback | Native/browser acceptance pending; no saved image rotation or comparison/overlay composites; sharing exports pixels only, not editable history |
| Crop/annotation | Resizable/movable crop, pen/line/arrow/rectangle/ellipse/note, colours/widths, select/move/remove and undo/redo; saved as a new reference | No enforced mask, full-frame compositing or persisted editable annotation geometry |
| Design deletion | Recoverable deletion, undo/restore, protected baseline handling | No permanent purge or comprehensive photo/storage manager |
| Camera renovation | Embedded preview/capture, saved-view comparison, manually aligned opacity/slider overlay | A flat image for a matching viewpoint; no camera-pose/depth tracking |
| Live design | Consent → one automatic reference capture/analysis → Room/style/Palette/Brief → confirmed generation → saved preview over camera → Continue to refine | Model latency remains; no continuous room scan, instant video transformation, moving-view redesign or composite/video export |
| Autosave | Debounced drafts, compact visible Auto slider/tap help, manual save, save on normal exit, pending-request guards; connected Chrome working-file writes during the session | Process termination can interrupt pending writes; no journaled crash/corruption recovery or durable external-file linkage across restarts |
| Project files | Portable rooms/photos/designs/choices/history/recipes; Open preserves IDs, resumes unchanged matching work and offers Keep local / Open file as copy for conflicts; Restore copy is independent | Browser linkage is session-only; Android does not retain an overwrite destination; no divergent-revision merge |
| Appearance/help | Focus Canvas B, pinned preview and Room/Style/Refine/Ideas controls, desktop split view, contextual toolbars, compact text, tap/hover help with eight offline guides/seven recorded app workflows, stock/user-selectable home cover, five saved app themes | Native video/phone accessibility acceptance remains; demo AI/camera/file pickers are simulated; themes are separate from renovation palettes |
| Storage/privacy | Actual local storage/origin details, diagnostics; optional password-protected portable backup; Android encrypted API-key storage | Local photo/metadata database is not encrypted by the app; OS backup policy needs an explicit decision |
| Feedback | Included in 1.0.14: Help/Settings form, issue/feature categories, saved local draft, report preview/copy, optional build/platform and email/form handoff hooks | Contact destination pending; no submission backend, receipt confirmation, ticket history, voting or screenshot attachments |

## Corrections and incomplete requirements

### 1. Open/resume fixed; persistent file linkage remains

Open now validates the portable file and preserves its project/room/version/photo
IDs. Unchanged matching content resumes the existing project without duplication.
Divergent local/file revisions offer Keep local / Open file as copy / Cancel.
No existing revision is silently replaced or merged. Restore copy deliberately
remaps IDs for independent work, including saved-analysis references.
First imports publish the project last and roll back only newly staged records
on failure. Previously created duplicates are not automatically consolidated.

Chrome can reconnect a selected plain file on Open and update it during that
session. A divergent copy is not linked to the original file, and protected
backups never acquire a plaintext save link. Android still uses Create/Open
Document actions without persistent URI linkage. Same-destination Save across
restarts and comprehensive crash recovery remain unfinished.

### 2. Saved generation recipes implemented; legacy limits remain

New in-app AI generations capture detached palette/styles/scope/Keep-Replace,
protected features, brief/correction/mode/counts, saved analysis and provider/
model/quality/concept direction. Versions already retain the exact final prompt
and source/supporting IDs. Snapshot changes cannot mutate earlier history;
only allow-listed design fields enter the recipe, with no connection credentials.

History offers Saved settings, Use these settings and Refine this design. Reuse
keeps the original source; refine uses the selected result and precision mode.
It preserves the approved baseline and restores model/quality only where supported
by the connected provider. Legacy/manual/editor versions may lack recipes and are
labelled honestly. Missing/deleted source references need recovery first; stale
analysis can still need review. Exact paid request replay is not implemented.

### 3. Precision remains guidance rather than enforcement

Local paint is implemented in 1.0.14: reusable manual selections and colour trials
without regenerating the room. Its full-frame PNG compositor preserves pixels
outside the selected area in the oriented source frame. It does not remove objects
or infer missing geometry. Local tile patterns, imported samples and reviewed
four-corner perspective share these masks. Dedicated wallpaper and semantic planes
remain later work. Existing
AI prompt palettes and text analysis are not image-edit masks.

The OpenAI edit request contains images and a prompt, with no mask.
Crop/markup creates a flattened reference image; there is no stored region model,
mask transport, AI-result compositor or detection of changes outside the selection.
A prompt saying "keep the window" is useful but not a pixel lock. This is the
largest gap against the brief's controlled-editing differentiation.

### 4. Analysis should separate photo facts from design preferences

The 22 November follow-up separates photo matching from brief-context matching.
New designs automatically use observations only when working and supporting
image IDs match; style/palette/brief changes do not require reanalysing those
photos. The optional AI-written prompt retains its strict context guard, so it
must be reviewed/reanalysed or switched off after preferences change. Precise
corrections do not automatically inherit whole-room facts, protecting the approved
image from old-finish descriptions. Live already reuses its matching reference.
Observation quality and first-result design quality still need real model tests.

### 5. Reliability and speed need measured larger-project tests

`main.dart` now paints startup before opening the same existing Hive boxes, with
a visible loading state and non-destructive Retry on failure. Photo bytes still
live in an eager box; a growing library can affect startup/memory. Native image preparation
and crypto use background work, but browser decode/resize/export work can still
block its UI thread. Workspace version thumbnails are eager and inactive control
tabs stay mounted. Add timing/memory measurements, journaled recovery
and bounded image loading before a storage migration. No general speed promise
has been verified on large real projects.

### 6. Camera ambitions need a separate milestone

The automatic capture/analyse/generate/overlay flow exists. It is not a spatial
scan or tracked AR. Moving the camera does not render the approved room from a
new angle. Future work includes tracking/alignment, occlusion, persistent room
geometry, bounded paid sessions, and saving an overlay composite. Keep the
working same-view path and label its limits honestly.

## Design assessment

The chosen Focus Canvas visual direction is coherent: warm panels, large images,
consistent toolbars, compact room tiles and a useful desktop split. Keep it.
The most useful next improvements are in information priority:

- Returning users: Continue and saved projects before the large discovery area.
- Room: one active-image/baseline header; avoid repeating strip/dropdown/status.
- Style: selected styles and palette in a compact summary; full choices in a picker.
- Refine: visibly distinguish creating alternatives from correcting a selected image.
- Ideas: saved versions and selection first; manual copy/import as secondary tools.
- Settings: project-specific files belong to the selected project; avoid a growing
  list of repeated export panels. Help must work by tapping on phones.

The first-view Refine controls already fit well. Do not reduce every font again
to solve hierarchy problems. Check contrast, touch sizes, keyboard, landscape,
screen readers and enlarged text on the actual phone. Full evidence and proposals:
[product/design audit](docs/PRODUCT_NOTES.md#whole-project-design-audit--19-november-2026).

## Storage and release boundaries

- Existing Hive boxes/IDs, originals, recovered projects, browser profiles and AI
  settings were preserved. No actual customer records were opened by the fixture audit.
- Plain `.renovision.json` files include private photos/metadata. Protected
  `.renovision` copies encrypt the export using AES-256-GCM and password derivation;
  they do not encrypt existing local databases. Both extensions are ignored by Git.
- Android protects the API key with Keystore and excludes its secret preference
  from OS backup. Other app data is not explicitly excluded by those backup rules;
  review OS-managed backup/transfer disclosure. No app-managed cloud sync exists.
- The personal-key test route works without a laptop. A future shared-credit
  commercial product needs its own backend, usage enforcement and billing design.
- Production application ID/name/icon/signing, privacy policy, account/credit
  handling, store submission and iOS verification are unfinished. These do not
  block the current private prototype; it is not ready for public release.

## Verification and next action

The audit checked source, tests/logs, platform files, the brief and conversation.
Eleven fixture screens were rendered at 390×844 phone / 1440×900 desktop using
real view metrics and fonts; outputs are private under `output/design-audit/`.
They are layout evidence, not an interactive Chrome/S21 acceptance run.
After the audit, all 296 tests and static analysis were rerun successfully for
the requested 1.0.13 update; final web compilation passed in 102.4 seconds.
These are automated source/build checks, not a physical-device acceptance run.

See [the ordered task list](CODEX_NEXT_STEPS.md) and
[testing/storage instructions](docs/TESTING_GUIDE.md). Validate the requested
1.0.15 update on the S21 before claiming device acceptance.
Build further phone packages only when requested.
