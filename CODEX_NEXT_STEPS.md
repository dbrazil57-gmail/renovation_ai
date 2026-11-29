# RenoImagineAI next steps

## Android test release 1.0.22 - 29 November 2026

- [x] Owner confirms all current Chrome changes tested. Package the same source
  e9a0ed5890 as 1.0.22+23, with private mode explicit and Free/Standard/Off enabled.
  Use one APK; keep normal projects separate from persistent tier-test projects.
- [x] Pass all 549 tests and static analysis. Verify matching package/signature,
  version, optional camera/internet permissions, current public assets, private
  file exclusion, backup-disabled manifest and 16KB native/ZIP alignment.
- [x] Native emulator: update 1.0.21 in place, activate Free then Standard, return
  Off to normal storage and restart. Both existing projects and image usage
  history survive. No uninstall, storage reset, real AI call or purchase.
- [x] Preserve the 12 earlier APK files. Publish the versioned APK and checksum,
  and update the usual latest alias. SHA256:
  F4C3E907607CFA9A207A209248DF3B80E91E015EFA0BAC59CD2B64AEE03374A5.
- [ ] Owner S21 acceptance: install over existing app, test tier switching and
  current selection/editor/workflow changes. Camera/provider testing stays on
  the physical phone; simulator success does not complete this acceptance.
- [ ] Paid release is not turnkey: finish official Samsung SDK/product setup,
  production HTTPS receipt/subscription verification, terms/pricing, signing and
  purchase/renewal/cancellation/recovery tests. A seller-account link alone is
  insufficient. Public builds must hide/reject the private tier simulator.

## Consistent information screens - 29 November 2026

- [x] Audit information icons and toolbar Help. Replace dense explanations with
  short headed sections, selectable 13-point text, paragraph spacing and concise
  hover summaries. Forward the same sections through toolbar overflow.
- [x] Cover saving, navigation/setup, palette/styles/scope, AI/key/usage,
  viewer/compare/crop/markup, Australian context and version history. Apply compact
  formatting to saved settings, storage/privacy, plan details and brief review.
  Make the private tier information icon tappable on phones.
- [x] Pass the main 125-check suite and a 58-check follow-up suite, including
  enlarged-text phone/desktop and overflow paths. Visually inspect two disposable
  phone captures; static analysis is clean. Chrome source e9a0ed5890 is verified
  at localhost:7357. Preserve data, prompts and access rules; no new APK.
- [x] Owner reports current Chrome changes tested. Included in requested APK 1.0.22.

## Short room-first design names - 29 November 2026

- [x] Replace generic AI renovation labels on new results with the short room
  type: Kitchen concept, Kitchen update, Kitchen correction or Kitchen finish
  polish. Retain Live, option numbers and style/direction where applicable.
- [x] Preserve existing saved titles, data and AI prompts. Pass all 60 existing
  setup/concept/refinement/Live checks and static analysis. Chrome source
  b2feeca19d is HTTP-verified at the same localhost:7357. No new APK.
- [x] Owner reports current Chrome changes tested. Included in requested APK 1.0.22.

## Free limits, restored tools and bounded selection - 29 November 2026

- [x] Grey out Create project at the active project limit, with a readable reason.
  Check quotas before naming a project/room or opening a native picker. Grey out
  new room camera/photo/Live actions in Projects and Rooms and spaces when full.
- [x] Explain the chosen-original allowance beside restricted room photo actions.
  React immediately to Free/Standard changes; preserve existing work, editing,
  same-original recovery and the installation ledger. Keep store write guards.
- [x] Replace the Add area switch with Select / + Add / − Remove. Tapping Remove
  subtracts a region from the selection; Add puts it back. Preserve outlines,
  tile perspective, original pixels, saved drafts and Undo/Redo.
- [x] Restore the compact visible tool row beside Select / + Add / − Remove.
  Keep only boundary sensitivity and Grow under Advanced; closing it keeps the
  active tool. Directional arrows and duplicate history buttons stay removed.
- [x] Tighten automatic edges with sustained contours, short-gap closure and
  photo-noise filtering. Pass weak/broken frame and real kitchen/bedroom checks.
  Similar surfaces without a visible border can still merge.
- [x] Add exact − Remove / Outline exclusions independent of colour matching.
  Preserve the rest of the selection, tile perspective, saved drafts and Undo.
- [x] Make information readable with smaller paragraphs and short headings.
- [x] Refresh Help > Selecting difficult surfaces (51s) showing real tap/add/remove,
  sensitivity, Grow, Undo, exact Outline removal and Brush/Erase. Refresh basic paint (28.7s).
  Validate both H.264 MP4s through full decode. Only disposable sample data is used.
- [x] Earlier 91 checks covered Free/Standard gates, camera/photo paths and help.
  Pass all 53 affected paint/selection/help/playback checks plus both refreshed recording
  flows; static analysis is clean. Chrome release source 02fddc29de and video
  byte-range playback are HTTP-verified at localhost:7357.
  No owner data reset, real AI charge, checkout or APK build.
- [x] Owner reports Chrome acceptance of Free quotas, selection, information and
  help updates. Included in requested APK 1.0.22; S21 acceptance remains above.

## Select / Finish workflow and shaped growth - 29 November 2026

- [x] Keep taps, added patches and completed/cancelled tile outlines in Select.
  Advance only when Finish is selected. Keep boundary/sensitivity/growth and
  full tile outlines in Select; retain the Add area switch and expanded controls.
- [x] Replace the outline's linked-node icon with a polygon. In Finish, image
  gestures pan/zoom rather than replacing the selected surface.
- [x] Add rounded growth following an irregular automatic-selection mask through
  Flutter's compute path. Retain directional arrows under Advanced and Undo/Redo.
  Growth expands reviewed pixels; it does not detect semantic wall boundaries.
- [x] Put opacity under Blend with original (advanced). Start new surfaces at
  100%; retain saved opacity. Use colour selection for lighter/darker finishes.
- [x] Verify affected paint, selection, refinement and saved-page checks; static
  analysis is clean. Chrome release source: 3d8f7325b5. No new APK requested.
- [x] Owner reports current Chrome changes tested. Included in requested APK 1.0.22.

## Selectable deletion confirmation names - 29 November 2026

- [x] Make the exact room/project name selectable above its confirmation field,
  including permanent archive cleanup, so it can be copied and pasted.
- [x] Pass 19 existing room/project/archive checks and static analysis. Exact-name
  confirmation and backup/recovery choices remain. Chrome source: 75f90474bd.

## Clear paint / tile finish selection - 29 November 2026

- [x] Show each surface's current finish beneath its name. Replace tile action
  shortcuts with selected Paint / Wall tiles / Splashback tiles choices;
  retain the bathroom/shower options where applicable.
- [x] Switch the same selected area back to Paint without clearing its outline,
  colour, custom name or other layers. Derive the active choice from the saved
  finish, including after reopening and Undo/Redo. No AI request is involved.
- [x] Pass all 26 paint/selection tests, including two new finish-switching
  regressions, saved draft round trips and small-screen/enlarged-text layouts.
  Static analysis is clean. Chrome release source: 5b18eae2fb.
- [x] Owner reports current Chrome changes tested. Included in requested APK 1.0.22.

## Original-photo workspace default - 29 November 2026

- [x] Clicking Original or another room-photo source now selects the Room tab
  and New design mode, including when Original was already selected in Style.
  Generated/local design selection keeps its existing refinement behaviour.
- [x] Pass 16 focused source-selection, workflow and workspace-feedback tests;
  static analysis is clean. Release web source 176953bfd0 builds and is
  HTTP-verified at the same localhost:7357. No APK requested or built.

## Saved images, Free editing and Home - 29 November 2026

- [x] Replace setup's transient generation previews with a storage-backed gallery
  on all four steps. Keep active multi-image generation mounted while results
  arrive. Preserve selected preview/model/usage details on the final step.
- [x] Tap a saved result or Edit this design to leave setup for its full editor.
  Normal room entry opens saved results instead of resuming unfinished step four;
  guided setup remains available explicitly. Returning from setup selects the
  requested result in the existing workspace.
- [x] Keep Free paint/crop/markup available. Bind old generated/cropped results to
  their immutable original through saved version ancestry, rather than counting
  each result as another original. Repair an earlier misbound result only when
  that same-photo ancestry is available; do not reset another-photo allowance.
- [x] Home still requires successful local saving, but a failed linked project
  file no longer prevents returning to Projects. Keep failed-export status and
  images for retry. Home stays in the current normal/tier-testing workspace.
- [x] Pass focused generation/navigation/crop-save/paint/Home and ancestry checks
  using synthetic images. All 530 tests and static analysis pass. Chrome release
  source 5f6d838820 is built and HTTP-verified at the existing localhost:7357.
  The phone APK checksum is unchanged; no owner storage was reset.
- [x] Owner reports current Chrome changes tested. Included in requested APK 1.0.22.

## Private tier simulator - 29 November 2026

- [x] Add Settings > Tier testing with Off/Free/Standard pill in private builds.
  Free applies real quota/photo/feature checks; Standard unlocks those tools
  without a Samsung transaction, signed grant or hosted access request.
- [x] Keep normal projects separate using dedicated persistent test record/photo
  boxes. Off returns to normal projects. A small banner labels every test screen.
- [x] Preserve Free's chosen-photo lock across switching/reopening. Retain test
  projects/designs on downgrade. Copy normal AI credentials into session memory
  only; test key removal cannot delete the normal stored key.
- [x] Reject simulation in licensed/unknown builds, including forged preferences.
  Block switching during AI work; save drafts/files before leaving via Off.
- [x] Pass nine new policy/navigation/persistence/key-isolation tests, including
  320px phone controls. All 524 tests and static analysis pass. Release Chrome
  source 3ab82b773e builds and is HTTP-verified at the same localhost:7357.
- [ ] Real phone acceptance when the owner next requests an APK; no separate
  app package or uninstall is needed. Samsung purchase/expiry/refund acceptance
  stays separate from feature simulation.

## Free / Standard permissions - 29 November 2026

- [x] Owner chooses permanent limited Free plus paid Standard in the same app.
  Default limits are one active project/room and one chosen original photo;
  owner can configure limits in release policy, not an editable user setting.
- [x] Confirm after discussion: deletion/archive/name/type changes do NOT reset
  the chosen-photo allowance. Free allows multiple models/concepts/refinements
  of that photo. No additional feature packs offered at launch.
- [x] Add signed feature/add-on IDs, independent expiry and quota claims, store
  guards before AI/provider work, readable locked sections and plan information.
  Preserve received AI results and existing viewing/export after access expires.
- [x] Save Free project installation marker. Same installation can reopen;
  another installation can view/export but needs Standard for creative work.
  Restore/copy/merge cannot grant a purchased entitlement. No hardware IDs.
- [x] Add Free deletion warnings and optional backup before room removal.
  Keep recoverable deletion distinct from permanent cleanup; retain allowance.
- [x] Disable Android automatic backup and device transfer of private data;
  a normal uninstall removes private data/keys/allowance. Exported files and
  gallery originals are outside uninstall; updates retain existing local data.
- [x] All 515 Flutter tests and static analysis pass. Android manifest/resource
  tasks pass without packaging an APK. Release web source 552379c0f9 builds and
  is HTTP-verified at the same localhost:7357. Existing APK checksum is unchanged.
- [ ] Public release still needs approved Samsung seller route, SDK/products,
  actual HTTPS receipt verification/recovery, price/renewal terms, production
  signing and public support/privacy destinations. No paid unlock is live.
- [ ] Next requested APK: test in-place upgrade and, ONLY on a disposable
  installation after exporting a backup, uninstall/reinstall behaviour.

## Samsung account follow-up - 29 November 2026

- [x] Owner reports a personal Developer account is created. Recheck official
  seller/IAP requirements and inspect the actual client/native implementation;
  add [account-to-release steps](docs/GOOGLE_PLAY_RELEASE.md#personal-account-to-samsung-release---29-november-2026)
  and app/portal matching requirements to the existing release guide.
- [x] Owner enters Seller Portal and reaches Financial Information. Explain the
  screenshot's USD 150 default/USD 50 minimum remittance as an earnings payout
  threshold, not a fee/deposit. No financial details or settings are changed here.
- [x] Owner provides the explicit portal warning: Private Commercial is Watch-only;
  Android needs Corporate Commercial Distribution Seller. Record that Yes opens
  the request process, not proof of approval or individual-business eligibility.
- [x] Owner supplies Android FAQ: D-U-N-S is mandatory even for free apps, with
  no conversion bypass. Correct the earlier alternative-document suggestion.
  Owner has no ABN; verify the free eligible-ABN process and Equifax's direct
  sole-trader D-U-N-S route (ABN/address evidence, about 30 days; fee unconfirmed).
- [x] Clarify commercial approval is not a paid Samsung membership: official FAQ
  lists no signup/annual publishing fee and current 80% developer share on net
  app/item sales, 85% subscriptions. Separate Samsung's category from Australian
  company incorporation; sole-trader D-U-N-S issuance does not grant approval.
- [x] Read the linked application-registration FAQ from its public source:
  Android App ID is the APK package name, version/device data are auto-detected,
  store receipts are handled by Samsung and current draft icon/screenshots meet
  the cited media limits. Record these separately from mandatory seller approval.
- [ ] Owner confirm commercial approval/status and obtain Samsung's answer on
  accepting an Australian sole trader with an ABN/D-U-N-S under their legal name.
  Do not plan a D-U-N-S exception. Owner decides whether to pursue business
  registration after checking eligibility; no application or purchase authorised.
- [ ] After eligibility, agree production package/signing, trial/product terms,
  obtain the official SDK, register app/product IDs, and implement/test real IAP
  plus HTTPS access verification. No account access, purchase or deployment here.

## Rounded symbol-only About thumbnail - 29 November 2026

- [x] Fix the shared Help/Settings About card: rounded forest tile, inset
  artwork and vertical spacing. Owner then prefers the banner's camera/house
  symbol alone, since the readable name is already beside it; remove the tiny
  embedded words. Keep the full About dialog and launcher assets unchanged.
- [x] Pass 11 focused Help/Settings checks/captures and static analysis. Inspect
  actual Help rows and About dialogs at 390px, 320px/enlarged text and 1280px.
- [x] Build and HTTP-verify symbol-only thumbnail source 4f0b5d87dd at the same
  localhost:7357, superseding 7cb809d8c6. No new APK requested.
- [x] Owner asks for one-third smaller: reduce the tile 40px to 27px, radius 10px
  to 7px, inset 3px to 2px. Keep the banner, title and full About view unchanged.
  Pass 11 focused checks/captures and static analysis; inspect phone/enlarged/
  desktop layouts. Release web source is 48c72d13ff; no new APK requested.
- [x] HTTP-verify the smaller-thumbnail Chrome build at localhost:7357.

## Banner-only logo clarification - 29 November 2026

- [x] Owner clarifies: remove tiny embedded words from the banner logo, retaining
  the readable text alongside. Use the shared camera/house vector symbol at the
  existing 44px/36px size. Keep the full named logo in other branded areas.
- [x] Pass 21 focused checks including disposable phone/wide captures; static
  analysis is clean. Keep APK 1.0.21 unchanged; phone packaging waits for the
  next explicit request.
- [x] Build and HTTP-verify Chrome release source 96ddaa02a2 at localhost:7357.
  Verify the existing phone APK checksum is unchanged. No new APK requested.

## Day-end phone test release - 28 November 2026

- [x] Complete today's approved branding/theme/Australian-style/project-summary
  changes, current Help/store drafts and source/documentation review.
- [x] Build **1.0.21+22**, source **98453e610d**. Verify matching 1.0.20 signing
  and package identity, new label/icon, permissions, all current bundled assets,
  excluded private files and 16KB native/ZIP alignment. Preserve older APKs.
- [x] Update the existing Android emulator over 1.0.20 with no data clearing.
  Retain both projects, room counts, original photo and two sample designs;
  check Partial/empty-change readiness, new header/room summaries and About.
  Restart and recheck retained projects. Native screenshots inspected; no paid AI.
- [ ] Owner review [APK 1.0.21 acceptance](docs/TESTING_GUIDE.md#requested-apk-1021-acceptance)
  tomorrow. Install over the old app; do not uninstall or clear storage.

This completes today's local implementation, not public-store readiness. Seller
eligibility, official Samsung SDK/products, HTTPS licensing authority, final
trial/pricing terms, public support/privacy destinations and production signing
remain the explicit launch prerequisites below. No service or purchase is live.

## Approved named branding, banner and project summaries - 28 November 2026

- [x] Owner approves named camera/house preview. Apply the full-colour named icon
  with PHOTO-TO-DESIGN to platform launcher assets, using the shared vector paths
  and Flutter SDK Roboto raster rendering. Keep package IDs/signing/data unchanged.
- [x] Use the complete canonical image with contain sizing in the title banner,
  with readable name/descriptor alongside it, rather than the older symbol-only
  layout. Keep 44px (36px narrow) artwork and the existing 52px toolbar.
- [x] Add the full signature and both taglines to the opening progress panel and
  About, accessible from Settings and Help. Loading does not gain an artificial
  delay; opening/About stay scrollable on short screens and preserve navigation.
- [x] Saved projects show room count plus up to three newest active room names,
  followed by a separate +N more count. Names truncate at two lines; the extra
  count remains visible. Deleted rooms are excluded; no new recency data is stored.
- [x] Pass the full 501-test suite, 30 final focused UI/capture checks, seven final
  recording runs and six Help checks. Inspect phone/wide opening/About/main
  captures; refresh all seven Help clips and verify full decode. Static analysis,
  Android Kotlin/resource compilation and release web build pass. Chrome source
  98453e610d is verified at the same address, including canonical banner PNG bytes.
- [x] Regenerate and inspect the current Samsung draft, named icon, larger welcome
  signature, screenshots and 32-second trailer; ZIP has 13 files. No upload/APK.
- [ ] Owner review Chrome branding and compact room names. Phone launcher changes
  wait for the next requested APK; the existing 1.0.20 APK is unchanged.

## Named logo and tagline placement - 28 November 2026

- [x] Answer current/proposed placement of both taglines. Render the requested
  named camera/house logo with PHOTO-TO-DESIGN, closer to reference 06, alongside
  a large welcome/About/store layout and true 48/72/96px samples.
- [x] Owner approves the previews; apply named launcher artwork and permanent
  opening/About presentation in the current implementation batch above.

## Header logo sizes - 28 November 2026

- [x] Preview current 44px against 72px and 96px artwork in the Eucalyptus & stone
  header, using native widgets/vectors and disposable sample data. Trim blank
  padding so the alternatives keep the existing 52px toolbar and photo space.
- [x] Owner confirms the current 44px logo after reviewing 72px and 96px.
  Keep the existing adaptive 36px size on narrow screens and 52px toolbar.
  No app/Chrome change, media refresh or APK is needed; comparison is closed.

## Eucalyptus & stone and global Australian style - 28 November 2026

- [x] Owner selects Eucalyptus & stone, says mint was too bright and permits logo
  recolouring. Apply palette A to app and icon 06; keep name and both taglines.
- [x] Enlarge header mark to 44px (36px below 360px screen width), within the
  existing 52px toolbar. Keep native launcher geometry/safe area unchanged.
- [x] Simplify Australian influence to one style alongside Japanese/Italian etc.
  Remove separate Australian category and country auto-selection. Keep five old
  IDs readable only for saved rooms/history, with removable saved-selection chips.
- [x] Keep climate/native controls optional for an Australian property, independent
  of style. Existing saved context remains; new global rooms do not assume Australia.
- [x] All 500 regression tests pass, with clean static analysis, Android
  Kotlin/resource compilation and release web build `366507ba86`. Export all
  platform icons, inspect mobile/desktop/brand previews, refresh seven Help clips
  and their posters (full decode), pass eight capture runs and six Help checks.
  Update Chrome at the same localhost:7357; no paid AI or new APK.
- [x] Regenerate the Samsung draft with current colours, icon, five screenshots,
  32-second trailer, copy/reviewer notes and ZIP. Inspect sample frames and decode
  the video. Add Australian-designed/global-style copy; nothing is uploaded.
- [ ] Owner review the final result in Chrome. No APK requested in this batch.

## Softer app and logo palette review - 28 November 2026

- [x] Owner identifies bright mint as the problem and allows logo recolouring.
  Keep RenoImagineAI, icon 06 geometry and both taglines.
- [x] Prepare four sample UI/logo alternatives: A Eucalyptus & stone,
  B Navy & limestone, C Charcoal & bronze, D Clay & ivory. Use native vectors
  and actual app body/workspace widgets with disposable sample data.
- [x] Owner chooses A Eucalyptus & stone; superseded by the implementation batch
  above. Other preview options remain saved locally for reference.

## Logo-matched app theme - 28 November 2026

- [x] Add RenoImagineAI green as the sixth appearance and the default: logo dark
  teal shell, mint highlights, pale green surfaces and contrasting green buttons.
  Keep icon 06/name/taglines unchanged and do not alter room-design palettes.
- [x] Adopt the brand for legacy/default olive while preserving alternative saved
  themes. An explicitly reselected olive stays selected after reopening.
- [x] All 499 regression tests pass, including theme retention and readable
  contrast checks. Static analysis and release web build pass; inspect actual
  phone/desktop Projects/workspace captures. Chrome `7b0e7be2d5` uses the same
  localhost:7357/profile. No APK requested or built.
- [x] Owner chooses Eucalyptus & stone instead of the mint trial. Select that name
  in Settings > App appearance if another saved theme is active.
- [x] Refresh Help/store media with the selected softer palette in the current
  batch above. Actual final phone captures remain a store-release acceptance item.

## Australian design options - 28 November 2026

- [x] Research current Australian design directions and local climate/planting
  guidance; record primary sources in product notes. Curate five influences,
  without presenting them as a measured popularity ranking.
- [x] Add Australian style shortcut and an optional compact setting panel to
  Style in setup/workspace: climate, native preference and broad site notes.
- [x] Save settings through room autosave, design recipes and portable projects.
  Existing rooms default to no Australian setting; no GPS or account is added.
- [x] Include context in analysis/New design and scoped original-photo Partial
  briefs. Preserve protected vegetation/views and exclude broader styling from
  updates to saved designs, Precise correction and local-finish polish.
- [x] All 498 regression tests pass, including seven new persistence/prompt/UI
  checks. Static analysis and release web build pass. Chrome `2180356fa6` uses the
  same localhost:7357/profile; existing APK remains unchanged.
- [ ] Owner compare an outdoor native-planting concept with an indoor room and
  test actual model quality. No paid AI acceptance or new APK requested here.

## Approved brand - 28 November 2026

- [x] Owner chooses exact name **RenoImagineAI** and favours numbered concept
  **06 camera + home** after comparing other options. Use the working tagline
  **Snap. Imagine. Renovate.** and secondary line **Australian designed. Globally
  inspired.**; earlier first-logo default is superseded.
- [x] Update public app/feedback/export/help wording, Android/iOS/macOS/Windows/
  Linux labels and web metadata. Preserve internal package/bundle IDs, Hive boxes,
  vaults, method channels, licence audience and `.renovision` formats.
- [x] Recreate the 06 reference as shared vector geometry; export web, Android
  adaptive/monochrome/raster and desktop/iOS icon sizes. Create a labelled brand
  preview with small-size samples. Keep existing appearance choices/settings.
- [x] Finish regression/static/native checks, refresh all seven Help recordings
  and the branded Samsung draft, and update Chrome at the same localhost address.
  Source `2cf9a5920a`: 491 regression tests, six Help checks and seven recording
  runs pass; analysis, Android Kotlin compile and release web build pass.
- [ ] Physical S21 acceptance of name/icon needs the next explicitly requested
  APK. APK 1.0.20 is unchanged; no install/uninstall or data reset authorised.
- [ ] Store/domain/trade-mark clearance and Samsung individual/sole-trader
  eligibility remain release work; approving a name is not seller approval.


## Individual publisher and naming clarification - 28 November 2026

- [x] Read Samsung's actual public Seller Guide Markdown: an Australian personal
  seller wanting to register an Android app is directed to Corporate Commercial
  Seller approval and normal-path D-U-N-S verification. General Developer profile
  registration and legal name entry are separate from permission to publish.
  Record sources and the exact outstanding question in the
  [release guide](docs/GOOGLE_PLAY_RELEASE.md#samsung-individual-publisher-eligibility---28-november).
- [ ] Owner obtain Samsung's answer on Australian sole-trader eligibility under
  their legal name and accepted business documents. Do not promise individual
  approval or assume incorporation is required. Samsung-first is conditional.
- [x] Record rejection of RenoCue: owner wants AI + renovation to be clear in the
  name. Earlier candidate suggestions are superseded by the approved exact name
  RenoImagineAI above. Store/domain/trade-mark checks remain before release.


## Samsung listing and demo pack - 28 November 2026

- [x] Prepare short/full public copy and private reviewer instructions in the
  [existing release guide](docs/GOOGLE_PLAY_RELEASE.md#samsung-listing-pack---28-november).
  Verify Samsung's 40-byte short description, 4,000-byte full/review limits,
  512-pixel PNG icon and 4-8 screenshot requirements against official sources.
- [x] Export a labelled 32-second silent promo draft, five recorded-UI screenshots,
  the existing icon, copy/field files and provenance with the offline
  `tool/prepare_samsung_listing.dart` recipe. Generated media stays under ignored
  `output/samsung-listing-draft/`; no user account/photo-store access or paid AI.
- [x] Inspect the draft video frames/screenshots and validate codec, dimensions,
  duration and copy byte counts. Static analysis of the tool passes. App source,
  current web build and APK remain unchanged; no full app retest needed for this
  documentation/development-tool-only batch.
- [x] Clarify the owner's screenshot shows Samsung Developer personal/profile
  fields, not Seller Portal commercial verification. Do not put a provisional
  app name into legal business verification or store personal profile details.
- [x] Choose the final app name: RenoImagineAI; implement the 06 camera/home
  working brand in source and Chrome. Native installed branding awaits an APK.
- [ ] Complete store/domain/trade-mark clearance before public release.
- [ ] Capture final S21 screenshots and real workflow footage after branding and
  store-build acceptance. Existing Help/demo footage remains explicitly simulated.
- [ ] Finalise support/privacy URLs, purchase/trial disclosures and limited live
  reviewer access before submission. A recorded demo does not verify live AI.


## Samsung implementation batch - 28 November 2026

- [x] Owner confirms Samsung first and no seller registration yet. Retain a trial
  option; Standard should allow one active device. Monthly expiry is a candidate,
  not approval for automatic renewal or a price.
- [x] Add signed trial/Standard verification, installation proof, expiry/offline
  checks, private-build continuity, Settings status, and guards before AI charges.
- [x] Prepare Samsung purchase/restore adapter contract; reject unverified receipt
  callbacks, wrong products, forged grants and conflicting installations.
- [x] Validate **491 passing tests**, clean static analysis, Android Kotlin
  compilation and release web build `c58ff6c0f1`; serve the same localhost:7357.
  Separate deprecated Chrome licence-test startup stalled and is not claimed
  as a pass. Verify APK 1.0.20 checksum unchanged; no APK requested/built.
- [x] Keep photos/projects/keys and current private test APK intact. Export/view
  remains possible without an active licence; access data is not project data.
- [x] Draft the first store/demo advertising experiment and provider shortlist in
  [product notes](docs/PRODUCT_NOTES.md#samsung-launch-and-advertising-drafts---28-november).
- [ ] Owner register in Samsung Seller Portal and establish seller eligibility.
  Obtain the official IAP SDK (Samsung-login download), choose final store identity
  and signing/migration, and register trial/Standard products.
- [ ] Implement official native Samsung SDK callbacks, owned-list startup checks,
  current local prices/renewal terms, acknowledgement and review/test modes. The
  current method-channel contract has no native SDK implementation or live Buy UI.
- [ ] Implement and host the HTTPS authority: verified receipt/subscription status,
  server-held original trial eligibility/expiry, one-active-device ledger, verified
  recovery/transfer, revocation/refund handling and signed leases. No service exists
  yet. Signing keys stay server-side; project backups must never carry activation.
- [ ] Agree trial duration/limits, monthly vs one-off/renewal terms and price.
  Then test real Samsung checkout/cancel/restore/refund, reinstall/new-phone transfer,
  expiry/offline behaviour and retained project export on S21 before store release.
- [ ] Approve screenshots/demo copy and support/privacy destinations. Publish only
  after approval; measure initial organic discovery before spending on ads.


Current task list after the full code/conversation/design audit, updated through
25 November 2026 (Australia/Sydney). This supersedes older chronological lists.
Requirements remain in [the project brief](RENOVISION_PROJECT_BRIEF.md);
[current capabilities and limits](FEATURE_STATUS.md) are recorded separately.

## Commercial planning — 28 November 2026

- [x] Working launch direction: Samsung first, subject to seller eligibility and
  app approval. Payhip/Gumroad are optional independent channels; Samsung sales
  do not accrue to their internal discovery thresholds. No need to redirect
  Samsung customers to a second seller or expand after an arbitrary sales total.
- [ ] Check Samsung commercial-seller eligibility, final signing/update/data
  migration and review requirements; plan Samsung IAP purchase/restore/trial
  integration for the first store build. No seller account or submission started.
- [x] Refine discovery recommendation: Payhip/Gumroad are generic storefronts with
  prior-sale discovery gates; Samsung Galaxy Store is a first mobile-store
  candidate for no sign-up/annual fee, subject to commercial approval. Keep Play
  as the broader Android target. Record a small demo/outreach measurement plan
  without paid ads, posts or external registration.
- [x] Clarify discovery-first store selection, direct storefront automatic APK/
  code delivery, and one installed app with trial/Standard states. Store builds
  can use store purchases rather than separately emailed licence codes; direct
  storefronts still need in-app enforcement. [Current clarification](docs/PRODUCT_NOTES.md#discovery-delivery-and-one-app-trials--28-november-clarification).
- [ ] Confirm Samsung seller eligibility before adding its purchase adapter. Keep
  shared entitlements, channel-specific billing/restore and no-card tester access
  distinct from auto-renewing subscription trial offers. No separate free app needed.
- [x] Clarify signed licences (server private signing key/app public verification
  key), authoritative expiry and hosted checkout with minimal retained data.
  Record verified-email trial recovery, optional marketing consent and Android
  IMEI/serial/device-recall limitations in the
  [activation refinement](docs/PRODUCT_NOTES.md#signed-access-hosted-checkout-and-repeat-trials--28-november-refinement).
- [ ] Confirm free tester duration/limits; suggested 30 days, one project/three
  cumulative room creations, no card. Use server-held verified-email history and
  invitations; reinstall must recover expiry rather than start a new trial.
- [ ] Validate signature/expiry/clock rollback/offline grace, cumulative creation
  counters, refund/revocation, activation recovery and device changes using mocked
  checkout before real integration. No IMEI/serial collection or automatic
  marketing enrolment; no unlimited or perfectly enforceable free-trial claim.
- [x] Record the owner's low-overhead direction: no paid seller plan/sign-up fee,
  sales-based fees, modest BYO positioning and migration freedom. Check Gumroad,
  Payhip Free and Paddle alternatives; no sales platform or price chosen.
- [x] Specify a proposed Activate app / emailed licence / recovery flow without
  mandatory passwords, independent of AI keys and tester allowances. Record
  portability and separate real-estate staging scope in the
  [follow-up notes](docs/PRODUCT_NOTES.md#low-overhead-selling-portable-access-and-staging--28-november-follow-up).
- [ ] Add a dedicated furniture-only property-staging task with original compare,
  agent review and labelled export. Keep imagined renovation work separate;
  current full-room defaults and prompt-only precision are not a listing guarantee.
- [x] Check current Play/direct APK/web/Galaxy distribution, verification changes,
  competitor offers/publisher countries and comparable BYO-key products. Record
  sources and proposed trial/licensing in [product notes](docs/PRODUCT_NOTES.md#distribution-and-byo-key-pricing--researched-28-november-2026).
- [ ] Owner choose paid model (suggested experiment: A$9.99 current-version unlock
  or A$4.99/90-day pass) and trial scope. No prices/terms accepted or coded yet.
- [ ] Implement software licence/trial activation, expiry/restore/refund/device
  handling and bounded offline validation separately from provider keys/tester AI
  allowance. Retain viewing/export of existing work after expiry; no retroactive blur.
- [ ] Select checkout, support and hosting; finish public signing/update/privacy/
  feedback requirements before paid distribution. No external service activated.

## Active follow-up and next acceptance pass — 25 November

### Requested APK 1.0.20 and verified current batch

- [x] Package all completed shared-source work as **1.0.20+21**, source
  **`454c2f8dcf`**. APK build passes (259.7s); signature matches 1.0.19, app ID,
  data paths and approved A icon stay unchanged. Public assets/private-file
  exclusion and 64-bit ELF/ZIP 16KB alignment pass. All 468 tests and analysis pass.
- [x] Provide `output/mobile-test/renovision-test-1.0.20.apk`, 86,229,579 bytes,
  SHA256 `70E4241274D58B84301AF739337F5F1798F2027B69BF616765846EA377FDCD98`,
  with its checksum file and latest convenience copy. Preserve older named APKs.
- [x] Native API 37 test-emulator update from 1.0.19 retains sample photos/designs.
  Partial/Precise empty reviews have disabled Send and no override. Selected
  concept/Style survives restart; workspace/setup Home and Storage cleanup open.
  Screenshots checked. No owner key/data, real phone or paid AI was used.
- [x] Audit the supplied prompt history against source and consolidate actual
  remaining work below. Update existing docs rather than add another Markdown file.
- [x] Requested cleanup removes 59 closed disposable test-browser profiles and two
  obsolete intermediate APKs, freeing 2,437.4 MiB. Verify all ten older named APK
  checksums; retain customer data, recovery folders, document backups, evidence
  and current web build. Existing .gitignore covers local projects/keys/output.
- [ ] Owner accept [APK 1.0.20](docs/TESTING_GUIDE.md#requested-apk-1020-acceptance)
  on S21; automated/emulator checks do not prove real-provider quality or phone
  camera/gallery/system-picker behaviour.

### Current outstanding-request audit — after 1.0.20 packaging

This is the current assessment of the supplied conversation against the actual
source. Lower dated sections are historical: their unchecked items are not a
second current task list. Source `454c2f8dcf` contains the completed changes.
APK 1.0.20 acceptance is listed in the [testing guide](docs/TESTING_GUIDE.md#requested-apk-1020-acceptance).

**Implemented; phone/real-model acceptance remains**

- [x] Projects/rooms, multiple photos and multi-view AI analysis; matching photo
  observations are reused when preferences change. Separate editable design
  proposal, reusable version recipes and optional reuse of another room's look.
- [x] 42 room/space types including outdoors; 23 styles including cultural
  influences; 12 palettes; compact controls, whole-room/individual scopes,
  New/Partial/Precise, selected-design next-change field and one pinned AI action.
- [x] Persistent separate OpenAI/Gemini keys; direct mobile HTTPS; model presets,
  safe local diagnostics/progress and confirmed single/two/three design requests.
- [x] Visible compact Auto slider; Save/Open/Save as and independent restore-copy;
  archive/delete confirmation and backup-first permanent archive cleanup.
- [x] Crop handles/annotation tools, image zoom/landscape/compare, saved design
  deletion, image Save/share; local paint and floor/wall/splashback tiles with
  independent tile/grout colours, custom grout, imported material samples,
  reviewed four-corner perspective, reusable surface masks and undo/redo.
- [x] Review and send AI polish at the bottom, reviewed prompt before provider
  confirmation, clean design plus guide image, saved local-preview recovery.
- [x] Four-step setup access for existing rooms, typed Live names, camera/gallery,
  still capture > analysis > generation > camera overlay, chosen Focus Canvas
  appearance, icon A/themes, home/navigation/refresh recovery and offline sample.
- [x] AU/NZ/UK/US English and per-analysis/per-image usage/cost details where known.
  Seven short recorded UI help clips exist; the design clip reflects this change.
- [ ] **S21 acceptance:** install the new APK over the old app; check retained work
  and keys, blank-edit disabled states, original/generated switching, divider/
  strip, keyboard/landscape/enlarged text, native Save/Open/share, camera overlay,
  help playback and an explicitly confirmed real Gemini/OpenAI request if desired.
- [ ] **Design-quality benchmark:** compare the same kitchen/office input across
  models and quality settings, one versus three genuinely different schemes,
  updated main lights/appliances, partial edits and finish polish. Store timings,
  usage and visual assessments. Prompt diversity is implemented; semantic
  similarity scoring, automatic output critique and quality ranking are not.

**Incomplete implementation, in recommended order**

- [ ] **Document continuity/recovery:** persist Android document URI access and
  browser file handles across restarts, reconnect safely after permission loss,
  and improve interrupted-write recovery. Local autosave works; external-file
  linkage is session-based. Open handles conflicts; merging divergent edits is
  not implemented. Never silently replace either revision.
- [ ] **Controlled AI edits:** persist editable crop/annotation geometry, send
  supported masks and composite results or detect changes outside the allowed
  area. Current AI precision relies on images/text; it does not lock pixels.
  Local paint composition does preserve unselected pixels, separately from AI.
- [ ] **Surface tools:** improve semantic edge/plane selection and difficult
  boundaries; add a dedicated wallpaper/repeat/offset workflow and evaluate
  cabinetry finish tools. Imported tile samples and manually reviewed perspective
  already work; neither is an automatic 3D/semantic surface reconstruction.
- [ ] **Larger-project performance:** measure startup, route first paint, preview/
  export, thumbnails, API preparation/upload/wait/save and memory on Chrome/S21.
  Eager photo storage/loading and browser image work still need measured limits.
- [ ] **Library/references/export:** optional structured room-type suggestion
  with confirmation; broader illustrated room/style examples; typed inspiration,
  material, sketch and plan references; better secondary-photo/storage management;
  image rotation and saved before/after/camera-overlay composite exports.
- [ ] **Current visual polish:** review image/baseline information duplication,
  Style choice density, history/manual-handoff hierarchy and accessibility on the
  actual S21. Draggable panels, selected-look summary and conditional strip exist.
- [ ] **Usage completeness:** Gemini dollar estimates, combined analysis/research/
  image totals and any true funded allowance/balance service. Existing estimates
  cover known returned usage; the manually entered budget is not provider credit.
  In-flight paid-job cancellation/recovery remains limited; never auto-resend.

**Later milestones / owner-service prerequisites**

- [ ] **Tracked camera renovation:** moving-view spatial alignment, pose/depth/
  occlusion and consistent scene rendering. The existing still-image overlay is
  implemented; instantaneous video redesign and spatial scanning are not.
- [ ] **Support and public release:** choose hosting/support destination, deliver
  feedback and AI-output reports with a receipt/review process, publish privacy/
  legal materials, decide OS backup/deletion policy and production signing/ID,
  prepare store materials/access/testing. Tester-credit client/gateway code is
  prepared but not hosted/funded. Billing/subscriptions/accounts/cloud sync are
  not implemented; BYO-key private testing works without an app account.
- [ ] **Apple/native desktop:** iOS Keychain, project files, image export/share,
  identity/signing and Mac/Xcode/device testing; native Windows file/share/key
  adapters, packaging and acceptance. Chrome uses the shared current source.
- [ ] **Launch help:** record final real-phone end-to-end footage after UI
  acceptance; current short clips use real app controls with simulated AI/camera.
  Compare actual Australian Android offers before finalising own pricing; previous
  competitor research is dated and is not a live checkout/paid-value benchmark.

Foreign-language UI/AI translation is deferred by the owner's later **English for
now** choice. Extra providers are optional after current-model comparison; no
Claude/Bedrock image adapter exists. Full photo/database encryption, accounts,
subscriptions and an optional paid desktop companion remain product decisions.
The earlier olive/cream icon is superseded by the approved RenoImagineAI named
camera/house artwork in 1.0.21; public name/logo clearance remains.

### Required changes and mode-specific review

- [x] Keep Brief % and the optional Proceed checkbox for New design only. Missing
  style/palette/goal choices can be left to AI; a source image is required.
- [x] Partial and Precise correction show a change/correction readiness checklist,
  with no percentage or Proceed-anyway checkbox. Empty or whitespace-only requests
  disable sending and the review dialog's send action. Whole-room "All" requests
  are also blocked in precision mode.
- [x] Original-photo partial renovations can use selected update items or written
  changes. A selected generated design needs its own next-change instruction;
  saved styles, palette, old scope and original room goals do not satisfy it.
- [x] Recheck mandatory inputs when generating even if a brief was already reviewed.
  Apply the same rules to setup and workspace actions. Keep Connect AI available
  for configuring a connection. A valid edit still requires provider confirmation.
- [x] Edit review does not mark the New design profile reviewed. Preserve all saved
  instructions, originals and versions. Refresh the relevant design walkthrough.
- [x] Chrome source **`454c2f8dcf`**, web build passes (49.5s). Full suite **468
  tests pass** (112s), analysis clean (46.7s). The refreshed design walkthrough
  and MP4 validation pass; no real key or paid AI used. Included in APK 1.0.20.
- [x] Actual isolated Chrome confirms disabled empty-edit review actions, no edit
  override checkboxes, and the New design profile on Original. Screenshots checked;
  owner browser data and credentials were not used.
- [ ] Owner accept the new disabled/readiness states on Chrome and the next APK.

### Original-photo selection and stale validation

- [x] Opening an original photo defaults to New design, rather than inheriting
  the automatic Partial mode saved while editing a generated result. Empty legacy
  Partial sessions on originals recover to New design. Explicitly restored scoped
  partial renovations remain available; saved generated results still default Partial.
- [x] Original and other photo angles use explicit photo selections in Working
  from. Verify Original → other angle → Original and the generated-thumbnail path.
- [x] Send to AI and Brief → Proceed share current-source validation. Clear an
  obsolete request banner on source/mode changes or valid input; keep unrelated
  save warnings. Existing room briefs, photos, design versions and approvals stay.
- [x] 83 relevant selection/generation/scope/navigation/history tests pass across
  three targeted suites (28, 42 and 18 executions, with five shared tests).
  Seven help recordings/MP4 checks pass. No real key, paid AI or APK build used.
- [x] Chrome source **`9ee802e36f`** at the same localhost:7357 address. Static
  analysis clean (28.3s), web build passes (54.1s). Actual isolated Chrome verifies
  generated → Original → generated → Original switches Partial/New design correctly.
- [ ] Owner retest on the updated Chrome, then the next requested APK.

### Conditional image strip

- [x] Keep the normal automatic single-image sizing with no redundant thumbnail
  row. When more than one photo/design exists, add a horizontal strip containing
  the original, other room photos and saved designs, with room for the preview.
- [x] Bring the selected thumbnail into view when opening/selecting a design or
  revealing the strip again. Preserve drafts, selection, manual layout and data.
  A manually compact view can still hide the strip; double-tap resets to automatic.
- [x] 47 relevant gallery/resize/navigation/history checks pass; static analysis
  clean. Test defaults at 320, 390, 800 and 1280px, single-to-multiple images,
  an older selected design, drag/reset and refresh. No paid AI or APK build.
- [x] Chrome source **`82ff9af022`**, web build passes (49s). Refresh seven
  offline help recordings/MP4s. Confirm the same localhost:7357 serves this build.
  Actual isolated Chrome confirms the default strip at phone, short-window and
  wide sizes; screenshots inspected. Use only the disposable offline sample.
- [ ] Owner accept the updated default on Chrome, then the next requested APK.

### Adjustable image / options workspace

- [x] Drag the divider up/down on phones, or left/right on wide screens, to
  share space between the photo and Room / Style / Refine / Ideas controls.
  Keep tabs and the fixed AI action reachable at both drag limits.
- [x] Double-tap the divider to reset. Remember portrait/wide layout separately
  on this device, retaining drafts, tab scroll positions and image selection.
  Temporary keyboard/viewport changes do not overwrite the saved preference.
  The layout is excluded from project files and AI instructions.
- [x] Source **`1035df3de0`**: full suite **449 tests pass** (123s), plus four
  resize checks after the final handle-contrast adjustment. Static analysis clean.
  All seven offline help recordings and MP4 checks pass; the design demo shows
  resizing. Actual isolated Chrome verifies phone/desktop dragging, switching
  tabs, refresh persistence and separate layouts. Inspect both phone screenshots.
  No paid requests, owner-data changes or APK build performed.
- [x] Owner's diagnostic report confirms one successful Chrome Gemini connection
  and a Nano Banana 2.1 / 2K image generation (42.414s). Owner confirms the two
  OpenAI failures were a Gemini key entered in the OpenAI field. Rejected/invalid
  connection keys now show settings validation without diagnostic entries. Future
  OpenAI HTTP failures carry safe category/status metadata; existing unknown entries
  remain until Clear log, without guessing their category retrospectively.
- [x] Owner reports the Chrome divider works.
- [ ] Accept on the next requested APK.
  The currently installed 1.0.19 still lacks the new Gemini transport and divider.

### APK feedback: selected images, Gemini and the send action

- [x] Saved generated design selection opens Partial and a next-update field.
  Thumbnail, working-image dropdown, history and baseline selection share the
  same selection path. Refresh retains an explicitly saved mode. Local finish
  previews and explicit precision tools keep their focused correction path.
- [x] A selected-design Partial update uses the chosen image and next request;
  do not replay the old whole-room brief, replacement choices or original context
  photos. Preserve the original brief, photos and approved baseline.
- [x] Pin Send to AI below Room / Style / Refine / Ideas above the phone safe
  area. At 100%, open the provider/photo confirmation directly; the checklist
  needs no extra proceed tick. Incomplete briefs can still proceed or refine.
- [x] Gemini uses documented single-turn generateContent: ordered metadata-free
  images, model-specific URL, resolution, structured analysis, final-image parsing
  and returned token counts. Retain both Nano Banana models, keys and choices.
  No automatic retry, provider fallback or paid probe. Supersede older Interactions notes.
- [x] Settings → AI diagnostics keeps 40 local operation/model/timing/status/error
  records with copy/clear and restart persistence. No keys, headers, photos,
  prompts, raw errors or project names; excluded from portable project files.
- [x] Chrome source **`6c6c28f662`** serves at the same localhost:7357 address.
  Full suite **442 tests pass** (103s); final 30 targeted tests include the added
  thumbnail-mode regression. Analysis clean (22.1s), web build passes (51.2s), all
  seven offline walkthrough recordings and standard MP4 validations pass. Actual
  isolated phone/desktop Chrome verifies Partial selection, pinned action on all
  tabs and diagnostics. Inspect screenshots. No owner data/key or paid AI used.
- [ ] Complete owner testing at http://localhost:7357/: Gemini analysis, Nano
  Banana Pro, Partial updates and logs after failures. Nano Banana 2.1 generation
  is now owner-confirmed working in Chrome.
  The old error discarded provider details; its exact cause is unconfirmed.
  Mocked responses do not prove live account access or image quality.
- [ ] Package in another APK only when requested. Latest APK remains 1.0.19+20.

Google references checked 25 November:
[image editing](https://aistudio.google.com/docs/image-generation?generate-content=true)
and [structured analysis](https://aistudio.google.com/docs/structured-output?generate-content=true).

### Requested APK 1.0.19, archive cleanup and folder cleanup

- [x] Build **1.0.19+20**, source `61e0807e2e`, with all completed post-1.0.18 changes.
  Preserve app ID, signing certificate, icon, local-data paths and older named APKs.
- [x] Settings → Storage cleanup removes one chosen archive after a backup offer
  or explicit skip and typed-name confirmation. Failed/cancelled export retains it;
  browser downloads require acknowledgement. Backup files reopen as active projects.
- [x] Protect active projects, shared images, keys/settings, external files, current
  AI work and stale previews/editors. Include deleted room/design history in the
  selected removal; attempt local rollback on ordinary storage failures.
- [x] **435 tests pass** (140s), analysis clean (30.6s), APK build passes (84.3s).
  Signature/assets/private-file/16KB checks pass. Native read-only API 37 update from
  1.0.18 retains photos/designs and selected-image/Style restart state; Home/setup
  and Storage cleanup open. Chrome uses the same source. No key/paid AI used.
- [x] Actual isolated Chrome verifies archive cleanup, backup offer, explicit skip,
  typed confirmation and Cancel retaining the fixture archive. Screenshots inspected.
- [x] Remove 19 closed disposable profile/raw-frame folders (~0.83 GB), preserving
  owner data, assets/source, all original document backups and nine older named APKs.
  No owner archive is actually deleted. Record the manifest under ignored output.
- [ ] Owner S21 acceptance: update in place, retained work/keys, Home/Back/setup,
  paint, camera/files/share, real AI and archive backup/cancel/permanent deletion
  using a disposable project first. Actual 16KB-runtime testing remains separate.

### Visible Projects home — source after APK 1.0.18

- [x] Promote Projects home to a visible Home icon in the rooms list, setup and
  workspace. Give Home its own toolbar slot so Save/setup/Settings stay visible
  on phones. Keep common order, existing Back and More tools → Rooms & spaces.
- [x] Home from setup/workspace saves pending choices even with Auto off, retains
  setup progress and returns to Projects. The rooms list waits for a pending linked
  project-file save; a failure retains local work and leaves the screen open.
- [x] **39 relevant checks pass** (28s), analysis clean (32.2s), all seven offline
  walkthrough captures and standard MP4 validations pass. Source `62350daf12`.
  Test Home layout/action at 320, 390 and 1280px; retain images/designs on return.
- [x] Release web build passes (49.8s). Actual isolated phone/desktop Chrome opens
  Home directly from setup, rooms and workspace and returns to Projects each time.
  Inspect the phone header screenshot; verify same localhost:7357 serves this build.
- [x] Owner is comfortable revisiting the name later. Keep RenoVision and current
  package/signature/installation data while testing. Name clearance is still a
  pre-launch gate; do not register, rename or buy branding from this instruction.
- [ ] Physical S21 acceptance in the next requested APK. APK 1.0.18 is unchanged.

### Pre-launch IP check — 23 November

- [x] Inspect asset provenance, recorded kitchen permission, direct dependency
  licence files, bundled NOTICES and Settings. No visible Licences/About entry yet.
- [x] Check current Australian copyright, IP Australia search and Google Play IP
  guidance. Record the preliminary RenoVisions similar-service name finding in
  [the release guide](docs/GOOGLE_PLAY_RELEASE.md#copyright-licences-and-name-clearance--23-november).
- [ ] Confirm the legal owner/publisher; add accurate About/legal notices and
  accessible third-party licences. Finish asset, transitive/native dependency and
  provider-terms review. Do not invent ownership or open-source the whole app.
- [ ] Complete name/logo trade-mark and marketplace clearance for launch countries.
  The public similar-name finding is not a legal conclusion or completed register
  search. Keep current test branding, installations and private data during review.

### Optional setup and consistent destinations — after APK 1.0.18

- [x] Explain the existing per-room entry rule: new photo rooms start guided setup;
  unfinished rooms resume their saved step; completed, legacy and Live rooms open
  the workspace. Refresh restores the saved page separately. Added/generated images
  do not restart setup. No project migration or data reset is needed.
- [x] Make Workspace available at every setup step, without requiring photo analysis
  or generation. It saves choices and makes the room open directly in the workspace
  next time. The four-step tool remains available there for later guided review.
- [x] Add Rooms & spaces / Projects home to setup's More tools, matching the
  workspace. Leaving via those destinations or Back preserves unfinished progress;
  choosing Workspace records the user's choice to work there. Pending edits save
  even with Auto off, and existing photos/versions remain untouched.
- [x] Show Continue setup · step N of 4 beneath unfinished rooms in the project list,
  so opening setup rather than the workspace has an explanation before tapping.
- [x] **40 relevant tests pass** (29s), static analysis clean (30.6s); update the two
  affected offline walkthrough captures and validate the encoded videos. Current
  source `89ec77cc58`. Prior full-suite result: 414 tests before this follow-up.
- [x] Release web build passes (50.6s). Actual isolated phone/desktop Chrome checks
  pass for step-2 reload, direct Workspace and setup's Rooms/Projects destinations,
  reopening rooms, Settings/Back and suggestions. Phone footer screenshot inspected;
  Workspace/Back/Continue fit together. Same localhost:7357 serves the current source.
- [ ] Physical S21 acceptance in the next requested APK. APK 1.0.18 is unchanged.

### Names, navigation, AI results and paint controls — after APK 1.0.18

- [x] Suggest up to four room/space types while typing a name, including partial
  words and common aliases. Suggestions are local, require explicit selection and
  preserve custom names. The separate manual search/category controls remain.
- [x] Use photo/space analysis wording for indoor and exterior work. Step 3 analyses
  photos; step 4 creates images using saved observations and current choices.
  Remove the repeated analysis card from step 4. Each paid operation still has
  its own confirmation; moving forward does not send another analysis request.
- [x] Keep one pinned generation/update/polish action in the workspace. Remove the
  duplicate inside Update this design; preserve the selected 1/2/3 variation count.
- [x] Back leaves one screen, without cycling Room/Style/Refine/Ideas or the main
  tabs. In setup, only the bottom Back changes steps; the top/system Back saves
  and leaves. Reopening setup keeps its parent workspace, selected image, completed
  status and choices. Returning after reload refreshes the parent's saved choices.
- [x] Add Rooms & spaces / Projects home under More tools for direct navigation.
  Both save pending edits, including when Auto is off, and retain photos/versions.
- [x] Reduce the header control to Auto, a green/grey switch and an information
  icon. Hover/tap explains device drafts, photos/results/analysis, connected files,
  portable Save/Save as and separate API-key storage. Saving semantics are unchanged.
- [x] Show cost details with analysis results and AI designs: model, returned tokens,
  input/output estimates where supported. Save usage with analysis/recipes. Unknown
  models, incomplete usage and Gemini dollar amounts remain explicitly unpriced.
  The existing Settings budget still tracks images, not analysis or provider balance.
- [x] Populate Style for a selected design with its saved style/palette, plus clear
  Partial/New design entry points. Precise corrections keep their narrow scope.
- [x] Paint sensitivity stays in Select and updates existing automatic patches
  without appending duplicates. Grow is available in Select and Finish, retains its
  expanded state and keeps all five directions together. Add inline Undo/Redo for
  the existing session history; preserve Add area and growth distance while editing.
- [x] **414 tests pass** (110s), analysis clean (25.2s). All seven help captures pass,
  followed by full H.264/timestamp/decode validation. Application source `e48ca6290f`;
  no paid AI request or customer-data reset. Final 50s release web build passes;
  actual isolated phone/desktop Chrome navigation checks and screenshot inspection
  pass. Same localhost:7357 serves this source. Final icon-contrast follow-up adds
  19 passing related checks; all seven recordings are recaptured and decoded.
- [ ] Physical S21 acceptance in the next requested APK. Existing 1.0.18+19 and its
  checksum remain unchanged; this batch is shared-source/Chrome work.

### Four-step setup access follow-up — after APK 1.0.18

- [x] Check older room compatibility: missing setup status defaults to completed,
  so those rooms enter the workspace. Toolbar tools are supplied by the screen,
  not saved separately for each room. Keep that compatibility default and all data.
- [x] Fix the screen inconsistency: add Guided room setup to the setup screen too.
  It lists all four steps and saves pending choices when changing steps, without
  sending AI. Keep the existing workspace icon and add a labelled 4-step room setup
  button at the start of the Room tab for older, completed and Live rooms.
- [x] 22 related room/setup/toolbar/session/sample tests pass; static analysis clean
  (26.9s). Legacy fixtures omit setup fields; reopening preserves original bytes,
  saved versions, approved baseline and instructions. Source `7f94718c8f`.
- [x] Release web build passes (48.6s); actual isolated 390×844 Chrome check opens
  the labelled entry and four-step chooser, reloads step 2 and returns to step 1.
  Screenshots inspected; same localhost:7357 serves the tested source. No paid AI.
- [ ] Accept the clarified entry points on the S21 in the next requested APK.
  Installed/published 1.0.18 remains unchanged; this is a shared-source follow-up.

### Requested test APK 1.0.18

- [x] Package all completed shared-source changes as **1.0.18+19**, source
  `e0ef2fa1ee`, without changing the app ID, icon or development signing identity.
- [x] Run the complete suite: **401 tests pass**, static analysis clean (48.5s),
  release APK build passes. Verify the matching 1.0.17 signature, bundled public
  assets, private-file exclusion and 64-bit ELF/ZIP 16KB alignment. Preserve older
  named APKs; update only the latest convenience copy.
- [x] Provide `output/mobile-test/renovision-test-1.0.18.apk` and its SHA256 file.
  Release facts and phone steps are in
  [APK 1.0.18 acceptance](docs/TESTING_GUIDE.md#requested-apk-1018-acceptance).
- [x] Actual read-only API 37 emulator: install over 1.0.17, retain sample project
  and both versions, select the saved concept, restart and recover the same image
  and Style tab; open the finish editor and inspect the first polish action.
  Screenshots inspected; no AI/key entry. Physical S21 acceptance is still required.
- [ ] Owner S21 acceptance: update in place, retained work/key, restart/current
  screen, focused refinement and reviewed finish polish, camera/gallery/Live,
  Save/Open/share, help and error recovery. No paid AI request was made by the
  release checks. Physical phone and actual 16KB-runtime tests remain distinct.

This package supersedes the older source-only/unchanged-1.0.17 notes below.
Full translations remain deferred; English and existing regional wording remain.

### Broader product list — current position

This is the wider feature list the owner asked to resume, not just the latest
paint/save fixes. It supersedes older unchecked rows where the feature now exists.
English stays the initial app language; the owner's latest decision defers full
translations. Optional automatic translation is a later candidate, not installed.

| Item | Already available | Remaining work |
| --- | --- | --- |
| Languages | AU/NZ/UK/US English terminology and regional prompt guidance | Full interface/AI-text language selection deferred. Consider optional on-device translation rather than owner-written language packs; still needs UI integration and language-user validation. |
| Rooms, styles and palettes | 42 room/outdoor types, 23 styles including regional influences, 12 palettes | Broader illustrated inspiration: currently six bundled room examples. Existing lists are not missing; image coverage can grow. |
| Local materials | Wall paint, wall/floor/splashback tiles, imported tile sample, independent grout, saved selections/plane mapping and AI polish | Dedicated wallpaper with repeat/offset/perspective; further finish types and tricky-boundary quality work. |
| Precise editing | Focused update, crop handles, markup/shapes/notes, local surface layers | Reopen/edit saved crop/markup geometry; provider mask transport/compositing and checks for changes outside the target. Prompt-only precision is not an enforced pixel boundary. |
| AI quality and alternatives | Multi-photo analysis, reusable facts, editable plan, saved version recipes and 1/2/3 distinct directions | Controlled real-model/quality comparison and assessment of materially different results. Owner reports the corrected polish worked well; no automatic paid retries. |
| Speed | Loading/progress states, preview resizing and compact thumbnails | Representative large-project timings, then measured decode/render/export improvements on Chrome and S21. |
| Saving | Device autosave, complete portable files, Save/Open/Save as, separate-copy restore, additive room import and retained API keys | Durable Chrome file handles and Android document-URI links across restarts, with permission/conflict recovery. File-link work was inspected but no implementation changed in this regroup. |
| Camera and sharing | Camera/gallery entry, captured-view analysis/redesign, aligned still overlay, image save/share and before/after slider | Export comparison/camera composites; tracked moving-camera room transformation is a separate later feature. |
| Platforms | Shared Flutter source; Chrome current; requested test APK 1.0.18 | Finish S21 acceptance, then iPhone file/share/Keychain parity. Native desktop packaging follows later. |
| Release/business | Offline sample, current walkthrough recordings, BYO AI keys, feedback drafts and tester-service preparation | Owner support address/hosting, real report delivery/privacy page, funded tester setup if wanted, signing/store accounts/testing and eventual billing. No hosting or support address exists yet. |

Next implementation should be selected from this product list. Language translation
is deferred; do not begin foreign-language rollout or buy/deploy a translation
service from the earlier provisional choice. English app/project data are unchanged.
See [translation options and decision](docs/PRODUCT_NOTES.md#language-decision--23-november).

### Active follow-up checklist

- [x] Refresh/resume: remember main tab, project, workspace tab/mode and selected
  image, Settings and the Back stack. Reopen Colours & tiles at its saved phase,
  plus workspace full-screen viewer/comparison/crop/markup pages. Navigation is a
  local device preference, excluded from project files. Invalid/deleted/archived
  destinations fall back safely. Dialogs and pending AI sends are never replayed.
- [x] Correct the two button labels in the owner's requested order: first
  Review and send AI polish at the bottom; second Polish with AI in Refine.
  The first prepares instructions; the second opens review/confirmation before Send.
- [x] Label follow-up: 33 existing paint/AI workflow tests pass, clean analysis
  (37s) and refreshed paint help capture/full MP4 decode pass. Source `e0ef2fa1ee`;
  web build (49.7s) and actual desktop/phone button-order checks pass. Phone
  screenshot inspected. No paid AI call or APK. Earlier navigation regression below.
- [x] Rename selected-image Apply update to Review & generate change; explain that
  it creates another AI version and does not approve/overwrite the selected design.
- [x] Four refresh regression workflows and mocked pending-confirmation reload
  pass; refresh does not create extra image versions or make AI requests. Help
  captures/MP4s refreshed. Latest source: `e0ef2fa1ee`, same localhost:7357.
- [x] Refresh/review verification: 401 full-suite tests pass (97s), clean analysis
  (49s), web build (104.9s), seven help captures and full MP4 decodes pass. Actual
  isolated desktop and phone Chrome refresh/Settings Back/Finish restoration and
  prepare-before-send flows pass; screenshots inspected. Docs/private-file ignores
  checked; commit reviewed batch locally. No paid AI request, APK or data reset.
- [x] Diagnose the supplied tile images: owner confirms they are Local finishes /
  local preview versions; an AI attempt failed and left the preview selected.
  This does not mean the owner never attempted AI. Local masks do not recognise
  windows/fixtures. Clarify that saving the preview does not run paid AI.
- [x] Fix finish-polish inputs: clean same-view design first, rough guide second;
  explicit physical splashback boundaries, protected window/tap/cupboards, and
  separate tile/grout intent. Retain the selected newer design, not an old original.
- [x] Recover polish image roles from saved local recipe/source and current or
  legacy correction drafts after reopening. Offer Polish saved finishes with AI
  directly in Refine. Missing clean source blocks sending rather than falling back
  to the rough guide. One confirmed image request; Cancel sends none.
- [x] Keep Polish with AI pinned in Select and Finish, including expanded tile
  controls. Label clean design / rough guide in confirmation. Preserve guide as
  parent and clean source as source; allow same-room supporting design images in
  project files and remap them on restore. Reject unrelated/missing/self references.
- [x] Verification: 396 full-suite tests pass (100s), 46 related checks pass after
  suppressing the misleading broad-design warning for finish-only requests;
  final analysis clean (23.7s),
  refreshed paint clip passes capture, H.264/timestamps and full decode. Web source
  `7821f8aa18`, same localhost:7357. No APK or paid AI call.
- [x] Final web build passes (53.3s); actual isolated desktop/phone browser checks
  pass for reopened polish, pinned action in both phases and custom grout. Screenshots
  inspected. Owner reports the real AI polish now worked well. Next feedback:
  preserve current screen on refresh, review instructions before sending, refine
  polish placement and clarify the next selected-design update action.
- [x] Expand the existing independent grout picker: pure white, pure black, grey,
  warm, light and dark presets plus custom hex colour. Tile colour remains separate.
- [x] Simplify normal file saving to Save project and Save project as. Remove
  duplicate plaintext backup-snapshot actions; keep encrypted export collapsed
  under Advanced with explicit exported-copy-only protection.
- [x] Selected designs default to Precision with only Update this design. Hide
  the original whole-room brief until New design/Partial is explicitly chosen;
  clear a completed update on its new result, preserving the version recipe.
- [x] Explain Full/Partial/Precision in place and summarise Partial's selected items.
- [x] Reuse another room's saved style/palette in the same project, preferring
  approved design choices. This is local reuse, not model training; room photos,
  facts, geometry, Keep choices and instructions are not copied.
- [x] Separate tile opacity from area, add directional/all-side boundary growth,
  four-corner full-splashback fill/perspective and persistent slider/scroll state.
- [x] Owner confirms API-key saving works. Do not request that same acceptance again.
- [x] Agent-run real Windows and OneDrive Renos folder tests pass: Save, autosave,
  Save as without changing the earlier file, reopen, restore-as-copy, write failure
  recovery, encrypted copy, wrong-password rejection and unchanged readable source.
  Generated fixture photos only; new uniquely named test folders, no existing file
  edits/deletes. These test disk round trips, not OneDrive cloud sync or phone UI.
- [x] Full suite: 394 tests pass (86s), clean analysis and seven refreshed help
  captures/full MP4 decodes. After fixing the editor progress-slot height, all
  28 related paint/refinement tests pass too. Actual Chrome single-field refinement,
  project look reuse, complete Save as and explicit encrypted-export scope pass.
- [x] Final preview source `2643765277`, same localhost:7357. Clean final analysis
  (27.2s), web build (63.3s), actual desktop and phone-sized refinement/look reuse/
  Save as/encrypted-export checks pass; screenshots inspected. Documentation links
  and private-file ignores checked; commit reviewed batch. No APK or paid AI call.

- [x] Replace the project row's ellipsis with a visible delete icon. Opens the
  existing typed confirmation, optional backup and recoverable archive/delete.
  Five project-management tests and clean analysis (25.2s) passed; web rebuilt
  (63.6s) as `c9a6649c1e` at the same localhost:7357. No new APK.
  Actual isolated Chrome check passed: bin icon opens confirmation; Cancel retains
  the sample project. List screenshot inspected.
- [x] Remember provider keys across browser restarts; explicit remove option,
  separate encrypted storage and no credentials in project files. No login needed.
- [x] Put a compact visible Autosave switch beside normal save controls; remove
  the hamburger-only toggle. Keep local work/file status distinct.
- [x] Finalise Save/Open/Save as, optional backup snapshots and recoverable project
  archive/delete; distinguish duplicate names without ugly automatic timestamps.
  Archived/deleted projects are also excluded from Continue and selected home covers;
  restoring them restores their rooms/history without copying or erasing photos.
- [x] Keep the Whole room on/off choice visible and collapse detailed subcategories.
- [x] Add a clear selected-design update field and focused-edit action; preserve
  original broad instructions and keep/protection fields for their own purpose.
- [x] Make local paint-to-AI polish a dedicated narrow edit, without inherited
  whole-room changes or previous correction text; improve boundary correction.
- [x] Plan materially different multiple designs within the chosen palette, with
  explicit cabinet/fitting/material alternatives rather than restaging.
- [x] Make temporary notices dismissible and nonblocking; prevent stale queues.
- [x] Implement remaining local feature gaps: region wording selection, usage/cost
  records, optional sourced-reference workflow and better local tile rendering.
  These checkmarks record implementation and the verification below; real
  provider/device acceptance remains separate. Browser vault restart/removal passed
  with synthetic keys. Research currently uses direct OpenAI and an explicit paid
  confirmation. Costs are image-only USD estimates for known rates, not a wallet.
  Imported textures and reviewed four-corner tile mapping improve previews; they
  do not provide automatic semantic wall recognition or measured geometry.
- [x] Refresh all seven current app-widget recordings, including selected-image
  update/cancel and narrow paint polish. Simulated camera/AI; no user store access.
  MP4 codec/timestamps and full decodes verified before publishing bundled assets.
- [x] Complete full regression (388 passing tests), plus 24 related checks after
  the final archive/Continue visibility fix. Release web build passed (48.2s).
  That full-batch Chrome source: `ac96247b07`, same localhost:7357, no new APK.
  Actual desktop and phone-sized Room/Style/Refine/Ideas navigation passed;
  screenshots inspected. Actual browser selected-update, Autosave reload retention
  and typed archive/restore passed in disposable profiles. Synthetic vault fixtures
  passed reload and separate-provider removal. No paid provider request was made.
- [x] Final source analysis clean (17.7s), documentation links validated, immutable
  brief unchanged, private settings/project ignores checked; commit reviewed batch.
- [ ] External release items: live tester hosting/funding, support delivery/privacy
  hosting, store accounts/signing/testing and iOS build/device access still require
  their actual services/access. Prepare code/docs without spending or deploying.
  Owner confirms no hosting or support address yet. Do not deploy or invent one.

### Remaining work in priority order

1. Windows/OneDrive disk save round trips are now automated and passed; the owner
   confirms key retention. Continue platform chooser/restart acceptance on S21
   after the next requested APK; do not repeat these as untested code gaps.
2. Accept one real photo analysis/design;
   compare three materially different concepts, a focused selected-design update
   and paint/tile-only polish. Check actual boundaries and unrelated details.
3. Review the selected-image-only update screen, reusable project looks, four-corner
   splashback fill, directional growth and persistent sliders on real room images.
   Regional wording, approximate costs, optional research and help are implemented.
4. Test APK 1.0.18 now packages all completed post-1.0.17 changes. Check S21
   update/data continuity, restart, camera/gallery/Live overlay, zoom/crop/markup,
   finishes, Save/Open/share, Help and interrupted/offline/error recovery.
5. Before public release: support/report delivery, privacy host/page, production
   identity/signing, Play Console setup and required release testing. Hosted tester
   allowances additionally need hosting/funding; BYO-key testing needs neither.
6. Later work: durable Android external-file links, same-room edit reconciliation,
   automatic semantic surface selection/enforced masks, tracked moving-view AR,
   complete billing/provider balance, full translations, iOS parity and native
   desktop packaging. Current Live remains an aligned still-design overlay.

Use **Follow-up implementation** at the top of FEATURE_STATUS.md for coverage,
including partial and proposed features. Use **Follow-up acceptance** at the
top of docs/TESTING_GUIDE.md for exact actions/expected results. These current
sections take precedence over unchecked or source-only notes in older history.

- [x] Reconcile today's 11 commit batches against the conversation and actual
  source/tests. Distinguish implemented code, visual acceptance and future work.
- [x] Chrome source is `e0ef2fa1ee`; requested APK 1.0.18+19 now packages the
  same application source. Earlier named APKs and their checksums are unchanged.
- [x] Recheck actual desktop and phone-sized Chrome Room/Style/Refine/Ideas navigation and inspect
  screenshots. Prior workspace automation stall did not reproduce in this pass.
- [x] Agent tested real Save/Save as/autosave/Open/restore using new generated
  fixture files in Renos, preserving all old files. Actual browser Save as also
  retained both rooms, the reused palette and separate room instructions.
- [ ] Accept the new compact controls and all three modes in Chrome, then one
  owner-confirmed analysis/design and a narrow refinement on the actual kitchen.
- [ ] Check actual splashback/wall preview edges, imported material samples,
  reviewed perspective and colour replacement; these remain visual previews.
- [ ] Install requested APK 1.0.18 and repeat S21
  camera/Live, permissions, storage, vault/restart, save/share and performance tests.
- [x] Regional English selector, returned image usage/dated estimates, optional
  sourced OpenAI research, imported tile samples/reviewed plane mapping, additive
  room import and current recordings are implemented in this follow-up.
- [ ] Owner image-quality acceptance: actual wall/tile edges and focused AI polish;
  materially different paid concepts. Real key retention is owner-confirmed, and
  disk/browser save round trips are agent-verified. Phone chooser/restart acceptance
  follows a requested APK; no cloud-sync claim is made from disk checks.
- [ ] Future product depth: complete all-operation billing/provider balance,
  same-room conflict reconciliation, automatic semantic surface selection/enforced
  masks, durable Android external document links, tracked moving-camera AR and
  full interface translations. These exceed this batch's local follow-up controls.
- [ ] Funded tester service, delivered feedback/reports/privacy hosting, production
  store identity/signing/account/testing and iOS parity remain release gates.

## Prompt enhancement after 1.0.17 — 22 November

### Current test regroup — 22 November

- [x] Source changes: explicit New / Partial / Precise modes, easier whole-room
  switch and Keep exceptions, smaller palettes, clearer analysis/design-plan and
  manual handoff wording, useful first-design inspiration in Ideas.
- [x] Source changes: stronger coordinated concepts and contemporary fittings;
  explain browser keys last until page reload (navigation retains them).
- [x] Confirmed the latest kitchen export in Renos is zero bytes despite a success
  message. Preserve it and all existing projects; root cause is not yet established.
- [x] Add browser file-size verification and a separate download fallback; clarify
  working-file Save, snapshot backup, duplicate-in-app and restore-as-copy.
- [x] Verify actual browser large-file writes and rejection of a false-success
  empty write. Do not count native widget checks as browser filesystem proof.
- [x] Verify smaller splashback patterns, finer grout and optional one-pixel
  selection-edge extension. Local tiles remain approximate 2D previews.
- [x] Run the complete regression suite, analysis and release web build; refresh
  the same localhost:7357 only after these pass. Current APK stays 1.0.17.
- [x] Provide a separate clean kitchen test project; do not reset or delete old
  data. Owner then checks a real destination save/reopen and one paid design.
- [ ] Optional future work: dated web design/product references and usage-based
  per-image/per-room cost estimates. Neither research nor balance tracking is
  currently part of image generation.

Autosave keeps local room edits and updates a connected working file; photos and
completed designs persist when added. Save project includes every room, photo,
design and choice, excluding credentials. A backup exports the same contents as a
fixed snapshot. Restore adds a separate project; Open checks identity/conflicts.
There is no project merge feature. A fresh test means a new separate project.

Verified current source `68527c827a`: **374 tests pass** (80s), clean analysis
(13.5s), release web build (46.9s), same localhost:7357. Actual Chrome bridge
checks pass for a 16 MB write and every-byte read-back, and rejection of a no-op
write leaving an empty file. The production-app Open/Save path writes a valid
372 KB kitchen project in a disposable profile and retains it across app reload.
Deeper workspace browser automation stalled; native tests cover those controls.
Real OneDrive save/reopen and
paid image-quality comparison remain owner acceptance tasks; no new APK or paid
provider request was made. See the fresh-test steps in the testing guide.

### Previous verified milestone

- [x] Ask analysis for one decisive scheme with specific material/surface choices,
  fittings, main/task lighting, staging and preserved features, rather than a
  generic restatement of the inventory or approval request.
- [x] Enable newly analysed current proposals for normal designs; keep editable
  opt-out and current user choices authoritative. Reuse photo facts after choice
  changes while excluding stale proposals, without requiring paid reanalysis.
- [x] Share composition across setup/workspace/Live; keep precise correction
  narrow and multiple ideas free to reinterpret unapproved suggestions.
- [x] Keep detailed three-concept prompts within the request limit by shortening
  repeated generic guidance and excerpting optional AI observations when needed;
  retain complete written instructions, proposals and saved analyses. Verify
  source `71336f78f2`: 368 tests, clean analysis and release web build pass.
- [x] Refresh localhost:7357 and check actual 390×844 Chrome sample import and
  Room/New design controls in a disposable profile. Prepared-preview request
  content is verified by widget tests; deeper browser scroll automation is limited.
- [ ] Compare the same original kitchen and brief at the selected model's High
  quality, with/without the AI proposal, then refine the preferred result. Owner
  confirms each paid action; exact browser-session model/settings remain unknown.
- [ ] Include this follow-up in a new phone package only when requested.

## Requested test release 1.0.17 — 22 November

- [x] Bundle the explicitly authorised kitchen before/after and historical saved
  prompt, plus a later different-view idea board with its follow-up labelled as
  illustrative. Strip original metadata; keep customer originals unchanged.
- [x] Add Help offline replay with stages/playback, saved brief, zoom/compare and
  a separate reusable practice project. Viewing/replay sends no provider request.
- [x] Prepare HTTPS tester access with separate encrypted invitations, server-side
  attempt quotas/expiry, fixed model, durable reservations and duplicate prevention.
  BYO keys remain separate. No funded service is deployed or activated.
- [x] Clean remaining visible RenoVision labels without changing package/storage/
  signing identity. iOS/native desktop runtime verification remains separate.
- [x] Add the explicitly requested seventh active document:
  [Google Play release guide](docs/GOOGLE_PLAY_RELEASE.md).
- [x] Verify/package 1.0.17+18 from `d19f2fd3d2`: 363 tests, clean analysis,
  web/Android release builds, actual Chrome and read-only Android emulator sample,
  practice/restart and settings checks. Keep published older APKs unchanged.
  Refresh the same localhost:7357 desktop preview; no paid AI or deployment.
- [ ] Confirm approximate $1/tester currency, hosting, funded model and measured
  quota/cost before activating trial access. Current quotas are not dollar credits.
- [ ] Complete physical S21 acceptance and the public release gates in the guide.

## Confirmed release order — 22 November

The owner wants Android perfected on their S21 first, followed by iPhone at the
same functional standard because most available friends/testers use Apple phones.
Treat accepted release-candidate criteria as the milestone; focus work on the
existing core workflow and release gaps. Google Play remains the primary launch.

1. **Android acceptance:** package current source only when requested; test on
   S21 and a second Android configuration. Prioritise useful first designs with
   little prompting, reliable save/reopen, camera/Live, refinement, local finishes,
   history, export/share and backups. Close privacy/reporting/release gaps below.
2. **iPhone parity:** after Android acceptance, complete native file Save/Open/
   restore, image save/share, Keychain, feedback/report delivery, display branding,
   permissions and camera/lifecycle behaviour. Reuse the shared Flutter features
   and portable project format; verify parity on an actual iPhone and retain
   Android regression checks. macOS/Xcode and signing access remain prerequisites.
3. **Friends' beta:** prepare TestFlight when Apple account/build/review setup is
   authorised. Test the same workflows and collect genuine usability/design-quality
   feedback; feed shared fixes into Android and Chrome too. No invitations,
   membership payments, paid AI requests or uploads are authorised by this plan.
4. **Google Play release:** proceed when its release gates and Android closed test
   are satisfied. iPhone feedback informs the product but does not count toward
   Google's Android testing requirement. An authorised Play closed test can run
   alongside iPhone preparation. Apple public-store release is a separate decision.
5. **Desktop later:** keep the existing Chrome workspace current; native Windows
   packaging and cross-device sync are later milestones.

- [ ] Record S21 release-candidate acceptance and remaining blocking defects.
- [ ] Complete and verify the iOS parity checklist below.
- [ ] Run a genuine friends' iPhone beta, then address shared findings.
- [ ] Complete Google Play's applicable testing and production release gates.

As checked on 22 November, new personal Play accounts need 12 continuously
opted-in testers for 14 days before applying for production access. Apple external
TestFlight testing needs a beta build approved for that testing route. References:
[Google testing requirements](https://support.google.com/googleplay/android-developer/answer/14151465?hl=en),
[Apple TestFlight](https://developer.apple.com/testflight/).

## Better first designs and local finishes — 22 November

- [x] Make wall tiles discoverable with room-aware Finish shortcuts: Wall tiles,
  kitchen Splashback tiles, Bathroom wall tiles and Shower wall tiles. Reuse
  selected regions/colours and existing recipes; keep floor layers separate.
  Omit shower shortcuts for powder rooms/toilets. No automatic paid requests.
- [x] Wall tile shortcuts, source `74d73a34cf`: **354 tests pass**, clean analysis
  (10.0s), release web build (48.1s), including retained regions/colours and
  room-specific save/reopen. Published APK 1.0.16 remains unchanged.
- [x] Actual 390×844 Chrome kitchen shortcut/save/reopen check: public kitchen
  fixture, isolated profile and simulated project picker, no key. Evidence:
  `output/wall-tiles-browser.log` and ignored screenshots.
- [x] Request a richer visible room inventory and concrete scope-aware design
  initiative with few comments; retain the existing analysis response schema.
- [x] Automatically add matching photo observations to New design requests in
  workspace/setup, including final prompt preview. Reuse facts across preference
  changes; keep the optional AI-written brief's strict context/review guard.
- [x] Exclude facts for a different working image/view set and from automatic
  precise-polish requests. Keep current photos/explicit user requirements primary.
- [x] Extend local masks to wall/floor/splashback paint and square/rectangular/brick
  tile previews, colour/grout/scale/angle; no AI calls while experimenting.
- [x] Persist layers/drafts/recipes in existing project and protected copies;
  retain legacy paint and originals, source links and approved baselines.
- [x] Finish with AI saves the composite and prepares one precise correction
  for selected finishes together; confirmation and paid request remain separate.
- [x] Source `b95048b5fc`: **350 tests pass**, clean analysis (11.4s), release web
  build (55.5s). No paid AI calls, new APK, data reset or icon change.
- [x] Actual 390×844 Chrome check: open public sample, select a local region,
  choose floor/rectangular tiles, save and reopen with the recipe restored.
  Isolated profile, simulated project picker, no key; evidence in
  `output/analysis-finishes-browser.log` and ignored screenshots. Same localhost:7357.
- [ ] Accept on S21 after a requested APK; compare first-result quality with few
  comments, multiple views, protected features and one optional final polish.
- [ ] Real tile textures/material references, plane/perspective mapping, semantic
  selection and a product catalogue remain separate work. Local patterns are
  approximate 2D previews, not measured tiles or photorealistic materials.

## Brief completeness and Generate guidance — 22 November

- [x] Follow-up `56814171d1`: add a pinned Proceed with the current brief checkbox
  to the checklist, switching Refine brief to Proceed even below 75%. Carry that
  review into the current send confirmation without repeating the same guidance.
  Reset the checkbox on reopen; close/cancel do not send or acknowledge. Existing
  required-input/connection/paid-send guards and the 75% persistence rule remain.
- [x] Follow-up verification: **343 tests pass**, clean analysis (12.3s), Chrome
  release build (57.2s), and actual 390×844 checkbox/Proceed/reset/Close interaction
  at 65%. Mock tests verify the paid-send boundary; browser uses a public sample,
  isolated profile and no key. Evidence: `output/brief-proceed-*.log`.

- [x] Pin a live Brief % above Generate on Room / Style / Refine / Ideas, with a
  tap-to-review checklist. Keep this distinct from account/profile completion,
  camera scanning, measured photo quality or AI image-quality confidence.
- [x] Score normal designs from photo, room type, goal/scope, style, palette and
  included layout rule. A generic full-room concept is valid but has less direction;
  style plus palette can complete it without mandatory prose. Do not award points
  for extra photos, paid analysis, a provider connection or more output images.
- [x] Use a short photo/instruction/retain-rest checklist for precise correction.
  Keep actual required-input and paid-request guards; optional direction is advisory.
- [x] Fold suggestions into existing send confirmation. Refine brief returns to
  relevant controls and scrolls the workspace to them; Setup/Live route to their
  relevant step/panel. Cancel/refine sends no AI request or review acknowledgement.
- [x] Remember proceeding at >=75% per room and edit mode on this device. Suppress
  the coverage reminder, not paid consent. Show it again below 75%; always keep
  the footer checklist accessible. Reminder preference is not a project edit/export.
- [x] Treat a failed reminder-preference write as best-effort: no duplicate AI
  request, no discarded result, and the reminder remains eligible next time.
- [x] Source `65936b5efb`: **342 tests pass**, clean analysis (11.1s), Chrome
  release build (61.9s). Tests include live score edits, low-coverage proceed,
  refine/cancel without requests, 75% acknowledgement/reload/mode isolation,
  falling below threshold, blank-precision guard and preference-write failure.
- [x] Actual 390×844 Chrome check: the indicator stays visible in all four tabs,
  its checklist/refine action opens the right inputs, and typing a goal updates
  65% to 75%. Public sample, simulated picker and isolated profile only; screenshots
  and `output/brief-review-browser.log` remain ignored. Same localhost:7357 origin.
- [ ] Accept on S21 after the next requested APK; preserve published 1.0.16.

## Lighting requests and international wording — 22 November

- [x] Make selected/full-room lighting updates explicitly replace visible main
  fittings, not just add accent strips. Keep ceiling structure, protected fittings,
  existing positions and task/accent-only corrections; do not invent unseen lights.
- [x] Ask analysis to identify visible main fittings/locations separately from
  task/accent lighting. Clarify regional English aliases in analysis/generation,
  including basin bowl versus vanity cabinet/counter scope, without blind substitution.
- [x] Source `50196e8c85` passes **335 tests**, clean analysis (12.7s), and Chrome
  release compilation (56.0s). Same localhost:7357 preview; no new APK or paid AI.
- [ ] User-test real generation: old main fitting visibly replaced, protected fitting
  retained, under-vanity-only correction stays narrow. No paid test has been run.
- [ ] Proposed Language & Region setting: Australian/NZ English, UK English and
  US English first, with device suggestion/manual override and AU fallback. Use
  stable room/item IDs, regional UI labels and a captured wording profile in future
  generation recipes; preserve existing instructions and history. This setting is
  not implemented by the current shared terminology guidance.
- [ ] Additional interface languages need localized app text, platform delegates,
  dates/plurals/layout testing and reviewed translations. Do not describe an AI
  glossary or English-style choices as a translated app. Native locale/phone
  acceptance and a requested APK remain separate steps.

## Main navigation follow-up — 22 November

- [x] Put Projects first and select it initially, followed by Explore and Library.
- [x] Remove the redundant Settings bottom tab; the top-right cog opens Settings.
  Back returns to the previously selected tab. Update help ordering and Explore's
  project shortcut without changing saved projects or AI settings.
- [x] Adapt existing navigation/settings/feedback and responsive checks. Source
  `75ffe41898`; evidence is in `output/navigation-review-*.log`. No new APK or AI call.
- [x] Pass **332 tests**, clean analysis (11.2s), Chrome release build (56.5s)
  and an actual 390×844 browser check of tab order, initial Projects and cog/Back
  from all three tabs in an isolated profile. Same desktop address: localhost:7357.

## Workspace testing feedback — 22 November, source after APK 1.0.16

- [x] Confirm room analysis sends the working image plus included context photos;
  the confirmation lists the exact inputs. Uploaded rooms support six photos.
- [x] Compact palette tiles/swatches and use two columns in the full chooser.
- [x] Show ten curated common styles first, then pages of at most ten; keep
  cross-page selections and a visible selected-style summary, including regional styles.
- [x] Keep Autosave in More tools and replace its permanent footer with Generate
  on every tab. Retain pending/save-failure status, one mounted generation session,
  explicit paid confirmation, cancellation, result-save retry and exit guards.
- [x] Add saved Full room (all) / Partial scope, independent of precise correction.
  Full room includes normal surfaces/fittings updates, with disabled included-item
  controls and protected/Keep exceptions; Partial exposes individual choices.
  Preserve partial choices when switching modes and through backup/recipe reuse.
- [x] Keep existing layout/walls on by default; full-room renovation does not imply
  moving architecture. Fix item-choice writes for related room types such as Ensuite.
- [x] Collapse observations/AI prompt details initially; move manual copy/import
  under Refine. Ideas reviews/compares/selects results; a completed batch opens it.
- [x] Pass **332 tests** for source `c2d523f4c0`, including scope/backup/recipe and
  pinned-generation confirmation/cancel checks at phone width. No paid AI requests,
  customer-project edits or APK rebuild in this source follow-up.
- [x] Clean analysis (9.9s), Chrome release compilation (57.6s), and actual
  390×844 browser checks: public sample import, all four tabs, pinned Generate,
  style pagination and Partial selection. Picker is simulated; normal profile is
  untouched. Preview remains http://localhost:7357; screenshots/logs stay ignored.
- [ ] Package for S21 only when requested; keep published APK 1.0.16 unchanged.
- [ ] Refresh the affected video clips after this workspace layout is accepted;
  existing recordings still show the prior control locations. Underlying flows remain.

## Requested test APK — 21 November, 1.0.16+17

- [x] Package all completed features from shared source `aba3ee136c`, including
  room deletion/recovery, typed Live names, tap-wall recolouring/layer deletion,
  save-then-review AI finishing and seven recorded help transactions.
- [x] Pass **327 tests**, clean analysis and Android release compilation (20.4s
  after the video correction). Verify identity/signature against 1.0.15, icon A,
  public asset hashes, private-file exclusion, optional camera and restricted sharing.
- [x] Verify 64-bit ELF LOAD and APK ZIP **16KB alignment**. Runtime acceptance on
  an actual 16KB Android device/emulator remains a launch gate.
- [x] Install/launch the final APK on an isolated read-only API 37 emulator
  (4KB pages), retaining its existing project data. Native help confirms 27s
  duration, advancing frames, pause, actual seek to 25s, fullscreen and written
  fallback. Chrome release rebuild (66.3s) and actual help/seek checks pass at the
  existing localhost:7357 origin using a disposable test profile.
- [x] Replace browser-generated video timestamps after native playback exposed
  incorrect duration/frozen frames. Re-encode all seven clips as silent, zero-based
  constant-rate H.264 baseline MP4s; full-decode/timing checks pass. FFmpeg is a
  development tool only, absent from the app and source control.
- [x] Preserve published APKs 1.0.10–1.0.15 and their checksums, app identity,
  customer stores/keys, original photos and the brief. No paid AI calls or publication.
- [ ] Complete S21 acceptance: install over the current app, check existing work/
  keys, room delete/recovery, wall recolour/delete/reopen, help playback and Live.
  Test real OpenAI/Gemini output and failures separately with owner-approved spend.

Package: `output/mobile-test/renovision-test-1.0.16.apk`, alias `renovision-test.apk`.
83,668,388 bytes; SHA256
`F70B4277E1259501EB76D09EB2316E9364B9913E83FC6576A87411840F1245FF`.
This is a private-test update, not a Play production release. Further APKs need
a user request. All launch gates below remain applicable.

## Public launch review — 21 November 2026

**Decision: enough working product for a controlled beta; not ready for public
Google Play production.** The existing 327 passing tests/clean analysis are evidence
for source behaviour, not store compliance or current phone acceptance. Shared source
is `aba3ee136c`; the requested 1.0.16 package includes the latest paint/help/room
changes. Current physical-phone acceptance remains. The user confirms they have
**no Play Console account yet**.
Keep Standard with users' own OpenAI/Gemini keys as the proposed first-release scope.
The original brief remains unchanged; this is the later launch-readiness assessment.

Owner clarification after this review: **finish the app to release-candidate
standard before paying/registering for Play Console**. Do not create an account,
make a payment or invite testers now. Google-managed checkout is preferred; the
paid-download versus in-app unlock choice remains undecided. Keep the owner's
personal feedback email private using a receiving service and separate public
support mailbox/alias, rather than an email/decryption key embedded in the app.

### Launch gates, in implementation order

- [ ] **Owner setup/decisions:** when the release candidate is ready, register/verify
  Play Console; first choose individual or
  genuine organisation publishing, developer identity/support email/privacy host,
  permanent production package ID, initial countries and free/paid/unlock approach.
  A new personal account needs 12 continuously opted-in closed testers for 14 days,
  followed by a production-access application. The later test is an invited
  opt-in test, not the first downloads or a request for public star ratings.
- [ ] **AI reporting and safety:** add Report this design inside the app with real
  in-app submission, delivery status and owner review. Current saved feedback drafts
  and external email/form handoff are insufficient for the AI-content reporting rule.
  Choose a minimal reporting endpoint/service and retention policy; never send API
  keys or automatically attach private room photos. Verify provider safety/refusal paths.
- [ ] **Privacy/deletion:** publish an app-specific privacy page and link it in the
  app/listing. Map photos, prompts, provider traffic, keys, reports, sharing and SDKs
  into Data safety. Choose/disclose Android OS backup behaviour: current XML excludes
  only the two provider secret stores, not project/photo data. Add or clearly document
  permanent local deletion and trash retention; recoverable room/design deletion is
  not a purge. Review the merged legacy READ_EXTERNAL_STORAGE permission. Do not
  add broad media permissions when system pickers suffice.
- [ ] **Production identity/signing:** replace the example identity and debug release
  signing only after a migration plan. Use a private upload key/Play App Signing and
  a signed Android App Bundle, with a new version code. Target SDK 36 is already
  configured; verify the final bundle's native 16KB support, permissions and devices.
  Existing test app stays installed until portable projects are restored/checked in
  the production app. Changed identity/signature does not automatically migrate its
  private Hive data or Keystore keys; provider keys are entered again separately.
- [ ] **Phone release acceptance:** package the latest source when requested and test
  on S21 plus Android 16/16KB emulator/device: install/update/import, restart, camera,
  gallery, Live, 1/2/3 concepts, refinement, paint/recolour/delete, compare, videos,
  Gallery/share, plain/protected backup and failures. Measure larger projects, memory
  and the current 64MiB-photo/100MiB-file backup limits. Verify offline/rate-limit/
  timeout/low-storage/background behaviour without duplicate paid retries. Current
  Android file destinations are reselected, not durable Word-style overwrite links.
- [ ] **Consumer/reviewer access:** make BYO developer-key setup and separate provider
  costs clear before purchase/use; validate real OpenAI/Gemini image quality/cost.
  Supply private, valid review instructions/access so Google can test AI without
  creating/funding its own provider account. Do not embed a shared company key.
- [ ] **Commercial/store preparation:** choose paid download versus free download
  with later in-app unlock before launch; configure payments/entitlements if applicable.
  A published free app cannot simply become a paid download. Prepare descriptions,
  approved A store icon, feature graphic, real phone screenshots, content rating,
  audience/ads/access declarations and licenses. Finish real task-based help clips;
  the longer store preview video is optional. Remove prototype-facing release copy.
- [ ] **Play rollout:** upload first to internal testing, fix pre-launch findings,
  run the applicable closed test with genuine feedback, apply for production access,
  then submit for production review. Monitor Android vitals and support after release.

**Safe v1 scope:** room-photo/camera capture, AI concepts and prompt-guided refinement,
local wall recolouring, comparison, history and portable projects. Explain that AI
corrections have no enforced hard mask and Live is a generated still overlay at a
matching viewpoint. Do not market instant moving-camera VR or guaranteed pixel locks.
User RenoVision accounts, managed Pro credits, cloud sync, wallpaper, extra providers,
semantic wall segmentation and native Windows packaging can follow. Durable linked
files are desirable, but a clearly labelled, tested manual export/Open workflow can
serve v1. Full local-photo encryption is an assessment, not a blanket release rule.

Official requirements and links are in
[the current Play research](docs/PRODUCT_NOTES.md#google-play-launch-requirements--checked-21-november-2026);
[release acceptance](docs/TESTING_GUIDE.md#public-release-acceptance--21-november-review)
tracks manual evidence. No account, signing identity, key, backend, build or upload
was created/changed by this review. No paid AI calls or customer-data edits occurred.

## Apple readiness — inspected 21 November

Priority confirmed 22 November: this is the next platform milestone after Android
acceptance, enabling friends' beta feedback. It does not require a second Flutter
app or an immediate public App Store launch. The checklist remains incomplete.

- [x] Confirm shared Flutter/iOS project, camera/photo purpose strings, iOS-capable
  camera/gallery/video plugins and shared room/design code exist. No iOS build or
  physical iPhone acceptance has been performed.
- [ ] Implement iOS project Save/Open/backup restore: file_transfer_native.dart
  currently supports only Android.
- [ ] Implement iOS image save/share: creation_export_native.dart selects an
  unsupported implementation outside Android.
- [ ] Add persistent provider-key storage with iOS Keychain; current iOS path uses
  SessionSecretStore, losing the key on restart. Native feedback handoff also remains
  Android-only; future in-app HTTPS reporting should have a shared implementation.
- [ ] Finalize iOS display name (currently Renovision Ai), bundle ID/signing and
  permissions; build/test on macOS/Xcode and iPhone, then consider TestFlight/App Store.
  This is a port/verification batch using the shared app, not a second rewrite.

## Room management, paint and recorded help — source after 1.0.15

- [x] Replace default text-first help with recorded real-widget transactions:
  seven captioned MP4s, playback/seek/full-screen controls and written fallback.
  Use fictional samples/disposable stores; label simulated AI/camera/file pickers.
- [x] Add visible room deletion with exact-name confirmation, Undo and persistent
  Deleted rooms recovery. Retain photos/designs/settings/approvals and include
  deleted rooms in portable copies. Block deletion during active AI requests.
- [x] Save Live room type immediately even with autosave off; normalize old stored
  type labels and generic Unspecified/Live names without overwriting custom names.
- [x] Make tap-wall then colour the default local paint path. Add boundary
  sensitivity, compact reusable regions and pinned delete selected/all controls.
  Keep optional manual tools for ambiguous boundaries, not mandatory brushing.
- [x] Persist empty/edited layers through reopening; clearing saved paint can
  create a new unpainted version without changing its parent or original.
- [x] Reuse the same wall selection for replacement colours. Finish with AI saves
  a rough preview and prepares a reviewable correction; it does not call AI itself.
- [x] Make unsent local feedback explicit. The owner destination remains pending;
  no email, form submission or paid app AI call was sent during this batch.
- [x] Verify **326 tests**, clean analysis, Chrome release compilation (78.9s),
  Android Kotlin/plugins (2m 52s), seven MP4 metadata/decode/seek/timing probes,
  and documentation links. Source `aba3ee136c`; no new APK or paid app AI request.
- [x] Check actual Chrome release Help navigation, playback/pause, near-end seek,
  full-screen round trip and written fallback/disposal in an isolated profile.
- [ ] Phone acceptance of tap-wall boundaries/speed, video playback and room
  delete/restore. Keep existing data when installing a future requested update.

That source batch did not package an APK; it is now included in 1.0.16 above.
Keep published 1.0.15 and confirmed icon A unchanged;
build another package only on request. Remaining main priorities are durable
Android file linkage, reusing photo facts independently of design preferences,
enforced AI masks and representative larger-project/device/provider measurements.

## Launch walkthrough and short help videos — agreed direction, 21 November

The in-app help should feel like small sections of a real launch walkthrough:
show a person completing a task, the taps and the resulting change. The current
seven recorded demo clips are the first implementation; simulated camera/AI/file
selection does not complete the production recording requirement.

- [ ] After the release interface is stable, record real Android transactions
  using a dedicated sample project, native camera/gallery/file pickers and actual
  saved results. Keep customer projects, notifications and credentials out of footage.
- [ ] Split help into one task per clip: add a photo, choose style/palette, analyse,
  generate/select concepts, refine a result, recolour a wall, compare, save/open,
  share, and use Live design. Split combined clips where they teach different jobs.
- [ ] Aim for roughly 20–45 seconds per task, with a clear starting screen,
  readable captions, visible taps, natural pacing and a completed result. Longer
  tasks can have chapters; shorten AI waits with an explicit cut/time label rather
  than implying instant generation. Narration is optional; captions must stand alone.
- [ ] Reuse the same footage for a longer launch/onboarding walkthrough covering
  the complete journey. This is an asset plan, not a requested upload/publication.
- [ ] Review on the S21 for legibility, matching controls, replay/seek and access
  from the relevant screen. Re-record affected clips when the release UI changes.

No new APK, paid generation or store publication is requested by this clarification.

## Desktop kept current — 21 November

- [x] Rebuild shared source `aba3ee136c` for desktop/Chrome and serve it at the same
  **http://localhost:7357** address. All current room/paint/AI/help changes are included.
- [x] Add optional `-Release` to the existing launcher, with web-scoped feature
  overrides, local Flutter engine assets and a public-bundle-only static server.
  Byte-range responses fix MP4 duration/near-end seeking on desktop. No-store caching
  updates code/assets without replacing saved browser projects or settings.
- [x] Pass **327 tests**, clean analysis, eight focused responsive checks and the
  actual 1440px Chrome Settings/help/play/pause/seek/full-screen/fallback test.
  Release rebuild: 51.2s. No paid AI, customer-data edits or new APK.
- [x] Document how to restart the same preview after closing it/restarting Windows.
  The packaged native Windows companion remains separate future work.

## Confirmed A icon — 21 November, requested 1.0.15+16

- [x] User confirmed A for now: olive green, cream room outline and sparkle.
- [x] Install the existing reviewed vector artwork across the platform icon assets;
  add Android adaptive/themed resources and matching startup/header/web branding.
  All 40 files match the reviewed A candidate; no generated image/API call needed.
- [x] **315 tests pass**, icon export passes, analysis is clean, and Chrome/Android release builds pass (138.1/155.1 seconds). Source `ce6b2da600`; 77,161,254 bytes; SHA256 `E0A4487484CE5F595559201C39FAB1265F5033528A6C21856770897A8CCC3E0D`.
  Verify the compiled olive/cream icon in the APK, matching 1.0.14 certificate,
  existing app ID, private-file exclusion and unchanged previous APKs.
- [ ] Accept on S21: install over the existing app; check the launcher and header
  show A, then reopen the existing project and saved AI connection.

This selection accepts the earlier offer to apply A and provide an updated test
APK. More packages still need a request. Further icon refinement is optional;
confirmation is no longer a blocker for the current branding.

## Requested test release — 21 November, 1.0.14+15

- [x] Review unfinished conversation items against the actual source and brief.
- [x] Add manual local wall paint: polygon/brush/erase, colour strip/custom hex,
  per-wall layers, shading approximation, Undo/Redo and comparison. No provider call.
- [x] Keep source images and approvals unchanged; save a new lossless PNG and
  local-operation recipe. Bind drafts to their working image, and keep layers
  through reopening and plain/password-protected portable copies.
- [x] Add Japanese, Italian, Moroccan and Indian, plus a regional-influences
  section alongside existing styles (23 styles total; 12 palettes unchanged).
- [x] Include the previously verified Feedback draft/copy/handoff tools in this APK.
  Delivery still needs the owner's public support email or HTTPS form URL.
- [x] **315 tests pass**, analysis is clean, and Chrome/Android release builds pass (111.2/234.8 seconds). Source `ca541ef971`; package size 77,151,194 bytes;
  SHA256 `A81CCF75510CB9C497E7BDA1EF5D69A0D90E9FFEC3C8B76F4CBBCF56BE1F707B`. Existing icon, signing identity and previous APKs preserved.

Next phone test: install over the existing app without uninstalling, reopen the
existing project, try Paint walls without a key, leave/reopen a draft and save a
version. Check regional choices and Feedback draft retention. Physical performance,
real provider comparisons and actual feedback delivery are not established by mocks.
Remaining release priorities: durable document-file linkage, analysis reuse,
enforced AI edit masks and larger-project measurements. A is confirmed above.
Wallpaper, automatic wall detection, tracked AR, accounts/payments and a packaged
desktop companion are later stages, not included in this test APK.

## Feedback follow-up — source after APK 1.0.13, 20 November

- [x] Add Feedback in contextual Help and Feedback and ideas in Settings, with
  Report an issue / Suggest a feature, title/details and a report preview.
- [x] Autosave a separate device-local feedback draft; reopen it from either
  entry point. Keep failed saves open for retry; confirm deliberate draft clearing.
  Feedback text stays out of portable projects and does not change room data.
- [x] Add Copy report and public email/HTTPS-form handoff hooks. Optional diagnostics
  contain only build/platform; no automatic photos, projects, logs or AI settings.
  A handoff never claims delivery, and retains the draft. No submission API/telemetry.
- [x] Verify all 305 tests, clean analysis, Chrome release compilation (42.2 seconds)
  and Android Kotlin compilation. Source stamp `937602d939`. This source was added
  after 1.0.13 and is now included in the requested 1.0.14; no actual report sent.
- [ ] Connect the owner's support email or existing HTTPS feedback-form URL. An
  asynchronous choice is pending; both build-time contact flags currently default
  empty, so delivery is explicitly unconfigured. Do not use the private code repo.
- [ ] Verify real delivery/receipt on Chrome and S21 after contact configuration;
  check missing email client, form login/privacy settings and browser restrictions.
  Hosted forms need the user to paste/submit the copied report; there is no direct
  form POST or server receipt confirmation. See docs/TESTING_GUIDE.md.

## Verified outstanding-items batch — 20 November

Credits/approval review are available again. **All 296 tests pass**, static
analysis is clean, and the final release web build passed in 102.4 seconds.
The requested **1.0.13+14** Android package is built and verified from source
`f69772aaa0` (145.5 seconds). This batch adds:

- Open project keeps portable IDs, resumes an unchanged matching project and
  offers keep-local/open-file-copy choices for divergent work. A first import
  publishes the project last and rolls back only its newly staged data on failure.
- New generated versions capture detached settings, saved analysis,
  provider/model/quality and concept direction alongside the exact prompt.
  History offers Saved settings / Use these settings / Refine this design.
  Older versions retain their original image/prompt without guessed settings.
  Portable copies remap saved-analysis image references. Failed design-record
  writes clean up only that call's new record/image; if record cleanup fails,
  retain its image rather than leave a recoverable record with missing bytes.
- Startup paints a loading surface before storage opens, with non-destructive
  Retry on failure. Existing Hive box names and project data remain unchanged.
- Full-screen Save image / Share creation export only a sanitized PNG copy.
  Android supports Gallery and its share sheet; Chrome uses sharing/downloads.

Nine regression cases cover repeated Open/restart, conflicts, failed-import and
partial-write cleanup, immutable recipes/analysis/copy remapping, history reuse
and startup loading/Retry. Four further export cases cover the native channel,
old-Android chooser cancellation, metadata stripping/original preservation,
busy/failure/retry feedback and compact controls. Existing API/backup suites pass.
No real app AI calls or actual customer-data edits were made.

The user requested the next APK and renewed credits to finish it. Keep the
current icon unless a new one is confirmed. Old APKs remain for rollback; further
packages still require a request.

Branding: A was confirmed for now on 21 November and installed for 1.0.15. Six
earlier vector alternatives remain at
`output/design-review/icon-refinements/renovision-icon-refinements.png`, with
individual A–F SVGs. Regenerate previews with `tool/preview_brand_options.ps1`.
The 1.0.14 package retained the original platform icons. The approved candidate
at `output/design-review/icon-a-candidate/` is now applied, including the header
and startup mark. The exporter still defaults to previews; the user-confirmed
installation used `INSTALL_RENOVISION_ICON=true`.

Published `output/mobile-test/renovision-test-1.0.13.apk` and the latest alias.
Package ID/code/name, matching signing identity, ARM64/optional camera, restricted
share provider and absence of private project/key assets are verified. Size:
76,560,654 bytes; SHA256
`ED2BCFF73C2FD2F76FA8A8862C393387A3091458ED2754DE8DC7FCC3CD141E90`.
All previous APK checksums and platform icons are unchanged. Android persistent
document URI overwrites, enforced masks, lazy image storage, real Gemini
comparisons and tracked AR remain outstanding. Next: physical S21/Chrome acceptance.

## Where we are

The private app already supports the core photo → analysis → prompt → multiple
concepts → select → refine → compare → save workflow, with direct internet AI
on Android and a same-view camera overlay. The user has successfully tested
phone generation and project auto-reload. The chosen Focus Canvas design stays.

Launch direction confirmed 20 November: Standard starts with users' own developer
API keys; grow adoption before building included subscription AI/other Pro options.
Local projects/save/share need no RenoVision account. Managed credits/subscriptions
and recoverable account entitlements are later work, with no current price promise.
An optional paid desktop companion is a later milestone: phone capture/analysis/
first design, larger-screen refinement. Chrome already supports the large-screen
workspace; native Windows packaging and automatic cross-device sync are unverified.
Portable project files can transfer work now; keys stay separate on each device.

The previous **1.0.12+13** package contains camera handoff, history captions,
room chooser/live entry, compact layouts, themes and protected backups. The
requested **1.0.13+14** adds the verified 20 November batches below. Physical S21
acceptance remains; no paid API calls or user-data reset.

## 20 November feedback batch — included in requested 1.0.13

- [x] Make AI connection/models the first expandable settings card with status;
  collapse the lower-priority appearance choices into a matching card.
- [x] Add recoverable Delete beside image tools, guarding originals, approved
  baselines and active AI requests.
- [x] Expose New design / Precise correction above the brief; enable 2/3 outputs
  in both modes, keeping correction variation strictly scoped.
- [x] Store a separate precision output count with a safe one-output legacy
  default, so old three-concept settings never silently raise correction usage.
- [x] Strengthen short/blank whole-room design briefs and AI prompt-writing
  initiative, while preserving narrow corrections and explicit Keep requirements.
- [x] Add account-aware Room design / Quick ideas / Final detail model presets;
  prefer 2.6 Sunburst/medium on fresh direct connections, preserve saved choices.
- [x] Verify 258 tests and clean analysis; the preceding UI batch's web build
  passed in 74.9 seconds and was not repeated for the naming correction.
  Chrome's test iframe stalled before execution; manual browser acceptance remains.
- [x] Retain vetted model availability across restart; add explicit model refresh
  for older saved connections without resending photos or re-entering the key.
- [x] Correct automatic Live room labels to the selected type, e.g. Bedroom (Live),
  including room-picker starts and type changes. Preserve the automatic-label
  flag through save/restore; explicit custom renames stop automatic naming.
  Unknown types show Unspecified (Live), not a guessed or generic Room label.
- [x] Keep the user-confirmed RenoVision name and update source display labels;
  retain the package ID, storage and signing identity.
- [x] Generate a second six-icon preview board after rejection of the initial
  icon set; the latest marked preference is first-board A (RenoVision olive room
  outline and sparkle), preferred so far. Clean launcher assets remain pending. Preview/prompt in
  `output/design-review/brand-icons-2026-11-20-v2*`.

Gemini is now a separate direct HTTPS provider with its own Google key. The
recommended catalogue is browsable without keys: OpenAI 2.6 Sunburst/Flare and
Nano Banana 2.1/Pro. Account-listed image models are filtered to these supported
editors (older OpenAI 2.5 models remain for compatibility). Android stores each
key in its own encrypted vault; switching retains each provider's model/quality.
Gemini analysis uses an available supported vision model and the same saved
observations/editable-prompt workflow. Google requests use stateless Interactions;
neither provider automatically retries or receives the other's key.
Claude can be considered for analysis later, not as the image renderer.
Real Gemini quality/access testing remains pending the user's Google API key.
Verification: all 275 tests pass, static analysis clean, final web release build
passed (78.1 seconds), Android Kotlin compilation passed (no APK packaged).
Existing 1.0.12 APK hash and the original project brief remain unchanged. Provider
responses were mocked; no real app API request or customer-data reset was made.
The requested 1.0.13 includes this follow-up; 1.0.12 does not.

## In-app walkthrough follow-up — included in requested 1.0.13

- [x] Add Sample walkthroughs to the existing tap/hover information dialogs,
  retaining the current screen's help and Close action.
- [x] Group Camera & photos with separate Choose photos, Take a photo and Live
  view paths, then Design & refine, Image tools & compare and Save & reopen.
- [x] Provide six read-only examples using a fictional kitchen, one step at a
  time with Next/Previous/Done and progress. Reading guides needs no API key and
  makes no camera, AI or project-storage changes.
- [x] Explain paid confirmations, reference capture, same-view still overlay,
  manual prompt/image handoff, version recovery and portable-file/key boundaries.
- [x] Verify all six navigation paths, return to existing project without writes,
  existing context help, 320px phone and landscape layouts at 180% text size.
- [x] All 279 tests pass, static analysis is clean, release web build passed in
  85.2 seconds. Existing APK/brief/data retained; no new APK or paid AI request.
- [ ] Physical phone acceptance after the next explicitly requested APK.

## Model comparison and brand preference follow-up — included in requested 1.0.13

- [x] Keep the four primary image candidates: Gemini Nano Banana 2.1 / Pro and
  OpenAI GPT Image 2.6 Sunburst / Flare; account access still controls selection.
- [x] Mark recommendations as an unranked shortlist and link Settings directly
  to Compare AI models, also available in Help as the seventh sample walkthrough.
- [x] Explain fixed inputs/brief, one output per model, reselecting the original,
  manual quality/fidelity/creativity ratings and separately recorded time/cost.
- [x] Add an opt-in fixed-brief test switch in AI settings. A one-output request
  sends the prepared brief unchanged, without rotating concept directions. Block
  multi-output test requests before confirmation; preserve saved room counts.
  Reset the testing aid off at app restart and keep normal design variety intact.
- [x] Read the user's marked icon from the corrected Windows image path; its
  checksum matches the preserved first board. Record A as preferred so far.
- [x] Verify 36 focused tests, all 283 regression tests, clean analysis and final
  release web compilation (83.3 seconds). Original brief, APK checksum, images,
  credentials and launcher assets preserved. No real app AI call or APK build.
- [ ] Run real-room comparisons with the user's keys and rank by task before
  launch. No stored ratings/automatic paid benchmark or automatic ranking yet.
- [x] Prepare preview-only adaptive/vector launcher candidates and six colour/
  design alternatives. Existing launcher icons remain unchanged.
- [x] User confirmed A for now on 21 November; install it in the current source
  and requested 1.0.15 APK, preserving identity/storage. Further refinements optional.

## Completed audit batch

- [x] Read the brief and inspect actual source/tests/platform code.
- [x] Reconcile the substantive requests throughout the conversation with code.
- [x] Render/review 11 current phone/desktop screens using fictional fixtures.
- [x] Identify incomplete precision, per-version settings, document identity,
  analysis reuse, performance and live-camera requirements.
- [x] Replace stale status/task diaries with current capabilities and priorities.
- [x] Add `*.renovision` to Git ignores alongside plain project exports.
- [x] Preserve all local records, private images, settings and existing APKs.

## Completed workspace cleanup — 19 November 2026

- [x] Remove about 2.02 GB (1.89 GiB) of generated build/tool/test caches,
  superseded logs and obsolete APKs 1.0.8/1.0.9.
- [x] Keep current APK 1.0.11 plus its alias, rollback 1.0.10, the latest web build,
  application verification logs and current visual-review evidence.
- [x] Consolidate 107 legacy source/tool copies into one ignored ZIP, verifying
  every entry byte-for-byte before removing loose copies.
- [x] Confirm 14 retained-file hashes unchanged, including APKs, recovered exports,
  original brief, package configuration and local SDK/editor configuration.
- [x] Preserve all application source/assets/tests/platforms, project photos,
  local settings, browser profiles and original document/recovery archives.

Cleanup manifest: `.local_backups/cleanup-2026-11-19-refresh.json`, no unresolved
failures. Source history archive: `.local_backups/archives/`. No application-code
changes, paid AI calls or new APK. Removed caches regenerate on the next build;
rerunning the application suite solely for cleanup would recreate those caches.

## Completed requested APK — 1.0.12+13

- [x] Bump package version, rerun all 249 tests/static analysis and build Android.
- [x] Verify application ID/version, matching 1.0.11 signing identity, ARM64 support,
  optional camera, internet permission and no microphone/storage-write permission.
- [x] Check bundled assets match fictional samples and no local project/credential
  files are packaged; verify source stamp and preserve older APK checksums.
- [x] Write `output/mobile-test/renovision-test-1.0.12.apk`, its checksum and latest
  alias `renovision-test.apk`. Retain previous packages and verification records.

Source stamp `3cb94c972c`; SHA256
`CD3A047F2D84C515B279F2686B506017AB1A46199A00038A23B410799A88CB99`.
Install as an update without uninstalling. No device installation or paid generation
was performed by this build. The next action is the phone acceptance below.

## Recommended implementation order

Each numbered batch needs its own validation and local commit. This is a backlog,
not a claim that the following changes were implemented during the audit.

### 1. Accept the newly packaged source changes on S21

- [ ] Accept 1.0.14 on the phone: Settings discovery, toolbar delete, model presets,
  2/3 correction variations, Saved settings/reuse and repeated Open/conflicts.
- [x] Package and verify the requested **1.0.13+14**, including Save image / Share
  creation, all 296 tests, clean analyzer and final Chrome/Android release builds.
- [x] Build the explicitly requested **1.0.12+13** with the existing application
  ID/signature so it updates without uninstalling. Future APKs only when requested.
- [ ] On S21, check the camera result remains in the live viewer and automatically
  overlays, including delayed camera startup and keyboard opening/closing.
- [ ] Verify history captions, small room tiles, all three Camera/Photos/Live
  entry choices, typed live-room names and compact Rooms page.
- [ ] Check compact typography, enlarged system text, five themes/restart retention,
  storage details and plain/password-protected export/restore across devices.
- [ ] Open existing projects without clearing storage. Confirm images, approvals,
  drafts and Android API connection survive restart/update.

### 2. Make Open / Save a reliable document workflow

- [x] Give portable projects stable document identity without changing original
  photo/version IDs. Preserve compatibility with old plain/protected files.
- [x] **Open** resumes an unchanged matching project. **Restore a copy** duplicates
  deliberately. Divergent revisions offer Keep local / Open file as copy; no merge.
- [ ] Persist Android document URI permissions and overwrite the linked destination
  when supported; handle revoked access, moved files and provider limitations.
- [x] Reconnect a browser file handle on repeated Open without silently creating
  another project; divergent copies and protected files never link plaintext saves.
- [ ] Persist/recover browser handles across restart where supported, with permission
  recovery and clear fallback. Currently reopen/reselect the file to reconnect.
- [ ] Keep local autosave and portable-file status distinct. Add durable recovery
  for interrupted writes, unavailable storage and startup errors.
- [x] Paint startup before storage opens, with non-destructive Retry; stage first
  Open safely and clean up newly allocated failed design saves.
- [x] Exercise restart, repeated Open/conflicts, failed imports/writes and copies
  using disposable fixtures. Real multi-device file acceptance remains.

Acceptance: opening the same file twice resumes one project; restore-copy still
creates an independent project; cancelled/failed writes never lose local work.

### 3. Save the complete recipe for every generated version

- [x] Snapshot room type, styles/custom text, palette, scope/Keep-Replace, protected
  features, generation mode, correction/brief, input images, analysis revision,
  final prompt, model/quality and concept direction into each version.
- [x] Keep older records readable and include snapshots in portable backups.
- [x] Add **Use these settings** and **Refine this design** actions with an obvious
  active source/mode. Do not silently change the approved baseline.
- [x] Preserve previous analyses referenced by versions, instead of only the latest.

Acceptance: an older option can be reopened with its exact saved choices, and a
new child changes only the intended instruction while retaining its provenance.

### 4. Separate photo understanding from design drafting; benchmark quality

- [ ] Cache observed room facts by primary/supporting images and analysis version.
  Rebuild the design brief from current preferences without unnecessary reanalysis.
- [ ] Keep consent, conflicting Keep/Replace checks and stale-image protection.
- [ ] Add optional structured room-type suggestion with confidence and confirmation.
- [ ] Benchmark a real kitchen/office case: one concept, three materially distinct
  concepts, mixed styles, new palette, updated appliances/flooring and a narrow edit.
- [ ] Record time spent preparing/uploading/waiting/saving, model/quality, actual
  provider usage where available, adherence and diversity. No claims of "best"
  or cheaper models until measured on identical inputs.
- [ ] Consider output critique/perceptual similarity checks before automatically
  claiming options are different. Never automatically repeat billed requests.

OpenAI and Gemini adapters are implemented. Compare identical real-room inputs
with explicit consent before claiming one is best or cheaper. Further providers
remain optional; an assistant name alone is not an image API.

### 5. Implement genuine controlled precision editing

- [x] Review competitor paint/material tools and inspect our existing editor on
  20 November. Record a local-finishes-first design in docs/PRODUCT_NOTES.md;
  the local paint implementation followed on 21 November.
- [x] Local wall paint on an original or saved AI design.
  Select once with polygon/brush/eraser, correct edges and exclude foreground
  objects; reuse that mask for palette trials without AI calls or a key.
- [x] Preserve shading/texture where feasible; add per-wall colours, swatch picking,
  undo/redo, source-design comparison and explicit Save version. Keep the image
  visible with compact area/colour controls on the paint screen.
- [x] Persist source-bound masks/layers and local-edit provenance through autosave,
  history and plain/protected project copies. Preserve original/generation records;
  fresh crops/new designs do not inherit another image's paint draft.
- [x] Verify zero provider calls and decoded pixel equality outside the manual
  selection in lossless full-frame output, plus eraser exclusions/indexed PNGs.
  Keep originals/approved baselines unchanged.
- [ ] Benchmark Chrome/S21 preview/export and visually check tricky edges,
  reflections and dark/light changes. The preview is an approximate colour trial.
- [ ] Follow with local wallpaper: sample import, repeat scale/rotation/offset,
  perspective and foreground exclusions; then evaluate cabinet finishes. Basic
  local floor/wall/splashback tile patterns now exist; real textures/planes remain.
- [x] Add local colour/edge tap-selection and reuse accepted masks, without a paid
  model on each colour tap. Semantic selection and tricky-boundary refinement remain.

Shared foundations for subsequent AI region editing:

- [ ] Persist editable region/annotation geometry and distinguish markup guidance
  from an edit mask. Keep original references intact.
- [ ] Add supported mask transport with correct image dimensions/orientation.
- [ ] Composite region edits into the full original where feasible and flag changes
  outside the selected area. Expose the limitation if preservation is uncertain.
- [ ] Benchmark the brief's window/doorway/cabinet/floor-plan examples. Add image
  rotation as a separate non-destructive edit if still needed.

Acceptance: the returned full-frame correction preserves pixels outside the
allowed edit/composite region, or clearly flags that it cannot guarantee this.
Prompt wording alone does not meet this acceptance condition.

### 6. Measure and improve larger-project performance

- [ ] Time startup/route first paint, editor preview, API image preparation and
  plain/protected backup operations on representative S21 and Chrome projects.
- [x] Add startup loading/error Retry before opening existing Hive boxes (1.0.13).
  Eager image loading and journaled crash recovery still need separate work.
- [ ] Bound image decoding/version-thumbnail work. Review web worker/background
  options for heavy image/export work; native isolates already handle some tasks.
- [ ] Plan lazy/photo-file storage only if benchmarks justify it, with a reversible,
  validated migration preserving originals, IDs, approvals and export support.

### 7. Polish hierarchy within the selected visual design

- [ ] Projects: prioritize Continue/saved projects for returning users; shorten
  discovery content and keep inspiration chiefly in Explore.
- [ ] Room: consolidate active image/baseline information; surface photos/analysis.
- [ ] Style: show current style/palette compactly; open a sheet/picker for all choices.
- [x] Add base style and cultural/regional influence choices, including
  Japanese and Italian, alongside existing custom text and Modern/Contemporary.
- [ ] Refine: distinguish **Create concepts** from **Refine selected design** and
  show source/mode without opening an advanced accordion.
- [ ] Ideas: history/selection before secondary manual-AI copy/import controls.
- [ ] Review Explore/Library naming, short room labels and singular/plural captions.
- [ ] Keep touch targets, tap-accessible help and system text scaling. Test contrast,
  semantics/screen readers, keyboard and portrait/landscape, not only fewer scrolls.

See the [screen-by-screen design assessment](docs/PRODUCT_NOTES.md#whole-project-design-audit--19-november-2026).

### 8. Finish library/export/privacy management

- [ ] Typed inspiration/material/sketch/plan reference attachments, separately
  labelled from other angles of the real room; apply sample presets to an existing room.
- [ ] Broader illustrated room/style samples; optional material/options design boards.
- [x] Room deletion with typed confirmation, Undo and persistent recovery.
- [ ] Project deletion, secondary-photo management,
  storage usage and permanent purge rules respecting version references.
- [x] Add Save image / Share creation in the full-screen viewer: Android 10+
  Gallery, older Android chooser, native share sheet; Chrome sharing/download
  fallback. Only a sanitized PNG is exported; original/project/key data stays intact.
- [ ] Accept save/share on the S21 and Chrome; add comparison/overlay composites.
- [ ] Decide Android OS backup/device-transfer policy for photos/metadata; protect
  credentials independently and explain the resulting behaviour.
- [ ] Assess local database/photo encryption, key recovery and safe migration. Current
  password protection is for portable backups, not the internal store.

### 9. Advance live-camera capability as a separate milestone

- [ ] Measure and polish the existing consent/capture/analyse/generate/overlay flow.
- [ ] Save clean camera/design composites and explicit alignment metadata.
- [ ] Investigate tracked surface preview, pose/depth/occlusion and viewpoint mismatch.
- [ ] Only then assess consistent whole-room moving-view rendering and bounded
  paid live sessions/partial previews. No fake scan percentage or instant-video claim.

### 10. Public release later

- [ ] Validate Standard BYO-key adoption and onboarding before investing in
  managed subscription AI credits/Pro services. No launch price is set.
- [ ] Test the modest side-income proposition: introductory A$4.99 vs A$9.99
  one-off Standard unlock, with AI billed separately, against real tester value,
  onboarding friction and support costs. Prices are hypotheses, not implemented.
- [x] Refresh public DecAI, Renovate AI Studio and Remodel AI cost models on
  20 November: subscriptions, allowances/credits, annual offers and AU iOS
  benchmarks, with separate Remodel AI product identities. Research is in
  docs/PRODUCT_NOTES.md under Pricing review; no app pricing or APK change.
- [ ] Verify exact Australian Android paywall offers/renewals, quotas/top-ups and
  cross-device rights; benchmark total cost per accepted room before pricing.
- [ ] Later, assess recoverable accounts, server-verified purchases/allowances
  and bounded company-funded AI. Keep local creation/save/share account-free.
- [ ] Assess an optional paid Windows companion using the shared Flutter app;
  validate packaging, native files/keys and paid entitlement before release.
  Keep portable-file transfer separate from any later automatic cloud sync.

- [ ] Production package/signing, privacy documentation and recovery/support;
  current display name and icon A are confirmed.
- [ ] If selling AI usage: hosted HTTPS backend, secret management, enforced credits,
  pricing/unit economics, payment validation and explicit limits.
- [ ] Physical-device matrix, release profiling, store/package review and separate
  iOS platform verification. Preserve the single shared Flutter codebase.

## Conversation coverage

| Requested item | Current outcome / remaining work |
| --- | --- |
| Inspect existing app, preserve work and data | Completed; audit-only changes, no rewrite/migration |
| Comprehensive room list, more palettes/styles | 42 types / 23 styles / 12 palettes; more illustrated examples pending |
| Multiple room images and consolidated context | Implemented; up to six originals, explicit primary/supporting roles |
| Colour selection, smarter prompt, AI photo analysis | Implemented with per-generation analysis/settings snapshots; facts caching/reanalysis needs work |
| Change paint/wallpaper without regenerating a room | Manual paint in 1.0.14; source now adds local tap-selection and persistent layer deletion; semantic boundaries and wallpaper/perspective remain |
| Japanese/Italian and other regional influences | Japanese/Italian/Moroccan/Indian added, grouped with existing regional styles; custom text remains |
| Modern equals contemporary; mixed styles | Combined label; blending and separate-style comparisons implemented |
| Whole-room default, clutter/floors/appliances | Implemented defaults plus optional room-specific Keep/Replace overrides |
| Multiple genuinely different concepts | 1/2/3 distinct-direction requests implemented; semantic diversity validation pending |
| Select and improve a generated design | Branching/precise correction, explicit modes and saved settings reuse/refinement implemented |
| Zoom/landscape and before/after slider | Implemented; real device acceptance continues |
| Crop handles, colours/shapes/comments | Implemented; editable saved geometry and true masks/compositing pending |
| Delete generated images and rooms | Recoverable design deletion and typed room deletion/restore implemented; permanent purge/project deletion pending |
| Autosave shortcut, Save on exit, Save as/Open | Open resumes matching work with explicit conflict choices; persistent Android destination retention incomplete |
| Lost work after a new localhost URL | Fixed preview origin/provided recovered copies; keep same Chrome address/profile |
| Repeated restored text | Suffix fixed; unchanged repeat Open now resumes one project; Restore copy deliberately duplicates |
| Direct phone API, no laptop | Implemented; user reports success; Android key encrypted separately |
| Different copy prompts for assistants | One provider-neutral manual handoff retained; no extra provider needed for it |
| Visible AI progress and faster editor | Stages/elapsed/preview work implemented; large-project benchmarks pending |
| First-room workflow, compact text/help/toolbars | Implemented; focused hierarchy/accessibility polish pending |
| New look B / all controls close to image | Focus Canvas implemented; compact selected-style/palette summary pending |
| Stock/custom home image | Implemented; separate from last-opened project/image |
| Camera/gallery as primary inputs | Implemented, plus Live design choice in room setup |
| Design in viewer, immediately overlay, keep camera open | Automatic-overlay/handoff corrections packaged in 1.0.12; phone acceptance pending |
| Live scan, moving-camera renovation, snapshot to refine | Still capture + generated overlay/refine exists; true tracked live transformation/composite export pending |
| Library/history captions below image | Both packaged in 1.0.12; phone acceptance pending |
| Smaller room icons, type-based Live room label | Compact icons in 1.0.12; final type-based automatic naming in requested 1.0.13; phone acceptance pending |
| Themes and settings storage/encryption TODOs | Five themes, storage details, encrypted export completed; internal encryption/OS backup policy pending |
| Competitor/review/pricing research | Public pricing refreshed 20 November for DecAI/Renovate AI/Remodel AI; currencies/platforms/allowances separated; Android checkout and own cost/value testing pending |
| Online feature/issue feedback | Form, saved drafts, copy and email/form handoff hooks included in 1.0.14; owner's delivery address/URL and real receipt test pending |
| Video-style walkthroughs | Seven recordings of real app transactions with sample data; eight guides, playback and written fallback; physical Android playback acceptance remains |
| Cleanup, minimal docs, Git ignore, commits | Four root/two guide documents; generated/private data ignored; local verified commits, no push |
| APKs only when requested | Honoured; A selection accepts the offered updated 1.0.15 APK; further builds need a request |

## Working rules for every batch

Preserve the normal Chrome profile at `http://localhost:7357`, Android app data,
original photographs, IDs, prior backups and signatures. Never clear data or
uninstall as a routine fix. No real keys/private photos in Git or project exports.
Use synthetic/disposable fixtures for failure cases. Obtain explicit consent for
paid AI requests, never retry them silently. Run relevant tests, then the required
suite/analyser for implementation changes; update these documents and commit
locally. Do not push or produce an APK without the user's request.
