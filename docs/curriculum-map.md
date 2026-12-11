# Curriculum Map (50 Days / 200 Hours)

> **Attribution:** Topic titles below are quoted for reference from the public *"Course Outline"* page of **Training for Mobile Application/Game Development (Cross Platform)** (2021). Original spelling anomalies are preserved and marked with `[sic]`; codebase identifiers and documentation use standard spelling (`TextField`, `AlertDialog`).
>
> **Total Program Hours:** **50 days × 4 hours/day = 200 hours**.

---

## Day-by-Day Mapping Table

| Module | Hours / Days | Day | Topics (from public outline) | Day Folder | Where Built |
|---|---|---|---|---|---|
| Background and Installation | 8h / 2d | 01 | Introduction; What is Flutter?; Understanding the Flutter Architecture; How Flutter & Dart Code Gets Compiled to Native Apps; Understanding Flutter Versions; Flutter macOS Setup; macOS Development Environment | `day-01-introduction-macos-setup` | Theory + checklist (`day-01-introduction-macos-setup/`) |
| Background and Installation | 8h / 2d | 02 | Flutter Windows Setup; Windows Development Environment; Flutter & Material Design; Flutter Alternatives | `day-02-windows-setup-material` | Theory + checklist (`day-02-windows-setup-material/`) + `docs/flutter-alternatives.md` |
| Introducing Widget | 16h / 4d | 03 | Introduction; Widget Tree & Element Tree - What, Why and How?; How Flutter Rebuilds & Repaints the Screen; How Flutter Executes build() | `day-03-widget-tree-build` | Lesson demo (`day-03-widget-tree-build/`) |
| Introducing Widget | 16h / 4d | 04 | Widget and their role in a flutter app; The Material App and Scaffold widget; AppBar | `day-04-material-scaffold-appbar` | Lesson demo (`day-04-material-scaffold-appbar/`) |
| Introducing Widget | 16h / 4d | 05 | Uses of Buttons; More widget - Text styling and decoration; Animations | `day-05-buttons-text-animations` | Lesson demo (`day-05-buttons-text-animations/`) |
| Introducing Widget | 16h / 4d | 06 | Advanced UI -slivers, gestures, splash screen; Hot reload and Hot restart, the tricks of the trade; Recreating the default flutter app (UI only) | `day-06-gestures-slivers-hot-reload` | Lesson demo (`day-06-gestures-slivers-hot-reload/`) |
| Running Apps on Different Devices & Debugging Apps | 8h / 2d | 07 | Introduction; Running the App on a Real Android Device; Running the App on an Android Emulator; Running the App on a Real iOS Device; Running the App on an iOS Emulator | `day-07-running-on-devices` | Theory + checklist + tiny demo (`day-07-running-on-devices/`) |
| Running Apps on Different Devices & Debugging Apps | 8h / 2d | 08 | Working with the Emulators / Using the Emulators; Understanding Error Messages & Fixing Errors; Using the Debugger; Getting Started with the Dart DevTools; Understanding the Repaint Rainbow; Wrapping up the Dart DevTools | `day-08-debugging-devtools` | Theory + checklist + buggy/fixed demo (`day-08-debugging-devtools/`) |
| Common Widget in Flutter | 12h / 3d | 09 | Containers and their role; Importing images from network and assets; Adding icons to widgets | `day-09-containers-images-icons` | Lesson demo (`day-09-containers-images-icons/`) |
| Common Widget in Flutter | 12h / 3d | 10 | Understanding Row and Column; ListView and ListTile | `day-10-row-column-listview` | Lesson demo (`day-10-row-column-listview/`) |
| Common Widget in Flutter | 12h / 3d | 11 | Building views using ListView.builder; Inkwell and its importance | `day-11-listview-builder-inkwell` | Lesson demo (`day-11-listview-builder-inkwell/`) |
| Stateless and Stateful Widgets- The Concept | 16/4d [sic: "16/4d"] | 12 | Stateless vs Stateful widgets | `day-12-stateless-stateful` | Lesson demo (`day-12-stateless-stateful/`) |
| Stateless and Stateful Widgets- The Concept | 16/4d [sic: "16/4d"] | 13 | Define a 'State' | `day-13-define-state` | Lesson demo (`day-13-define-state/`) |
| Stateless and Stateful Widgets- The Concept | 16/4d [sic: "16/4d"] | 14 | The setState Method | `day-14-setstate` | Lesson demo (`day-14-setstate/`) |
| Stateless and Stateful Widgets- The Concept | 16/4d [sic: "16/4d"] | 15 | Returning to the default flutter app | `day-15-default-app-return` | Lesson demo (`day-15-default-app-return/`) |
| Navigating through Navigation | 12h / 3d | 16 | Navigators and routes; Applying push() using MaterialPageRoute | `day-16-navigator-push` | Lesson demo (`day-16-navigator-push/`) |
| Navigating through Navigation | 12h / 3d | 17 | Applying pop() | `day-17-navigator-pop` | Lesson demo (`day-17-navigator-pop/`) |
| Navigating through Navigation | 12h / 3d | 18 | Declaring parameter-less routes (pushNamed()) in MaterialApp widget | `day-18-named-routes` | Lesson demo (`day-18-named-routes/`) |
| Handling User Input. | 12h / 3d | 19 | Using TestField [sic] | `day-19-textfield` | Lesson demo (`day-19-textfield/`) |
| Handling User Input. | 12h / 3d | 20 | Handling changes to a TextField | `day-20-textfield-changes` | Lesson demo (`day-20-textfield-changes/`) |
| Handling User Input. | 12h / 3d | 21 | Pass retrieved values using Navigator | `day-21-navigator-return-values` | Lesson demo (`day-21-navigator-return-values/`) |
| User Interface | 8h / 2d | 22 | Applying ThemeData | `day-22-themedata` | Lesson demo (`day-22-themedata/`) |
| User Interface | 8h / 2d | 23 | The Basic Screen layout; Applying custom Font | `day-23-screen-layout-custom-font` | Lesson demo (`day-23-screen-layout-custom-font/`) |
| Responsive & Adaptive User Interfaces and Apps | 12h / 3d | 24 | Introduction; What does "Responsive" and "Adaptive" Mean?; Calculating Sizes Dynamically | `day-24-responsive-adaptive` | Lesson demo (`day-24-responsive-adaptive/`) |
| Responsive & Adaptive User Interfaces and Apps | 12h / 3d | 25 | Responsiveness; Controlling the Device Orientation; Rendering Alternative Landscape Content; Finishing Landscape Mode | `day-25-orientation-landscape` | Lesson demo (`day-25-orientation-landscape/`) |
| Responsive & Adaptive User Interfaces and Apps | 12h / 3d | 26 | Showing Different Content Based on Device Orientation; Respecting Softkeyboard, device size, MediaQuery Device Platform, OS etc; Creating Custom Adaptive Widgets; Adaptive Widgets; Wrap up | `day-26-mediaquery-adaptive-widgets` | Lesson demo (`day-26-mediaquery-adaptive-widgets/`) |
| Asynchronous Functions | 12h / 3d | 27 | The 'Future' function (assumed split: 4h of 6h) | `day-27-future` | Notes + `apps/00-dart-fundamentals` |
| Asynchronous Functions | 12h / 3d | 28 | The 'Future' function (2h) + 'async' and 'await' (2h) *(overlap split)* | `day-28-future-async` | Notes + `apps/00-dart-fundamentals` |
| Asynchronous Functions | 12h / 3d | 29 | 'async' and 'await' (assumed split: 4h of 6h) | `day-29-async-await` | Notes + `apps/00-dart-fundamentals` |
| Working with Remote Data | 12h / 3d | 30 | The 'http' packages | `day-30-http-package` | Notes + `apps/00-dart-fundamentals` |
| Working with Remote Data | 12h / 3d | 31 | Model Class and JSON parsing | `day-31-models-json` | Notes + `apps/00-dart-fundamentals` |
| Working with Remote Data | 12h / 3d | 32 | Displaying remote Data (News API) | `day-32-remote-data-news` | `apps/02-news-reader` (tag `news-day-32`) |
| Using 3rd Party Packages | 12h / 3d | 33 | The 'url_launcher' package (assumed split: 4h of 6h) | `day-33-url-launcher` | `apps/02-news-reader` (tag `news-day-33`) |
| Using 3rd Party Packages | 12h / 3d | 34 | The 'url_launcher' package (2h) + Adding onTap() to NEWS API (2h) *(overlap split)* | `day-34-url-launcher-ontap` | `apps/02-news-reader` (tag `news-day-34`) |
| Using 3rd Party Packages | 12h / 3d | 35 | Adding onTap() to NEWS API (assumed split: 4h of 6h) | `day-35-news-ontap` | `apps/02-news-reader` (tag `news-day-35`) |
| Other Useful Widgets | 8h / 2d | 36 | GridView; The 'HERO' Animation | `day-36-gridview-hero` | Lesson demo (`day-36-gridview-hero/`) + Hero applied in `apps/02-news-reader` |
| Other Useful Widgets | 8h / 2d | 37 | Stack; 'AlertDialoug' [sic] with buttons | `day-37-stack-alertdialog` | Lesson demo (`day-37-stack-alertdialog/`) |
| Practical session-1 [eCommerce APP] - State Management | 12h / 3d | 38 | Introduction; Planning the App; Defining a Data Model; Working on the "Products" Grid & Item Widgets; Styling & Theming the App; Adding Navigation to the App; Why State Management? And what is "State" and "State Management"?; Understanding the "Provider" Package & Approach | `day-38-shop-planning-provider-intro` | `apps/01-shop-app` (tag `shop-day-38`) |
| Practical session-1 [eCommerce APP] - State Management | 12h / 3d | 39 | Working with Providers & Listeners; Inheritance ("extends") vs Mixins ("with"); Providing non-Objects; Listening in Different Places & Ways; Using Nested Models & Providers; Exploring Alternative Provider Syntaxes; Using "Consumer" instead of "Provider.of"; Local State vs App-wide State | `day-39-provider-deep-dive` | `apps/01-shop-app` (tag `shop-day-39`) |
| Practical session-1 [eCommerce APP] - State Management | 12h / 3d | 40 | Adding Shopping Cart Data; Working with Multiple Providers; Connecting the Cart Provider; Working on the Shopping Cart & Displaying a Total; Displaying a List of Cart Items; Making Cart Items Dismissible; Adding Product Detail Data; Providing an Orders Object; Adding Orders; Adding an Orders Screen; Using a Side Drawer; Making Orders Expandable & Stateful Widgets vs Providers; Wrap Up | `day-40-cart-orders-drawer` | `apps/01-shop-app` (tag `shop-day-40`) |
| Practical session-1 [eCommerce APP] - Working with User Input & Forms | 8h / 2d | 41 | Introduction; Snackbars & Undoing "Add to Cart" Actions; Showing Alert Dialogs; Adding a "Manage Products" Page; "Edit Product" Screen & A Problem; Using Forms & Working with Form Inputs; ListView or Column; Managing Form Input Focus | `day-41-snackbar-dialog-manage-products` | `apps/01-shop-app` (tag `shop-day-41`) |
| Practical session-1 [eCommerce APP] - Working with User Input & Forms | 8h / 2d | 42 | Multiline Inputs & Disposing Objects; Image Input & Image Preview; Submitting Forms; Validating User Input; Adding Validation to All Inputs; Saving New Products; Time to Update Products!; Allowing Users to Delete Products; Wrap Up | `day-42-forms-validation-crud` | `apps/01-shop-app` (tag `shop-day-42`) |
| Practical session-1 [eCommerce APP] - Sending Http Requests | 12h / 3d | 43 | Introduction; On-Device vs Web Storage; How to Connect Flutter to a Database; Preparing Our Backend; How To Send Http Requests; Sending POST Requests; Working with Futures in Dart; Futures & Async Code; Http Requests & Futures; Showing a Loading Indicator; Handling Errors Gracefully | `day-43-http-post-futures` | `apps/01-shop-app` + `backend/mock-api` (tag `shop-day-43`) |
| Practical session-1 [eCommerce APP] - Sending Http Requests | 12h / 3d | 44 | Working with "async" & "await"; Fetching Data, initState & "of(context)"; How to Transform Fetched Data; Implementing Pull-to-Refresh; Updating Data via PATCH Requests; Utilizing Optimistic Updating | `day-44-fetch-refresh-patch` | `apps/01-shop-app` + `backend/mock-api` (tag `shop-day-44`) |
| Practical session-1 [eCommerce APP] - Sending Http Requests | 12h / 3d | 45 | Creating Custom Exceptions & More Error Handling; Updating the "Favorite" Status Optimistically; Storing Orders in the Web Fetching Orders & Fixing an Issue; Using the "FutureBuilder" Widget & Improving the Code; Wrap Up | `day-45-errors-delete-futurebuilder` | `apps/01-shop-app` + `backend/mock-api` (tag `shop-day-45`) |
| Practical session-1 [eCommerce APP] - Adding User Authentication | 8h / 2d | 46 | Introduction; How Authentication Works; Prepare Backend; Adding the Auth Screen; Adding User Signup; Allowing Users to Log In; Handling Authentication Errors; Managing the Auth Token Locally (in the App) | `day-46-auth-signup-login` | `apps/01-shop-app` + `backend/mock-api` (tag `shop-day-46`) |
| Practical session-1 [eCommerce APP] - Adding User Authentication | 8h / 2d | 47 | Using the "ProxyProvider" and Attaching the Token to Outgoing Http Requests; Adding the Token to All Requests; Connecting the "Favorite" Status to Users; Attaching Products to Users & Filtering By Creator; Attaching Orders to Users; Adding a Logout Functionality; Automatically Logging Users Out (After Some Time); Automatically Logging Users In; Wrap Up | `day-47-token-per-user-autologout` | `apps/01-shop-app` + `backend/mock-api` (tag `shop-day-47`) |
| Practical session-1 [eCommerce APP] - Adding Animations | 8h / 2d | 48 | Introduction; Animations From Scratch (Completely Manually Controlled); Using the "AnimatedBuilder" Widget; Working with the "AnimatedContainer"; More Built-in Animation & Transition Widgets | `day-48-animations-from-scratch` | `apps/01-shop-app` (tag `shop-day-48`) |
| Practical session-1 [eCommerce APP] - Adding Animations | 8h / 2d | 49 | Fading Loaded Images In (And Showing a Placeholder); Adding a "Hero" Transition; Working with Slivers; Animating Order Boxes; Implementing Custom Route Transitions; Wrap Up | `day-49-fade-hero-slivers-transitions` | `apps/01-shop-app` (tag `shop-day-49`) |
| Publish App to Market Place | 4h / 1d | 50 | Android app publishing mechanism; iOS app publishing mechanism | `day-50-publishing` | Theory + checklist (`day-50-publishing/`) + `docs/publishing-*.md` |

---

## Ambiguities in the Source Outline

Only **two** topic ranges overlap in the source outline (both occur where two 6-hour rows span a 3-day / 12-hour module). Everything else is listed sequentially across Days 1–50:

1. **Days 27–29 (Asynchronous Functions — 12h / 3d)**:
   - Source rows: `"Day 27-28 The 'Future' function (6hr)"` and `"Day 28-29 'async' and 'await' (6hr)"`.
   - Assumed split (4h/day):
     - **Day 27**: `Future` (4h)
     - **Day 28**: `Future` (2h) + `async`/`await` (2h)
     - **Day 29**: `async`/`await` (4h)
2. **Days 33–35 (Using 3rd Party Packages — 12h / 3d)**:
   - Source rows: `"Day 33-34 The 'url_launcher' package (6hr)"` and `"Day 34-35 Adding onTap() to NEWS API (6hr)"`.
   - Assumed split (4h/day):
     - **Day 33**: `url_launcher` (4h)
     - **Day 34**: `url_launcher` (2h) + `onTap()` on News items (2h)
     - **Day 35**: `onTap()` on News items (4h)

---

## Implementation Notes

- **ProxyProvider**: The outline mentions `"ProxyProvider"` on Day 47. In `apps/01-shop-app`, this is implemented using `ChangeNotifierProxyProvider` from `package:provider` because `Products` and `Orders` are `ChangeNotifier` classes (documented further in `docs/decisions.md`).

---

## Portfolio Extensions (Not in Source Outline)

The following components were added as personal portfolio extensions beyond the public outline:

- **C0 (`apps/00-dart-fundamentals` — DartKit)**: Pure Dart CLI capstone and runnable examples built from Days 27–31 concepts.
- **C3 (`apps/03-weather-bd` — Abohawa BD)**: Bangladesh 8-division weather forecast app (Open-Meteo + bundled offline fallback) extending Days 27–32.
- **C4 (`apps/04-hisab-khata` — Hisab Khata)**: Personal ledger app with `CustomPaint` 7-day bar chart and `shared_preferences` persistence extending Days 12–26 and 39–42.
- **Local JSON-file Express mock API (`backend/mock-api`)**: Local Node/Express backend for C1 (the outline only says *"Preparing Our Backend"*).
- **Repository pattern** (`ProductRepository`, `AuthRepository`, `HttpRepository`, `MockRepository`) with `--dart-define=USE_MOCK=true` support.
- **Localization (`en` / `bn`)** via `flutter_localizations` + ARB files and `gen_l10n`.
- **Dark mode** themes (`ThemeData` light & dark).
- **Accessibility basics**: `Semantics` labels on icon buttons and minimum 48dp touch targets.
- **CI/CD workflows** (`.github/workflows/ci.yml`, `pages.yml`, `release.yml`) and `scripts/verify.sh`.
