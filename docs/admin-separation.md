# Customer app and separate administration

Updated 29 November 2026 at the owner's request.

## Current decision

Tokilo Business Hub is a customer-facing Flutter app. Administration will be a
separate Next.js project. That new project has not been created by this change;
do not assume a new admin domain exists. The existing company website is a
different repository at `F:/Fullstack Web Development/Project 2 - TokiloTech/tokilotech`.

## Removed from the mobile source

- `lib/admin/`: dashboard, projects, portfolio, showcase, pricing, services,
  home components, users, settings, shell, models and upload widgets.
- The staff conversations inbox, obsolete admin Home banner and legacy
  role-switching action icons.
- Admin login/startup redirects and dashboard shortcuts. Existing admin URLs
  redirect to customer Home when signed in and remain behind authentication
  when signed out. Password recovery retains priority over navigation.
- Staff pending-project and unread-inbox badge queries; the mobile header uses
  only account notifications and the current customer's conversations.
- Staff reply and send-chat-push invocation paths from the chat screen.

Customer Feed, Home, Requests, Prices, Profile, signup, Google/email login,
reset, notifications, project browsing and support messages/images are retained.
The empty pricing view now uses customer-facing wording. The support operator
account can browse the customer app, but support replies must be managed on the
web; it cannot open another customer's conversation through a mobile URL.

`SupportIdentity` retains the existing operator identity solely for presence,
support contact and assisted account-deletion compatibility. It does not grant
authorization. Mobile operator presence is not published as staff availability.
Message sender roles and project admin notes remain in shared models because
customers need to read replies and project progress supplied by staff.

## Backend and handoff

No live data, storage, authentication users, roles, RLS policies, database
migrations or Edge Functions were changed. The new web project must enforce
staff authorization server-side and in Supabase, keep service credentials off
the client, and reuse the existing customer records, notifications, private
attachments and support-message RPC contracts. Removing this UI alone does not
revoke backend permissions or disable older installed app builds.

A pre-change backup of every Dart source and test is in the ignored local
`.release/before-admin-removal-20261129-103244.zip`. It preserves the owner's
uncommitted work as well as removed screens. Existing Git staging was retained.

The candidate version is `1.0.0+4`. No Play Console release has been submitted
as part of this change. Prior version 3 release notes describe historical
behavior and do not prove the new customer-only build is installed or published.

## Validation

- All 62 Flutter tests passed, including legacy admin-link handling for customer
  and support accounts, restored sessions, customer-owned conversations, mobile
  navigation, signup, reset, notifications and responsive layouts.
- Dart analysis completed with no errors or warnings; 167 informational findings
  remain in the existing project.
- No connected Android device was available for installation during this change.
- The signed arm64 release APK built successfully with Gradle offline using
  Android Studio's JDK 21, after the initial online dependency download stalled.
  Artifact: `.release/tokilo-customer-only-1.0.0-4-arm64.apk`, version 1.0.0,
  split APK version code 2004, target API 36. Signature and 16 KB ZIP alignment
  verified. SHA-256: `BC82AEF329522181A8F7D485362CA4E2EBB41B0E6DF39AB392EA1F3846883E8A`.
  The older `build/app/outputs/flutter-apk` copy may still be version 3; use the
  new named artifact or rebuild before installing.
- GitHub CI passed for code commit `91754ea4bdc4e333868cda1aaaf9f714df7cc86b`
  on branch `codex/customer-app-only`. No Play upload was performed.
